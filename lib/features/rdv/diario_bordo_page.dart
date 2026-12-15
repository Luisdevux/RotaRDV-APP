// lib/features/rdv/diario_bordo_page.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:isar/isar.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/local_database.dart';
import '../../core/network/dio_client.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/odometer_validator.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/labeled_input_field.dart';
import '../../core/widgets/network_status_bar.dart';
import '../../models/jornada_diaria_collection.dart';
import '../../services/sync_service.dart';
import '../auth/auth_viewmodel.dart';
import 'jornada_helper.dart';
import 'signature_pad_widget.dart';

class DiarioBordoPage extends StatefulWidget {
  final bool isTab;
  final ValueChanged<int>? onNavigateToTab;

  const DiarioBordoPage({
    super.key,
    this.isTab = false,
    this.onNavigateToTab,
  });

  @override
  State<DiarioBordoPage> createState() => _DiarioBordoPageState();
}

class _DiarioBordoPageState extends State<DiarioBordoPage> {
  DateTime _dataSelecionada = DateTime.now();
  JornadaDiariaCollection? _jornadaAtual;
  String _tipoDia = 'TRABALHO';
  bool _isSaving = false;
  int _diasConsecutivosTrabalho = 0;
  Map<String, dynamic>? _fechamentoCicloAtual;

  final TextEditingController _cidadeFolgaCtrl = TextEditingController();
  final TextEditingController _inicioLocalCtrl = TextEditingController();
  final TextEditingController _inicioHoraCtrl = TextEditingController();
  final TextEditingController _inicioKmCtrl = TextEditingController();
  final TextEditingController _refeicaoIniCtrl = TextEditingController();
  final TextEditingController _refeicaoFimCtrl = TextEditingController();
  final TextEditingController _pernoiteLocalCtrl = TextEditingController();
  final TextEditingController _pernoiteHoraCtrl = TextEditingController();
  final TextEditingController _pernoiteKmCtrl = TextEditingController();
  final TextEditingController _obsCtrl = TextEditingController();

  List<Map<String, dynamic>> _tempoEspera = [];
  List<Map<String, dynamic>> _eventos = [];
  List<Map<String, dynamic>> _ocorrencias = [];

  static const List<Map<String, String>> _tiposDia = [
    {'code': 'TRABALHO', 'label': 'Trabalho'},
    {'code': 'FOLGA', 'label': 'Folga'},
    {'code': 'ATESTADO', 'label': 'Atestado'},
    {'code': 'FERIAS', 'label': 'Férias'},
    {'code': 'MANUTENCAO_BASE', 'label': 'Manutenção'},
  ];

  static const List<Map<String, String>> _categoriasEvento = [
    {'code': 'CARREGAMENTO', 'label': 'Carregamento'},
    {'code': 'DESCARREGAMENTO', 'label': 'Descarga'},
    {'code': 'INTERVALO_DIRECAO', 'label': 'Intervalo Direção'},
    {'code': 'ABASTECIMENTO', 'label': 'Abastecimento'},
    {'code': 'AGUARDANDO_CARGA', 'label': 'Aguard. Carga'},
    {'code': 'AGUARDANDO_CARREGAMENTO', 'label': 'Aguard. Carreg.'},
    {'code': 'AGUARDANDO_DOCUMENTO', 'label': 'Aguard. Nota/CT-e'},
    {'code': 'POSTO_FISCAL', 'label': 'Posto Fiscal'},
    {'code': 'TROCA_NOTA', 'label': 'Troca de Nota'},
    {'code': 'INTERRUPCAO_RODOVIA', 'label': 'Interrup. Rodovia'},
    {'code': 'OUTROS', 'label': 'Outros'},
  ];

  VoidCallback? _syncListener;

  @override
  void initState() {
    super.initState();
    _syncListener = () {
      if (mounted) _carregarDia();
    };
    SyncService().syncEventNotifier.addListener(_syncListener!);
    _carregarDia();
  }

