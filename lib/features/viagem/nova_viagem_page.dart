import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:isar/isar.dart';
import '../../core/database/local_database.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/odometer_validator.dart';
import '../../core/utils/string_utils.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/cidade_estado_picker.dart';
import '../../core/widgets/labeled_input_field.dart';
import '../../core/widgets/network_status_bar.dart';
import '../../core/widgets/odometer_input_field.dart';
import '../../models/rota_meta_collection.dart';
import '../../models/viagem_collection.dart';
import '../../services/background_location_service.dart';
import '../../services/sync_service.dart';
import '../auth/auth_viewmodel.dart';
import '../home/home_viewmodel.dart';

// Formulário operacional para início de uma nova viagem
// Permite definir a origem e destino utilizando a base geográfica do IBGE, odômetro inicial do veículo e validação de concorrência com rotas ativas
class NovaViagemPage extends StatefulWidget {
  const NovaViagemPage({super.key});

  @override
  State<NovaViagemPage> createState() => _NovaViagemPageState();
}

class _NovaViagemPageState extends State<NovaViagemPage> {
  String? _origemCidade;
  String? _origemUF;
  String? _destinoCidade;
  String? _destinoUF;
  String? _selectedVehicleId;
  String? _regimeCarga;
  String _unidadeCarga = 'L';
  DateTime _dataInicio = DateTime.now();
  bool _mostrarDetalhesOperacionais = false;

  final TextEditingController _kmController = TextEditingController();
  final TextEditingController _origemLocalController = TextEditingController();
  final TextEditingController _pontoIntermediarioController = TextEditingController();
  final TextEditingController _destinoLocalController = TextEditingController();
  final TextEditingController _capacidadeController = TextEditingController();
  final TextEditingController _adiantamentoController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();

  bool _isSaving = false;
  ViagemCollection? _viagemAtiva;
  List<ViagemCollection> _viagensConcluidas = [];
  List<RotaMetaCollection> _rotasOficiais = [];
  RotaMetaCollection? _rotaOficialSelecionada;

  static const List<Map<String, String>> _regimes = [
    {'value': 'C/C', 'label': 'C/C (Carregado / Carregado)'},
    {'value': 'V/C', 'label': 'V/C (Vazio / Carregado)'},
    {'value': 'V/V', 'label': 'V/V (Vazio / Vazio)'},
    {'value': 'CITY', 'label': 'CITY (City Marketing / Urbano)'},
    {'value': 'OUTRO', 'label': 'Outro'},
  ];

  static const List<String> _unidades = ['L', 'M3', 'KG', 'TON'];

  @override
  void initState() {
    super.initState();
    _carregarDadosLocais();
  }

  Future<void> _carregarDadosLocais() async {
    try {
      final isar = LocalDatabase.isar;

      final ativa = await isar.viagemCollections
          .filter()
          .statusEqualTo('em_andamento')
          .findFirst();

      final concluidas = await isar.viagemCollections
          .filter()
          .statusEqualTo('concluida')
          .or()
          .statusEqualTo('concluída')
          .sortByDataFimDesc()
          .findAll();

      final rotasOficiais = await isar.rotaMetaCollections.where().findAll();

      if (mounted) {
        setState(() {
          _viagemAtiva = ativa;
          _viagensConcluidas = concluidas;
          _rotasOficiais = rotasOficiais;
        });
      }
    } catch (e) {
      debugPrint('[NovaViagem] Erro ao carregar dados locais: $e');
    }
  }