  @override
  void dispose() {
    if (_syncListener != null) {
      SyncService().syncEventNotifier.removeListener(_syncListener!);
    }
    _cidadeFolgaCtrl.dispose();
    _inicioLocalCtrl.dispose();
    _inicioHoraCtrl.dispose();
    _inicioKmCtrl.dispose();
    _refeicaoIniCtrl.dispose();
    _refeicaoFimCtrl.dispose();
    _pernoiteLocalCtrl.dispose();
    _pernoiteHoraCtrl.dispose();
    _pernoiteKmCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  String _formatDateIso(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);
  String _agoraHHmm() => DateFormat('HH:mm').format(DateTime.now());

  int _getDiaInicioCiclo(AuthViewModel authVM) {
    final rdv = authVM.companyConfig['rdv'];
    if (rdv is Map && rdv['dia_inicio_ciclo'] is num) {
      return (rdv['dia_inicio_ciclo'] as num).toInt().clamp(1, 28);
    }
    return 21;
  }

  String _calcularCiclo(DateTime dt, int diaInicioCiclo) =>
      JornadaHelper.calcularCiclo(dt, diaInicioCiclo);

  int _diffMinutos(String ini, String fim) => JornadaHelper.diffMinutos(ini, fim);

  Future<void> _selecionarHora(TextEditingController ctrl) async {
    final now = TimeOfDay.now();
    TimeOfDay initial = now;
    final norm = JornadaHelper.normalizarHora(ctrl.text);
    if (JornadaHelper.isHoraValida(norm, permitirVazio: false)) {
      final parts = norm.split(':');
      initial = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
    }
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked != null && mounted) {
      setState(() {
        ctrl.text = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  List<Map<String, dynamic>> _decodeList(String? raw) {
    if (raw == null || raw.trim().isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> _carregarDia() async {
    try {
      final authVM = context.read<AuthViewModel>();
      final isar = LocalDatabase.isar;
      final dataIso = _formatDateIso(_dataSelecionada);
      final diaInicio = _getDiaInicioCiclo(authVM);
      final ciclo = _calcularCiclo(_dataSelecionada, diaInicio);

      final existente = await isar.jornadaDiariaCollections
          .filter()
          .dataReferenciaEqualTo(dataIso)
          .findFirst();

      final todasDoCiclo = await isar.jornadaDiariaCollections
          .filter()
          .cicloReferenciaEqualTo(ciclo)
          .sortByDataReferencia()
          .findAll();

      int seq = 0;
      for (final d in todasDoCiclo) {
        if (d.dataReferencia.compareTo(dataIso) > 0) break;
        if (d.tipoDia == 'TRABALHO') {
          seq++;
        } else {
          seq = 0;
        }
      }

      // Verifica cache de fechamento do ciclo
      Map<String, dynamic>? fechamentoCiclo;
      final prefs = await SharedPreferences.getInstance();
      final fechStr = prefs.getString('fechamentosRdv');
      if (fechStr != null && fechStr.isNotEmpty) {
        try {
          final list = jsonDecode(fechStr);
          if (list is List) {
            for (final item in list) {
              if (item is Map && item['ciclo_referencia'] == ciclo) {
                fechamentoCiclo = Map<String, dynamic>.from(item);
                break;
              }
            }
          }
        } catch (_) {}
      }

      if (!mounted) return;
      setState(() {
        _jornadaAtual = existente;
        _diasConsecutivosTrabalho = seq;
        _fechamentoCicloAtual = fechamentoCiclo;
        _tipoDia = existente?.tipoDia ?? 'TRABALHO';
        _cidadeFolgaCtrl.text = existente?.cidadeFolga ?? '';
        _inicioLocalCtrl.text = existente?.inicioLocal ?? '';
        _inicioHoraCtrl.text = existente?.inicioHora ?? '';
        _inicioKmCtrl.text = existente?.inicioKm != null ? existente!.inicioKm!.toInt().toString() : '';
        _refeicaoIniCtrl.text = existente?.refeicaoInicio ?? '';
        _refeicaoFimCtrl.text = existente?.refeicaoTermino ?? '';
        _pernoiteLocalCtrl.text = existente?.pernoiteLocal ?? '';
        _pernoiteHoraCtrl.text = existente?.pernoiteHora ?? '';
        _pernoiteKmCtrl.text = existente?.pernoiteKm != null ? existente!.pernoiteKm!.toInt().toString() : '';
        _obsCtrl.text = existente?.observacoes ?? '';
        _tempoEspera = _decodeList(existente?.tempoEsperaJson);
        _eventos = _decodeList(existente?.eventosJson);
        _ocorrencias = _decodeList(existente?.ocorrenciasJson);
      });
    } catch (e) {
      debugPrint('[DiarioBordo] Erro ao carregar dia: $e');
    }
  }

  bool get _isCicloBloqueado {
    if (_jornadaAtual?.fechamentoRdvId != null && _jornadaAtual!.fechamentoRdvId!.isNotEmpty) {
      final st = _fechamentoCicloAtual?['status']?.toString();
      if (st == 'retificado') return false;
      return true;
    }
    final status = _fechamentoCicloAtual?['status']?.toString();
    return status == 'assinado_motorista' || status == 'fechado';
  }

  Future<void> _salvarDia(AppColorsExtension colors) async {
    if (_isSaving || _isCicloBloqueado) return;

    // Normaliza e valida horários HH:mm e consistência de odômetro antes de salvar
    final inicioHora = JornadaHelper.normalizarHora(_inicioHoraCtrl.text);
    final refIni = JornadaHelper.normalizarHora(_refeicaoIniCtrl.text);
    final refFim = JornadaHelper.normalizarHora(_refeicaoFimCtrl.text);
    final pernoiteHora = JornadaHelper.normalizarHora(_pernoiteHoraCtrl.text);
    final inicioKm = OdometerValidator.parseNumero(_inicioKmCtrl.text);
    final pernoiteKm = OdometerValidator.parseNumero(_pernoiteKmCtrl.text);

    if (_tipoDia == 'TRABALHO') {
      final camposHora = {
        'Hora de início da jornada': inicioHora,
        'Hora de início da refeição': refIni,
        'Hora de término da refeição': refFim,
        'Hora de pernoite': pernoiteHora,
      };
      for (final entry in camposHora.entries) {
        if (!JornadaHelper.isHoraValida(entry.value)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${entry.key} inválida. Use o formato HH:mm (ex: 06:30).'),
              backgroundColor: colors.warning,
            ),
          );
          return;
        }
      }
      if (inicioKm != null && pernoiteKm != null && pernoiteKm < inicioKm) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('KM de pernoite (${pernoiteKm.toInt()}) não pode ser menor que o KM de saída (${inicioKm.toInt()}).'),
            backgroundColor: colors.warning,
          ),
        );
        return;
      }
    }

    _inicioHoraCtrl.text = inicioHora;
    _refeicaoIniCtrl.text = refIni;
    _refeicaoFimCtrl.text = refFim;
    _pernoiteHoraCtrl.text = pernoiteHora;

    setState(() => _isSaving = true);

    try {
      final authVM = context.read<AuthViewModel>();
      final isar = LocalDatabase.isar;
      final dataIso = _formatDateIso(_dataSelecionada);
      final ciclo = _calcularCiclo(_dataSelecionada, _getDiaInicioCiclo(authVM));
      final veiculoId = (authVM.currentVehicle?['_id'] ?? authVM.currentVehicle?['id'])?.toString();

      final doc = _jornadaAtual ?? (JornadaDiariaCollection()..uuid = const Uuid().v4());
      doc
        ..dataReferencia = dataIso
        ..cicloReferencia = ciclo
        ..tipoDia = _tipoDia
        ..cidadeFolga = _cidadeFolgaCtrl.text.trim().isNotEmpty ? _cidadeFolgaCtrl.text.trim() : null
        ..veiculoId = veiculoId
        ..inicioLocal = _inicioLocalCtrl.text.trim().isNotEmpty ? _inicioLocalCtrl.text.trim() : null
        ..inicioHora = inicioHora.isNotEmpty ? inicioHora : null
        ..inicioKm = inicioKm
        ..refeicaoInicio = refIni.isNotEmpty ? refIni : null
        ..refeicaoTermino = refFim.isNotEmpty ? refFim : null
        ..pernoiteLocal = _pernoiteLocalCtrl.text.trim().isNotEmpty ? _pernoiteLocalCtrl.text.trim() : null
        ..pernoiteHora = pernoiteHora.isNotEmpty ? pernoiteHora : null
        ..pernoiteKm = pernoiteKm
        ..tempoEsperaJson = _tempoEspera.isNotEmpty ? jsonEncode(_tempoEspera) : null
        ..eventosJson = _eventos.isNotEmpty ? jsonEncode(_eventos) : null
        ..ocorrenciasJson = _ocorrencias.isNotEmpty ? jsonEncode(_ocorrencias) : null
        ..observacoes = _obsCtrl.text.trim().isNotEmpty ? _obsCtrl.text.trim() : null
        ..statusSincronizacao = _jornadaAtual == null ? 'criado' : 'editado'
        ..motivoErroValidacao = null;

      await isar.writeTxn(() async {
        await isar.jornadaDiariaCollections.put(doc);
      });

      SyncService().syncAll();
      await _carregarDia();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Diário de bordo salvo offline e enviado para sincronização!'),
          backgroundColor: colors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao salvar diário: $e'),
          backgroundColor: colors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _abrirModalNovoEvento(String categoriaInicial) async {
    final localCtrl = TextEditingController();
    final iniCtrl = TextEditingController(text: _agoraHHmm());
    final fimCtrl = TextEditingController();
    final motivoCtrl = TextEditingController();
    String cat = categoriaInicial;

    final salvo = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final colors = ctx.colors;
        return StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Registrar Evento Diário (Verso RDV)',
                    style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.bold, color: colors.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: cat,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Categoria do Evento'),
                    items: _categoriasEvento
                        .map((c) => DropdownMenuItem<String>(value: c['code'], child: Text(c['label']!)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setModalState(() => cat = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: iniCtrl,
                          decoration: const InputDecoration(labelText: 'Hora Início (HH:mm)'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: fimCtrl,
                          decoration: const InputDecoration(labelText: 'Hora Término (HH:mm)'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: localCtrl,
                    decoration: const InputDecoration(labelText: 'Local / Usina / Posto'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: motivoCtrl,
                    decoration: const InputDecoration(labelText: 'Motivo / Observação'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: const Text('Adicionar evento'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    if (salvo == true) {
      final ini = JornadaHelper.normalizarHora(iniCtrl.text);
      final fim = JornadaHelper.normalizarHora(fimCtrl.text);
      if (JornadaHelper.isHoraValida(ini, permitirVazio: false) && JornadaHelper.isHoraValida(fim)) {
        setState(() {
          _eventos.add({
            '_id': const Uuid().v4(),
            'categoria': cat,
            'hora_inicio': ini,
            'hora_termino': fim,
            'local': localCtrl.text.trim(),
            'motivo': motivoCtrl.text.trim(),
          });
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Horário do evento inválido. Use o formato HH:mm.')),
        );
      }
    }
    localCtrl.dispose();
    iniCtrl.dispose();
    fimCtrl.dispose();
    motivoCtrl.dispose();
  }

  Future<void> _abrirModalTempoEspera() async {
    final localCtrl = TextEditingController();
    final iniCtrl = TextEditingController(text: _agoraHHmm());
    final fimCtrl = TextEditingController();
    final obsCtrl = TextEditingController();

    final salvo = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final colors = ctx.colors;
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Registrar Tempo de Espera (Art. 235-C)',
                  style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.bold, color: colors.textPrimary),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: iniCtrl,
                        decoration: const InputDecoration(labelText: 'Início (HH:mm)'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: fimCtrl,
                        decoration: const InputDecoration(labelText: 'Término (HH:mm)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: localCtrl,
                  decoration: const InputDecoration(labelText: 'Local (Usina / Posto Fiscal / Base)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: obsCtrl,
                  decoration: const InputDecoration(labelText: 'Motivo da Espera'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Adicionar Tempo de Espera'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (salvo == true) {
      final ini = JornadaHelper.normalizarHora(iniCtrl.text);
      final fim = JornadaHelper.normalizarHora(fimCtrl.text);
      if (JornadaHelper.isHoraValida(ini, permitirVazio: false) && JornadaHelper.isHoraValida(fim)) {
        setState(() {
          _tempoEspera.add({
            '_id': const Uuid().v4(),
            'hora_inicio': ini,
            'hora_termino': fim,
            'local': localCtrl.text.trim(),
            'observacao': obsCtrl.text.trim(),
          });
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Horário de espera inválido. Use o formato HH:mm.')),
        );
      }
    }
    localCtrl.dispose();
    iniCtrl.dispose();
    fimCtrl.dispose();
    obsCtrl.dispose();
  }

  Future<void> _abrirModalOcorrencia() async {
    final localCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final autCtrl = TextEditingController();

    final salvo = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final colors = ctx.colors;
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Registrar Ocorrência / Fiscalização',
                  style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.bold, color: colors.textPrimary),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: localCtrl,
                  decoration: const InputDecoration(labelText: 'Local / Rodovia / KM'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Descrição da Ocorrência *'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: autCtrl,
                  decoration: const InputDecoration(labelText: 'Autorizado por (opcional)'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Registrar Ocorrência'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (salvo == true && descCtrl.text.trim().length >= 2) {
      setState(() {
        _ocorrencias.add({
          '_id': const Uuid().v4(),
          'local': localCtrl.text.trim(),
          'descricao': descCtrl.text.trim(),
          'autorizado_por': autCtrl.text.trim(),
          'data_hora': DateTime.now().toIso8601String(),
        });
      });
    }
    localCtrl.dispose();
    descCtrl.dispose();
    autCtrl.dispose();
  }

  Future<void> _abrirModalAssinaturaCiclo(String ciclo) async {
    final padCtrl = SignaturePadController();
    final senhaCtrl = TextEditingController();
    bool aceitouTermo = false;
    bool enviando = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final colors = ctx.colors;
        return StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Fechar e Assinar Ciclo RDV $ciclo',
                    style: GoogleFonts.lexend(fontSize: 17, fontWeight: FontWeight.bold, color: colors.textPrimary),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Após a assinatura, os apontamentos deste ciclo serão selados com hash criptográfico SHA-256 e bloqueados contra alterações.',
                    style: GoogleFonts.lexend(fontSize: 12, color: colors.textMuted),
                  ),
                  const SizedBox(height: 14),
                  SignaturePadWidget(controller: padCtrl, height: 170),
                  const SizedBox(height: 8),
                  TextField(
                    controller: senhaCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Senha de confirmação (opcional para conta Google)',
                      prefixIcon: Icon(LucideIcons.lock, size: 16),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    value: aceitouTermo,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      'Declaro que os horários de jornada, descansos e eventos registrados neste ciclo são verdadeiros (Lei 13.103/2015).',
                      style: GoogleFonts.lexend(fontSize: 11, color: colors.textSecondary),
                    ),
                    onChanged: (v) => setModalState(() => aceitouTermo = v ?? false),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: (enviando || !aceitouTermo)
                        ? null
                        : () async {
                            final bytes = await padCtrl.exportPngBytes();
                            if (bytes == null) {
                              if (ctx.mounted) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  const SnackBar(content: Text('Desenhe sua assinatura antes de confirmar.')),
                                );
                              }
                              return;
                            }
                            setModalState(() => enviando = true);
                            try {
                              await SyncService().syncAll();
                              final res = await DioClient.post(
                                '/rdv-fechamentos/assinar-motorista',
                                body: {
                                  'ciclo_referencia': ciclo,
                                  'assinatura_base64': 'data:image/png;base64,${base64Encode(bytes)}',
                                  'termo_aceite': true,
                                  if (senhaCtrl.text.trim().isNotEmpty)
                                    'senha_confirmacao': senhaCtrl.text.trim(),
                                },
                              );
                              if (res.statusCode == 200 || res.statusCode == 201) {
                                await SyncService().pullSync();
                                if (ctx.mounted) Navigator.pop(ctx);
                                await _carregarDia();
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('RDV do ciclo $ciclo assinado e selado com SHA-256!'),
                                      backgroundColor: colors.success,
                                    ),
                                  );
                                }
                              } else {
                                final parsed = jsonDecode(res.body);
                                final msg = parsed['message']?.toString() ?? 'Falha ao assinar RDV.';
                                if (ctx.mounted) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                    SnackBar(content: Text(msg), backgroundColor: colors.error),
                                  );
                                }
                              }
                            } catch (e) {
                              if (ctx.mounted) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  SnackBar(content: Text('Erro ao assinar ciclo: $e'), backgroundColor: colors.error),
                                );
                              }
                            } finally {
                              if (ctx.mounted) setModalState(() => enviando = false);
                            }
                          },
                    icon: enviando
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(LucideIcons.shieldCheck, size: 18, color: Colors.white),
                    label: Text(
                      enviando ? 'Selando RDV...' : 'Confirmar e Assinar RDV',
                      style: GoogleFonts.lexend(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.success,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    padCtrl.dispose();
    senhaCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final authVM = context.watch<AuthViewModel>();
    final diaInicioCiclo = _getDiaInicioCiclo(authVM);
    final cicloAtual = _calcularCiclo(_dataSelecionada, diaInicioCiclo);
    final rdvCfg = authVM.companyConfig['rdv'] is Map ? authVM.companyConfig['rdv'] as Map : const {};
    final int refeicaoMin = (rdvCfg['refeicao_minima_minutos'] is num)
        ? (rdvCfg['refeicao_minima_minutos'] as num).toInt()
        : 60;
    final int maxDiasSemFolga = (rdvCfg['max_dias_sem_folga'] is num)
        ? (rdvCfg['max_dias_sem_folga'] as num).toInt()
        : 7;

    final minRefeicao = _diffMinutos(_refeicaoIniCtrl.text, _refeicaoFimCtrl.text);
    final bool alertaRefeicao = _tipoDia == 'TRABALHO' && minRefeicao > 0 && minRefeicao < refeicaoMin;
    final bool alertaFolga = _diasConsecutivosTrabalho >= maxDiasSemFolga;
    final bool bloqueado = _isCicloBloqueado;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.headerBackground,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Diário de Bordo (RDV)',
              style: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.bold, color: colors.textPrimary),
            ),
            Text(
              'Ciclo $cicloAtual (início dia $diaInicioCiclo) • Lei 13.103',
              style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
            ),
          ],
        ),
        actions: [
          if (!bloqueado)
            TextButton.icon(
              onPressed: () => _abrirModalAssinaturaCiclo(cicloAtual),
              icon: Icon(LucideIcons.penTool, size: 15, color: colors.primary),
              label: Text(
                'Assinar Ciclo',
                style: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.bold, color: colors.primary),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const NetworkStatusBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Seletor de Data do Diário
                    AppCard(
                      backgroundColor: colors.cardBackground,
                      borderColor: colors.borderSubtle,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() => _dataSelecionada = _dataSelecionada.subtract(const Duration(days: 1)));
                              _carregarDia();
                            },
                            icon: Icon(LucideIcons.chevronLeft, color: colors.primary),
                          ),
                          InkWell(
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: _dataSelecionada,
                                firstDate: DateTime(DateTime.now().year - 1),
                                lastDate: DateTime.now().add(const Duration(days: 1)),
                              );
                              if (picked != null) {
                                setState(() => _dataSelecionada = picked);
                                _carregarDia();
                              }
                            },
                            child: Column(
                              children: [
                                Text(
                                  DateFormat("EEEE, dd/MM/yyyy", 'pt_BR').format(_dataSelecionada),
                                  style: GoogleFonts.lexend(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: colors.textPrimary,
                                  ),
                                ),
                                Text(
                                  _jornadaAtual == null ? 'Novo registro do dia' : 'Sincronização: ${_jornadaAtual!.statusSincronizacao}',
                                  style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() => _dataSelecionada = _dataSelecionada.add(const Duration(days: 1)));
                              _carregarDia();
                            },
                            icon: Icon(LucideIcons.chevronRight, color: colors.primary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    if (bloqueado)
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        margin: const EdgeInsets.only(bottom: AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.success.withValues(alpha: 0.12),
                          borderRadius: AppRadius.mdRadius,
                          border: Border.all(color: colors.success.withValues(alpha: 0.35)),
                        ),
                        child: Row(
                          children: [
                            Icon(LucideIcons.shieldCheck, color: colors.success, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ciclo $cicloAtual assinado e selado com SHA-256. Alterações bloqueadas (anti-rasura).',
                                    style: GoogleFonts.lexend(fontSize: 12, color: colors.textPrimary),
                                  ),
                                  if ((_fechamentoCicloAtual?['hash_sha256']?.toString() ?? '').length >= 16)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        'SHA-256: ${_fechamentoCicloAtual!['hash_sha256'].toString().substring(0, 16)}...${_fechamentoCicloAtual!['hash_sha256'].toString().substring(_fechamentoCicloAtual!['hash_sha256'].toString().length - 8)}',
                                        style: GoogleFonts.jetBrainsMono(fontSize: 10, color: colors.textMuted),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (alertaFolga || alertaRefeicao)
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        margin: const EdgeInsets.only(bottom: AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.warning.withValues(alpha: 0.12),
                          borderRadius: AppRadius.mdRadius,
                          border: Border.all(color: colors.warning.withValues(alpha: 0.35)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (alertaFolga)
                              Text(
                                '⚠ Atenção CLT: $_diasConsecutivosTrabalho dia(s) consecutivo(s) trabalhados (limite: $maxDiasSemFolga dias sem folga).',
                                style: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600, color: colors.warning),
                              ),
                            if (alertaRefeicao)
                              Text(
                                '⚠ Refeição registrada ($minRefeicao min) abaixo do mínimo de $refeicaoMin min.',
                                style: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600, color: colors.warning),
                              ),
                          ],
                        ),
                      ),

                    // Tipo do Dia
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _tiposDia.map((t) {
                        final selected = _tipoDia == t['code'];
                        return ChoiceChip(
                          label: Text(t['label']!, style: GoogleFonts.lexend(fontSize: 12)),
                          selected: selected,
                          onSelected: bloqueado ? null : (_) => setState(() => _tipoDia = t['code']!),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    if (_tipoDia == 'FOLGA') ...[
                      LabeledInputField(
                        label: 'Cidade da Folga *',
                        icon: LucideIcons.mapPin,
                        controller: _cidadeFolgaCtrl,
                        hintText: 'Ex: Porto Velho/RO',
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ] else if (_tipoDia == 'TRABALHO') ...[
                      // Bloco Início da Jornada
                      AppCard(
                        backgroundColor: colors.cardBackground,
                        borderColor: colors.borderSubtle,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '1. Início de Jornada',
                                  style: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.bold, color: colors.textPrimary),
                                ),
                                if (!bloqueado)
                                  TextButton(
                                    onPressed: () => setState(() => _inicioHoraCtrl.text = _agoraHHmm()),
                                    child: const Text('Agora'),
                                  ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _inicioHoraCtrl,
                                    readOnly: bloqueado,
                                    decoration: InputDecoration(
                                      labelText: 'Hora (HH:mm)',
                                      hintText: '06:00',
                                      suffixIcon: bloqueado
                                          ? null
                                          : IconButton(
                                              icon: const Icon(LucideIcons.clock, size: 16),
                                              onPressed: () => _selecionarHora(_inicioHoraCtrl),
                                            ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _inicioKmCtrl,
                                    readOnly: bloqueado,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(labelText: 'KM Saída', hintText: '100000'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _inicioLocalCtrl,
                              readOnly: bloqueado,
                              decoration: const InputDecoration(labelText: 'Local de Saída', hintText: 'Ex: Porto Velho/RO'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Bloco Refeição
                      AppCard(
                        backgroundColor: colors.cardBackground,
                        borderColor: colors.borderSubtle,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '2. Refeição (mín. ${refeicaoMin}min)',
                                  style: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.bold, color: colors.textPrimary),
                                ),
                                if (minRefeicao > 0)
                                  Text(
                                    '${minRefeicao}min',
                                    style: GoogleFonts.lexend(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: minRefeicao >= refeicaoMin ? colors.success : colors.warning,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _refeicaoIniCtrl,
                                    readOnly: bloqueado,
                                    onChanged: (_) => setState(() {}),
                                    decoration: InputDecoration(
                                      labelText: 'Início',
                                      hintText: '12:00',
                                      suffixIcon: bloqueado
                                          ? null
                                          : IconButton(
                                              icon: const Icon(LucideIcons.clock, size: 16),
                                              onPressed: () => setState(() => _refeicaoIniCtrl.text = _agoraHHmm()),
                                            ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _refeicaoFimCtrl,
                                    readOnly: bloqueado,
                                    onChanged: (_) => setState(() {}),
                                    decoration: InputDecoration(
                                      labelText: 'Término',
                                      hintText: '13:00',
                                      suffixIcon: bloqueado
                                          ? null
                                          : IconButton(
                                              icon: const Icon(LucideIcons.clock, size: 16),
                                              onPressed: () => setState(() => _refeicaoFimCtrl.text = _agoraHHmm()),
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Bloco Pernoite
                      AppCard(
                        backgroundColor: colors.cardBackground,
                        borderColor: colors.borderSubtle,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '3. Pernoite / Fim do Dia',
                                  style: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.bold, color: colors.textPrimary),
                                ),
                                if (!bloqueado)
                                  TextButton(
                                    onPressed: () => setState(() => _pernoiteHoraCtrl.text = _agoraHHmm()),
                                    child: const Text('Agora'),
                                  ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _pernoiteHoraCtrl,
                                    readOnly: bloqueado,
                                    decoration: InputDecoration(
                                      labelText: 'Hora (HH:mm)',
                                      hintText: '18:30',
                                      suffixIcon: bloqueado
                                          ? null
                                          : IconButton(
                                              icon: const Icon(LucideIcons.clock, size: 16),
                                              onPressed: () => _selecionarHora(_pernoiteHoraCtrl),
                                            ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _pernoiteKmCtrl,
                                    readOnly: bloqueado,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(labelText: 'KM Pernoite', hintText: '100450'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _pernoiteLocalCtrl,
                              readOnly: bloqueado,
                              decoration: const InputDecoration(labelText: 'Local de Pernoite', hintText: 'Ex: Posto Trevo / Ji-Paraná'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Eventos Diários Rápidos (Verso Doc 62)
                      AppCard(
                        backgroundColor: colors.cardBackground,
                        borderColor: colors.borderSubtle,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '4. Eventos Diários (Verso RDV)',
                              style: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.bold, color: colors.textPrimary),
                            ),
                            const SizedBox(height: 8),
                            if (!bloqueado)
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: _categoriasEvento.take(8).map((c) {
                                  return ActionChip(
                                    label: Text('+ ${c['label']}', style: GoogleFonts.lexend(fontSize: 11)),
                                    onPressed: () => _abrirModalNovoEvento(c['code']!),
                                  );
                                }).toList(),
                              ),
                            if (_eventos.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              ..._eventos.asMap().entries.map((entry) {
                                final ev = entry.value;
                                return ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(
                                    '${ev['categoria']} • ${ev['hora_inicio'] ?? ''} - ${ev['hora_termino'] ?? ''}',
                                    style: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: Text(
                                    [ev['local'], ev['motivo']].where((s) => s != null && s.toString().isNotEmpty).join(' — '),
                                    style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                                  ),
                                  trailing: bloqueado
                                      ? null
                                      : IconButton(
                                          icon: Icon(LucideIcons.trash2, size: 15, color: colors.error),
                                          onPressed: () => setState(() => _eventos.removeAt(entry.key)),
                                        ),
                                );
                              }),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Bloco Tempo de Espera (CLT Art. 235-C)
                      AppCard(
                        backgroundColor: colors.cardBackground,
                        borderColor: colors.borderSubtle,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '5. Tempo de Espera (${_tempoEspera.length})',
                                  style: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.bold, color: colors.textPrimary),
                                ),
                                if (!bloqueado)
                                  TextButton.icon(
                                    onPressed: _abrirModalTempoEspera,
                                    icon: const Icon(LucideIcons.plus, size: 14),
                                    label: const Text('Adicionar'),
                                  ),
                              ],
                            ),
                            if (_tempoEspera.isEmpty)
                              Text(
                                'Nenhum período de espera em carga/descarga ou fiscalização.',
                                style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                              )
                            else
                              ..._tempoEspera.asMap().entries.map((entry) {
                                final te = entry.value;
                                return ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(
                                    '${te['hora_inicio'] ?? ''} - ${te['hora_termino'] ?? '--:--'} • ${te['local'] ?? ''}',
                                    style: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: (te['observacao']?.toString().isNotEmpty ?? false)
                                      ? Text(
                                          te['observacao'].toString(),
                                          style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                                        )
                                      : null,
                                  trailing: bloqueado
                                      ? null
                                      : IconButton(
                                          icon: Icon(LucideIcons.trash2, size: 15, color: colors.error),
                                          onPressed: () => setState(() => _tempoEspera.removeAt(entry.key)),
                                        ),
                                );
                              }),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Bloco Ocorrências / Fiscalização
                      AppCard(
                        backgroundColor: colors.cardBackground,
                        borderColor: colors.borderSubtle,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '6. Ocorrências & Fiscalização (${_ocorrencias.length})',
                                  style: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.bold, color: colors.textPrimary),
                                ),
                                if (!bloqueado)
                                  TextButton.icon(
                                    onPressed: _abrirModalOcorrencia,
                                    icon: const Icon(LucideIcons.plus, size: 14),
                                    label: const Text('Registrar'),
                                  ),
                              ],
                            ),
                            if (_ocorrencias.isEmpty)
                              Text(
                                'Nenhuma ocorrência excepcional registrada neste dia.',
                                style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                              )
                            else
                              ..._ocorrencias.asMap().entries.map((entry) {
                                final oc = entry.value;
                                return ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(
                                    oc['descricao']?.toString() ?? '',
                                    style: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: Text(
                                    [
                                      if ((oc['local']?.toString() ?? '').isNotEmpty) oc['local'],
                                      if ((oc['autorizado_por']?.toString() ?? '').isNotEmpty)
                                        'Aut.: ${oc['autorizado_por']}',
                                    ].join(' • '),
                                    style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                                  ),
                                  trailing: bloqueado
                                      ? null
                                      : IconButton(
                                          icon: Icon(LucideIcons.trash2, size: 15, color: colors.error),
                                          onPressed: () => setState(() => _ocorrencias.removeAt(entry.key)),
                                        ),
                                );
                              }),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],

                    LabeledInputField(
                      label: 'Observações / Ocorrências do Dia (opcional)',
                      icon: LucideIcons.fileText,
                      controller: _obsCtrl,
                      hintText: 'Ex: Fiscalização PRF, fila na usina, interdição...',
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    if (!bloqueado)
                      ElevatedButton.icon(
                        onPressed: _isSaving ? null : () => _salvarDia(colors),
                        icon: _isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Icon(LucideIcons.save, color: Colors.white, size: 18),
                        label: Text(
                          _isSaving ? 'Salvando...' : 'Salvar apontamento do dia',
                          style: GoogleFonts.lexend(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
                        ),
                      ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