  @override
  void dispose() {
    _kmController.dispose();
    _origemLocalController.dispose();
    _pontoIntermediarioController.dispose();
    _destinoLocalController.dispose();
    _capacidadeController.dispose();
    _adiantamentoController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  bool get _isOrigemIgualDestino {
    if (_origemCidade == null || _origemUF == null || _destinoCidade == null || _destinoUF == null) {
      return false;
    }
    final mesmaCidade = StringUtils.normalizarParaBusca(_origemCidade) == StringUtils.normalizarParaBusca(_destinoCidade) &&
        _origemUF!.trim().toUpperCase() == _destinoUF!.trim().toUpperCase();
    if (!mesmaCidade) return false;

    // Rotas intra-cidade são permitidas em regime CITY, com ponto intermediário ou locais distintos
    if (_regimeCarga == 'CITY') return false;
    if (_pontoIntermediarioController.text.trim().isNotEmpty) return false;
    final localOrig = StringUtils.normalizarParaBusca(_origemLocalController.text);
    final localDest = StringUtils.normalizarParaBusca(_destinoLocalController.text);
    if (localOrig.isNotEmpty && localDest.isNotEmpty && localOrig != localDest) {
      return false;
    }
    return true;
  }

  String? get _erroDestino {
    if (_isOrigemIgualDestino) {
      return 'Mesma cidade: informe locais distintos, UP intermediária ou regime CITY';
    }
    return null;
  }

  Future<void> _selecionarDataHoraInicio() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dataInicio,
      firstDate: DateTime(now.year - 2),
      lastDate: now.add(const Duration(days: 1)),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dataInicio),
    );
    if (!mounted) return;

    setState(() {
      _dataInicio = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime?.hour ?? _dataInicio.hour,
        pickedTime?.minute ?? _dataInicio.minute,
      );
    });
  }

  double? _obterUltimaKmParaVeiculo(Map<String, dynamic>? veiculo, List<ViagemCollection> todasViagens) {
    final vid = (veiculo?['_id'] ?? veiculo?['id'])?.toString();
    final placa = veiculo?['placa']?.toString();
    final lista = _viagensConcluidas.isNotEmpty
        ? _viagensConcluidas
        : todasViagens
            .where((v) => (v.status == 'concluida' || v.status == 'concluída') && v.kmFinal != null)
            .toList();

    final mesmaViatura = lista.where((v) {
      if (v.kmFinal == null || v.kmFinal! <= 0) return false;
      if (vid != null && vid.isNotEmpty && v.veiculoId != null && v.veiculoId!.isNotEmpty) {
        return v.veiculoId == vid;
      }
      if (placa != null && placa.isNotEmpty && v.veiculoPlaca != null && v.veiculoPlaca!.isNotEmpty) {
        return v.veiculoPlaca == placa;
      }
      return v.veiculoId == null;
    }).firstOrNull;

    final veiculoKm = (veiculo != null && veiculo['km_atual'] != null && (veiculo['km_atual'] as num) > 0)
        ? (veiculo['km_atual'] as num).toDouble()
        : null;
    return mesmaViatura?.kmFinal ?? veiculoKm;
  }

  String? _validarKmInicialEmTempoReal(double? ultimaKmConhecida) {
    return OdometerValidator.validarKmInicial(
      textoKm: _kmController.text,
      ultimaKmConhecida: ultimaKmConhecida,
    );
  }

  String? _extrairCodigoEixo(Map<String, dynamic>? veiculo) {
    if (veiculo == null) return null;
    final cfg = veiculo['configuracao_eixos']?.toString().trim();
    if (cfg != null && cfg.isNotEmpty) return cfg.toUpperCase();
    final qtd = veiculo['quantidade_eixos'];
    if (qtd is num && qtd > 0) return '${qtd.toInt()}_EIXOS';
    return null;
  }

  void _aplicarRotaOficial(RotaMetaCollection? rota) {
    setState(() {
      _rotaOficialSelecionada = rota;
      if (rota == null) return;
      _origemCidade = rota.origemCidade;
      _origemUF = (rota.origemEstado ?? '').isNotEmpty ? rota.origemEstado : _origemUF;
      _destinoCidade = rota.destinoCidade;
      _destinoUF = (rota.destinoEstado ?? '').isNotEmpty ? rota.destinoEstado : _destinoUF;
      _origemLocalController.text = rota.origemLocal ?? '';
      _pontoIntermediarioController.text = rota.unidadeProdutora ?? '';
      _destinoLocalController.text = rota.destinoLocal ?? '';
      if (rota.regimeCarga != null && rota.regimeCarga!.isNotEmpty) {
        _regimeCarga = rota.regimeCarga;
      }
      if ((rota.unidadeProdutora ?? '').isNotEmpty ||
          (rota.origemLocal ?? '').isNotEmpty ||
          (rota.destinoLocal ?? '').isNotEmpty ||
          (rota.regimeCarga ?? '').isNotEmpty) {
        _mostrarDetalhesOperacionais = true;
      }
    });
  }

  Future<void> _iniciarViagem(
    AppColorsExtension colors,
    Map<String, dynamic>? veiculo,
    double? kmReferencia,
  ) async {
    if (_isSaving) return;

    final origem = _origemCidade?.trim() ?? '';
    final origemUF = _origemUF?.trim() ?? '';
    final destino = _destinoCidade?.trim() ?? '';
    final destinoUF = _destinoUF?.trim() ?? '';
    final kmText = _kmController.text.trim();

    if (veiculo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('É obrigatório ter um veículo vinculado para iniciar uma viagem!'),
          backgroundColor: colors.error,
        ),
      );
      return;
    }

    if (origem.isEmpty || origemUF.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor, selecione a cidade e estado de Origem!'),
          backgroundColor: colors.warning,
        ),
      );
      return;
    }

    if (destino.isEmpty || destinoUF.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor, selecione a cidade e estado de Destino!'),
          backgroundColor: colors.warning,
        ),
      );
      return;
    }

    if (_isOrigemIgualDestino) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('A cidade de destino não pode ser igual à de origem!'),
          backgroundColor: colors.warning,
        ),
      );
      return;
    }

    if (kmText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor, informe a quilometragem inicial do caminhão!'),
          backgroundColor: colors.warning,
        ),
      );
      return;
    }

    final kmDouble = OdometerValidator.parseNumero(kmText);
    if (kmDouble == null || kmDouble <= 0 || kmDouble > OdometerValidator.maxOdometroKm) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            kmDouble != null && kmDouble > OdometerValidator.maxOdometroKm
                ? 'Quilometragem inválida (limite excedido)!'
                : 'A quilometragem inicial deve ser maior que zero!',
          ),
          backgroundColor: colors.warning,
        ),
      );
      return;
    }

    try {
      final isar = LocalDatabase.isar;

      final viagemAtiva = await isar.viagemCollections
          .filter()
          .statusEqualTo('em_andamento')
          .findFirst();

      if (viagemAtiva != null) {
        if (!mounted) return;
        setState(() {
          _viagemAtiva = viagemAtiva;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Você já possui uma viagem em andamento! Conclua-a primeiro.'),
            backgroundColor: colors.error,
          ),
        );
        return;
      }

      if (!mounted) return;

      // Alerta de discrepância acentuada (ex: diferença > 10.000 KM em relação ao último odômetro)
      if (kmReferencia != null &&
          OdometerValidator.isSaltoDiscrepante(kmInformado: kmDouble, kmReferencia: kmReferencia)) {
        final bool? confirmarSalto = await AppDialog.show(
          context: context,
          title: 'Quilometragem discrepante',
          message: 'O KM informado (${OdometerValidator.formatKm(kmDouble.toInt())} KM) é mais de 10.000 KM superior ao último registro (${OdometerValidator.formatKm(kmReferencia.toInt())} KM).\n\nConfirma que este valor está correto?',
          confirmText: 'Sim, está correto',
          cancelText: 'Revisar',
          icon: LucideIcons.alertTriangle,
        );
        if (confirmarSalto != true || !mounted) return;
      }

      if (!mounted) return;

      // Modal de Confirmação da Viagem
      final bool? confirm = await AppDialog.show(
        context: context,
        title: 'Iniciar viagem',
        message: 'Confirma o início da rota de $origem ($origemUF) para $destino ($destinoUF) com odômetro inicial de ${OdometerValidator.formatKm(kmDouble.toInt())} KM?',
        confirmText: 'Começar viagem',
        cancelText: 'Revisar dados'
      );

      if (confirm != true || !mounted) return;

      setState(() {
        _isSaving = true;
      });

      final capacidadeNum = OdometerValidator.parseNumero(_capacidadeController.text);
      final veiculoId = (veiculo['_id'] ?? veiculo['id'])?.toString();
      final codigoEixo = _extrairCodigoEixo(veiculo);
      final metaPrevista = _rotaOficialSelecionada?.obterMetaParaEixo(codigoEixo);
      final novaViagem = ViagemCollection()
        ..uuid = const Uuid().v4()
        ..veiculoId = veiculoId
        ..veiculoPlaca = veiculo['placa']?.toString()
        ..veiculoModelo = veiculo['modelo']?.toString()
        ..veiculoNumeroFrota = veiculo['numero_frota']?.toString()
        ..origemCidade = origem
        ..origemEstado = origemUF
        ..origemLocalNome = _origemLocalController.text.trim().isNotEmpty ? _origemLocalController.text.trim() : null
        ..pontoIntermediarioNome = _pontoIntermediarioController.text.trim().isNotEmpty ? _pontoIntermediarioController.text.trim() : null
        ..destinoCidade = destino
        ..destinoEstado = destinoUF
        ..destinoLocalNome = _destinoLocalController.text.trim().isNotEmpty ? _destinoLocalController.text.trim() : null
        ..regimeCarga = _regimeCarga
        ..capacidadeUtilizada = capacidadeNum
        ..unidadeCarga = capacidadeNum != null ? _unidadeCarga : null
        ..localKmAnterior = veiculo['ultimo_local_abastecimento']?.toString()
        ..descricao = _descricaoController.text.trim().isNotEmpty ? _descricaoController.text.trim() : null
        ..rotaMetaId = _rotaOficialSelecionada?.remoteId
        ..metaKmL = metaPrevista
        ..metaKmPadrao = _rotaOficialSelecionada?.kmPadrao
        ..metaVersaoTabela = _rotaOficialSelecionada?.versaoTabela
        ..valorAdiantamento = OdometerValidator.parseNumero(_adiantamentoController.text)
        ..kmInicial = kmDouble
        ..dataInicio = _dataInicio
        ..status = 'em_andamento'
        ..statusSincronizacao = 'criado';

      await isar.writeTxn(() async {
        await isar.viagemCollections.put(novaViagem);
      });

      // Inicia captura GPS em segundo plano para auditoria automática da rota (se habilitado pela transportadora)
      await BackgroundLocationService().sincronizarComViagemAtiva(
        novaViagem.uuid,
        solicitarPermissao: true,
      );

      SyncService().syncAll();

      if (!mounted) return;
      context.read<HomeViewModel>().carregarDadosBancoLocal();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(LucideIcons.checkCircle2, color: Colors.white),
              SizedBox(width: 8),
              Expanded(child: Text('Viagem iniciada com sucesso!')),
            ],
          ),
          backgroundColor: colors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao salvar viagem: $e'),
          backgroundColor: colors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final authVM = context.watch<AuthViewModel>();
    final homeVM = context.watch<HomeViewModel>();
    final availableVehicles = authVM.availableVehicles;
    final bool podeTrocarVeiculo = authVM.permitirTrocarVeiculo && availableVehicles.length > 1;
    final veiculo = _selectedVehicleId != null
        ? authVM.findVehicleById(_selectedVehicleId)
        : authVM.currentVehicle ?? (availableVehicles.isNotEmpty ? availableVehicles.first : null);
    final bool temVeiculo = veiculo != null;
    final String? veiculoIdAtual = (veiculo?['_id'] ?? veiculo?['id'])?.toString();

    final double? ultimaKmConhecida = _obterUltimaKmParaVeiculo(veiculo, homeVM.todasViagens);
    final erroKm = _validarKmInicialEmTempoReal(ultimaKmConhecida);
    final kmInicialNum = OdometerValidator.parseNumero(_kmController.text);
    final erroDestino = _erroDestino;

    final bool formValido = temVeiculo &&
        _viagemAtiva == null &&
        !_isSaving &&
        (_origemCidade?.isNotEmpty ?? false) &&
        (_origemUF?.isNotEmpty ?? false) &&
        (_destinoCidade?.isNotEmpty ?? false) &&
        (_destinoUF?.isNotEmpty ?? false) &&
        erroDestino == null &&
        (kmInicialNum != null && kmInicialNum > 0) &&
        erroKm == null;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.headerBackground,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(LucideIcons.arrowLeft, color: colors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Nova viagem',
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: colors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const NetworkStatusBar(),
            Expanded(
              child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: math.max(0.0, constraints.maxHeight - 32.0),
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Boa viagem, motorista!',
                        style: GoogleFonts.lexend(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Preencha os dados abaixo para iniciar.',
                        style: GoogleFonts.lexend(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: colors.textMuted,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      // Banner de Alerta de Viagem Ativa em Andamento
                      if (_viagemAtiva != null) ...[
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: colors.error.withValues(alpha: 0.10),
                            borderRadius: AppRadius.mdRadius,
                            border: Border.all(color: colors.error.withValues(alpha: 0.3)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(LucideIcons.alertTriangle, color: colors.error, size: 20),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Viagem em andamento detectada',
                                      style: GoogleFonts.lexend(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: colors.error,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Você já possui uma rota ativa (${_viagemAtiva!.origemCidade} ➔ ${_viagemAtiva!.destinoCidade}). Conclua a rota atual antes de iniciar um novo percurso.',
                                      style: GoogleFonts.lexend(
                                        fontSize: 11,
                                        color: colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      // Card / Seletor do Veículo (suporte à troca de caminhão/frota da empresa)
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.cardBackground,
                          borderRadius: AppRadius.mdRadius,
                          border: Border.all(
                            color: temVeiculo
                                ? colors.borderSubtle
                                : colors.error.withValues(alpha: 0.5),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  temVeiculo ? LucideIcons.truck : LucideIcons.triangleAlert,
                                  color: temVeiculo ? colors.primary : colors.error,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        temVeiculo
                                            ? '${veiculo['numero_frota'] != null && veiculo['numero_frota'].toString().isNotEmpty ? 'Frota ${veiculo['numero_frota']} • ' : ''}${veiculo['modelo'] ?? 'Veículo do Motorista'}'
                                            : 'Nenhum veículo vinculado ao perfil',
                                        style: GoogleFonts.lexend(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: temVeiculo ? colors.textPrimary : colors.error,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        temVeiculo
                                            ? 'Placa: ${veiculo['placa'] ?? '---'}${veiculo['configuracao_eixos'] != null ? ' • ${veiculo['configuracao_eixos']}' : ''}${veiculo['capacidade_tanque'] != null ? ' • Tanque: ${veiculo['capacidade_tanque']} L' : ''}${veiculo['capacidade_arla'] != null ? ' • Arla: ${veiculo['capacidade_arla']} L' : ''}'
                                            : 'É obrigatório vincular um veículo no painel para registrar viagens.',
                                        style: GoogleFonts.lexend(
                                          fontSize: 11,
                                          color: colors.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            if (podeTrocarVeiculo) ...[
                              const SizedBox(height: AppSpacing.sm),
                              DropdownButtonFormField<String>(
                                initialValue: availableVehicles.any((v) => (v['_id'] ?? v['id'])?.toString() == veiculoIdAtual)
                                    ? veiculoIdAtual
                                    : null,
                                isExpanded: true,
                                dropdownColor: colors.cardBackground,
                                decoration: InputDecoration(
                                  labelText: 'Trocar caminhão / frota',
                                  labelStyle: GoogleFonts.lexend(fontSize: 12, color: colors.textMuted),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  filled: true,
                                  fillColor: colors.inputBackground,
                                  border: OutlineInputBorder(
                                    borderRadius: AppRadius.smRadius,
                                    borderSide: BorderSide(color: colors.border),
                                  ),
                                ),
                                style: GoogleFonts.lexend(fontSize: 13, color: colors.textPrimary),
                                items: availableVehicles.map((v) {
                                  final id = (v['_id'] ?? v['id'])?.toString() ?? '';
                                  final frota = v['numero_frota']?.toString();
                                  final label = '${frota != null && frota.isNotEmpty ? '[$frota] ' : ''}${v['placa'] ?? ''} — ${v['modelo'] ?? ''}';
                                  return DropdownMenuItem<String>(
                                    value: id,
                                    child: Text(label, overflow: TextOverflow.ellipsis),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    setState(() => _selectedVehicleId = val);
                                  }
                                },
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      if (_rotasOficiais.isNotEmpty) ...[
                        DropdownButtonFormField<String?>(
                          initialValue: _rotaOficialSelecionada?.remoteId,
                          isExpanded: true,
                          dropdownColor: colors.cardBackground,
                          decoration: InputDecoration(
                            labelText: 'Rota oficial com meta (opcional — autopreenche)',
                            prefixIcon: Icon(LucideIcons.target, size: 18, color: colors.primary),
                            labelStyle: GoogleFonts.lexend(fontSize: 12, color: colors.textMuted),
                            filled: true,
                            fillColor: colors.inputBackground,
                            border: OutlineInputBorder(
                              borderRadius: AppRadius.mdRadius,
                              borderSide: BorderSide(color: colors.border),
                            ),
                          ),
                          style: GoogleFonts.lexend(fontSize: 13, color: colors.textPrimary),
                          items: [
                            const DropdownMenuItem<String?>(
                              value: null,
                              child: Text('Informar rota manualmente'),
                            ),
                            ..._rotasOficiais.map((r) {
                              final metaEixo = r.obterMetaParaEixo(_extrairCodigoEixo(veiculo));
                              final metaLabel = metaEixo != null ? ' • Meta ${metaEixo.toStringAsFixed(2)} km/L' : '';
                              return DropdownMenuItem<String?>(
                                value: r.remoteId,
                                child: Text(
                                  '${r.tituloResumo}$metaLabel',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }),
                          ],
                          onChanged: (val) {
                            final encontrada = val == null
                                ? null
                                : _rotasOficiais.where((r) => r.remoteId == val).firstOrNull;
                            _aplicarRotaOficial(encontrada);
                          },
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],

                      CidadeEstadoPicker(
                        label: 'Origem',
                        icon: LucideIcons.mapPin,
                        cidade: _origemCidade,
                        uf: _origemUF,
                        hintCidade: 'Selecione a cidade de partida',
                        hintUF: 'UF',
                        onSelected: (cidade, uf) {
                          setState(() {
                            _origemCidade = cidade;
                            _origemUF = uf;
                          });
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      CidadeEstadoPicker(
                        label: 'Destino',
                        icon: LucideIcons.flag,
                        cidade: _destinoCidade,
                        uf: _destinoUF,
                        hintCidade: 'Selecione a cidade de destino',
                        hintUF: 'UF',
                        errorText: erroDestino,
                        onSelected: (cidade, uf) {
                          setState(() {
                            _destinoCidade = cidade;
                            _destinoUF = uf;
                          });
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      // Informação de referência do último odômetro
                      if (ultimaKmConhecida != null) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(LucideIcons.history, size: 12, color: colors.textMuted),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      'Último KM conhecido: ${OdometerValidator.formatKm(ultimaKmConhecida.toInt())} KM',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.lexend(
                                        fontSize: 11,
                                        color: colors.textMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            InkWell(
                              onTap: () {
                                _kmController.text = OdometerValidator.formatKm(ultimaKmConhecida.toInt());
                                setState(() {});
                              },
                              borderRadius: AppRadius.xsRadius,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                child: Row(
                                  children: [
                                    Icon(LucideIcons.copy, size: 12, color: colors.primary),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Usar último KM',
                                      style: GoogleFonts.lexend(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: colors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                      ],

                      OdometerInputField(
                        label: 'KM inicial',
                        icon: LucideIcons.gauge,
                        controller: _kmController,
                        hintText: 'Ex: 000.000.000',
                        errorText: erroKm,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Data/Hora de Início (permite lançamento retroativo)
                      InkWell(
                        onTap: _selecionarDataHoraInicio,
                        borderRadius: AppRadius.mdRadius,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: colors.inputBackground,
                            borderRadius: AppRadius.mdRadius,
                            border: Border.all(color: colors.border),
                          ),
                          child: Row(
                            children: [
                              Icon(LucideIcons.calendarClock, size: 18, color: colors.primary),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Data e hora de saída',
                                      style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                                    ),
                                    Text(
                                      DateFormat('dd/MM/yyyy • HH:mm').format(_dataInicio),
                                      style: GoogleFonts.lexend(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: colors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'Alterar',
                                style: GoogleFonts.lexend(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: colors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Seção expansível de dados operacionais complementares
                      InkWell(
                        onTap: () => setState(() => _mostrarDetalhesOperacionais = !_mostrarDetalhesOperacionais),
                        borderRadius: AppRadius.mdRadius,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: colors.surfaceOverlay,
                            borderRadius: AppRadius.mdRadius,
                            border: Border.all(color: colors.borderSubtle),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(LucideIcons.slidersHorizontal, size: 16, color: colors.primary),
                                  const SizedBox(width: AppSpacing.sm),
                                  Text(
                                    'Dados do frete (UP, Companhia, Regime, Carga)',
                                    style: GoogleFonts.lexend(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: colors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                _mostrarDetalhesOperacionais ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                                size: 16,
                                color: colors.textMuted,
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (_mostrarDetalhesOperacionais) ...[
                        const SizedBox(height: AppSpacing.md),
                        LabeledInputField(
                          label: 'Companhia / Local de origem (opcional)',
                          icon: LucideIcons.building2,
                          controller: _origemLocalController,
                          hintText: 'Ex: Terminal de Carga, Base de Carregamento...',
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LabeledInputField(
                          label: 'UP / Usina intermediária (opcional)',
                          icon: LucideIcons.factory,
                          controller: _pontoIntermediarioController,
                          hintText: 'Ex: Unidade Produtora, Ponto de Carga...',
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LabeledInputField(
                          label: 'Cliente / Local de destino (opcional)',
                          icon: LucideIcons.store,
                          controller: _destinoLocalController,
                          hintText: 'Ex: M1 Posto, Base Cuiabá...',
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        DropdownButtonFormField<String?>(
                          initialValue: _regimeCarga,
                          isExpanded: true,
                          dropdownColor: colors.cardBackground,
                          decoration: InputDecoration(
                            labelText: 'Regime de carga (opcional)',
                            labelStyle: GoogleFonts.lexend(fontSize: 12, color: colors.textMuted),
                            filled: true,
                            fillColor: colors.inputBackground,
                            border: OutlineInputBorder(
                              borderRadius: AppRadius.mdRadius,
                              borderSide: BorderSide(color: colors.border),
                            ),
                          ),
                          style: GoogleFonts.lexend(fontSize: 13, color: colors.textPrimary),
                          items: [
                            const DropdownMenuItem<String?>(value: null, child: Text('Não informado')),
                            ..._regimes.map((r) => DropdownMenuItem<String?>(
                                  value: r['value'],
                                  child: Text(r['label']!),
                                )),
                          ],
                          onChanged: (val) => setState(() => _regimeCarga = val),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              flex: 2,
                              child: LabeledInputField(
                                label: 'Capacidade / Carga (opcional)',
                                icon: LucideIcons.package,
                                controller: _capacidadeController,
                                hintText: 'Ex: 63000',
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _unidadeCarga,
                                dropdownColor: colors.cardBackground,
                                decoration: InputDecoration(
                                  labelText: 'Unid.',
                                  labelStyle: GoogleFonts.lexend(fontSize: 12, color: colors.textMuted),
                                  filled: true,
                                  fillColor: colors.inputBackground,
                                  border: OutlineInputBorder(
                                    borderRadius: AppRadius.mdRadius,
                                    borderSide: BorderSide(color: colors.border),
                                  ),
                                ),
                                style: GoogleFonts.lexend(fontSize: 13, color: colors.textPrimary),
                                items: _unidades
                                    .map((u) => DropdownMenuItem<String>(value: u, child: Text(u)))
                                    .toList(),
                                onChanged: (val) {
                                  if (val != null) setState(() => _unidadeCarga = val);
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LabeledInputField(
                          label: r'Adiantamento / Vale recebido (R$ — opcional)',
                          icon: LucideIcons.wallet,
                          controller: _adiantamentoController,
                          hintText: 'Ex: 500,00',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LabeledInputField(
                          label: 'Observações da viagem (opcional)',
                          icon: LucideIcons.fileText,
                          controller: _descricaoController,
                          hintText: 'Informações adicionais sobre o frete...',
                        ),
                      ],

                      const SizedBox(height: AppSpacing.xl),
                      const Spacer(),

                      ElevatedButton(
                        onPressed: formValido ? () => _iniciarViagem(colors, veiculo, ultimaKmConhecida) : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: formValido ? colors.success : colors.surfaceOverlay,
                          disabledBackgroundColor: colors.surfaceOverlay,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.lgRadius,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                          elevation: 0,
                        ),
                        child: _isSaving
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    formValido ? LucideIcons.playCircle : LucideIcons.lock,
                                    color: formValido ? Colors.white : colors.textHint,
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Text(
                                    'Começar viagem',
                                    style: GoogleFonts.lexend(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: formValido ? Colors.white : colors.textHint,
                                      letterSpacing: 0.9,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
            ),
          ],
        ),
      ),
    );
  }
}
