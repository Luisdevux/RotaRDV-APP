// lib/features/despesas/nova_despesa_page.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/labeled_input_field.dart';
import '../../core/widgets/liters_input_field.dart';
import '../../core/widgets/network_status_bar.dart';
import '../../core/widgets/odometer_input_field.dart';
import '../../models/viagem_collection.dart';
import '../auth/auth_viewmodel.dart';
import '../home/home_viewmodel.dart';
import 'cupom_fiscal_parser.dart';
import 'cupom_ocr_service.dart';
import 'despesa_viewmodel.dart';
import 'nova_despesa_draft_manager.dart';
import 'nova_despesa_field_helper.dart';
import 'nova_despesa_form_validator.dart';
import 'widgets/categoria_selector_grid.dart';
import 'widgets/comprovante_picker_widget.dart';
import 'widgets/cupom_qr_scanner_modal.dart';
import 'widgets/currency_input_field.dart';
import 'widgets/nova_despesa_categoria_banner.dart';
import 'widgets/nova_despesa_seletor_combustivel.dart';
import 'widgets/nova_despesa_sem_viagem.dart';

// Tela de lançamento e auditoria de despesas operacionais e abastecimentos
class NovaDespesaPage extends StatefulWidget {
  final String? viagemId;
  final CategoriaDespesa? initialCategoria;
  final File? fotoRecuperada;
  final double? initialValor;
  final String? initialLocal;
  final String? initialDescricao;
  final String? initialLitros;
  final String? initialKm;
  final String? initialCombustivel;
  final String? initialNumeroNota;
  final String? initialValorLitro;
  final bool? initialTanqueCheio;
  final bool? initialPagoPeloMotorista;
  final String? initialTipoRefeicao;
  final DateTime? initialDataDespesa;
  final String? initialChaveNfe;
  final String? initialCnpjFornecedor;
  final String? initialOrigemLeitura;

  const NovaDespesaPage({
    super.key,
    this.viagemId,
    this.initialCategoria,
    this.fotoRecuperada,
    this.initialValor,
    this.initialLocal,
    this.initialDescricao,
    this.initialLitros,
    this.initialKm,
    this.initialCombustivel,
    this.initialNumeroNota,
    this.initialValorLitro,
    this.initialTanqueCheio,
    this.initialPagoPeloMotorista,
    this.initialTipoRefeicao,
    this.initialDataDespesa,
    this.initialChaveNfe,
    this.initialCnpjFornecedor,
    this.initialOrigemLeitura,
  });

  @override
  State<NovaDespesaPage> createState() => _NovaDespesaPageState();
}

class _NovaDespesaPageState extends State<NovaDespesaPage> {
  CategoriaDespesa? _categoria;
  File? _comprovanteFile;
  bool _fotoTiradaNoApp = false;
  double _valorTotal = 0.0;
  DateTime _dataDespesa = DateTime.now();
  bool _tanqueCheio = true;
  bool _pagoPeloMotorista = false;
  String? _tipoRefeicao;
  bool _syncingValorLitro = false;
  String? _chaveNfe;
  String? _cnpjFornecedor;
  String _origemLeitura = 'MANUAL';
  bool _lendoOcr = false;

  final TextEditingController _valorController = TextEditingController();
  final TextEditingController _valorLitroController = TextEditingController();
  final TextEditingController _numeroNotaController = TextEditingController();
  final TextEditingController _localController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _litrosController = TextEditingController();
  final TextEditingController _kmAtualController = TextEditingController();

  String _tipoCombustivel = 'DIESEL_S10';
  bool _combustivelInicializado = false;

  static const List<String> _tiposRefeicao = [
    'Café da manhã',
    'Almoço',
    'Janta',
    'Lanche',
    'Outro',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Inicializa o combustível padrão com base no veículo real da viagem (suporta Diesel, Gasolina, Etanol e null)
    if (!_combustivelInicializado) {
      _combustivelInicializado = true;
      if (widget.initialCombustivel == null || widget.initialCombustivel!.isEmpty) {
        final authVM = context.read<AuthViewModel>();
        final homeVM = context.read<HomeViewModel>();
        final viagemAtiva = homeVM.todasViagens.where((v) => v.status == 'em_andamento').firstOrNull;
        final targetId = widget.viagemId ?? viagemAtiva?.uuid;
        final viagemObj = homeVM.todasViagens.cast<ViagemCollection?>().firstWhere(
              (v) => v?.uuid == targetId,
              orElse: () => null,
            );
        final veiculo = authVM.findVehicleById(viagemObj?.veiculoId);
        final pref = veiculo?['combustivel_preferencial']?.toString().toUpperCase();
        final opcoes = NovaDespesaSeletorCombustivel.obterOpcoesCombustivel(pref);
        if (pref != null && opcoes.contains(pref)) {
          _tipoCombustivel = pref;
        } else {
          _tipoCombustivel = opcoes.first;
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _categoria = widget.initialCategoria;
    _inicializarCampos();
    _recuperarFotoSePendente();
  }

  // Restaura valores iniciais fornecidos por parâmetros de rota ou deep links
  void _inicializarCampos() {
    if (widget.fotoRecuperada != null) {
      _comprovanteFile = widget.fotoRecuperada;
      _fotoTiradaNoApp = true;
      if (widget.initialValor == null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _comprovanteFile != null) {
            _executarOcrNaFoto(_comprovanteFile!, manual: false);
          }
        });
      }
    }
    if (widget.initialValor != null && widget.initialValor! > 0) {
      _valorTotal = widget.initialValor!;
      final formatter = NumberFormat.currency(locale: 'pt_BR', symbol: '', decimalDigits: 2);
      _valorController.text = formatter.format(_valorTotal).trim();
    }
    if (widget.initialLocal?.isNotEmpty ?? false) {
      _localController.text = widget.initialLocal!;
    }
    if (widget.initialDescricao?.isNotEmpty ?? false) {
      _descricaoController.text = widget.initialDescricao!;
    }
    if (widget.initialLitros?.isNotEmpty ?? false) {
      _litrosController.text = widget.initialLitros!;
    }
    if (widget.initialKm?.isNotEmpty ?? false) {
      _kmAtualController.text = widget.initialKm!;
    }
    if (widget.initialCombustivel?.isNotEmpty ?? false) {
      _tipoCombustivel = widget.initialCombustivel!;
    }
    if (widget.initialNumeroNota?.isNotEmpty ?? false) {
      _numeroNotaController.text = widget.initialNumeroNota!;
    }
    if (widget.initialValorLitro?.isNotEmpty ?? false) {
      _valorLitroController.text = widget.initialValorLitro!;
    }
    if (widget.initialTanqueCheio != null) {
      _tanqueCheio = widget.initialTanqueCheio!;
    }
    if (widget.initialPagoPeloMotorista != null) {
      _pagoPeloMotorista = widget.initialPagoPeloMotorista!;
    }
    if (widget.initialTipoRefeicao?.isNotEmpty ?? false) {
      _tipoRefeicao = widget.initialTipoRefeicao!;
    }
    if (widget.initialDataDespesa != null) {
      _dataDespesa = widget.initialDataDespesa!;
    }
    if (widget.initialChaveNfe?.isNotEmpty ?? false) {
      _chaveNfe = widget.initialChaveNfe;
    }
    if (widget.initialCnpjFornecedor?.isNotEmpty ?? false) {
      _cnpjFornecedor = widget.initialCnpjFornecedor;
    }
    if (widget.initialOrigemLeitura?.isNotEmpty ?? false) {
      _origemLeitura = widget.initialOrigemLeitura!;
    }
  }

  // Recupera comprovante pendente caso a câmera externa tenha reiniciado o processo
  Future<void> _recuperarFotoSePendente() async {
    final file = await NovaDespesaDraftManager.recuperarFotoPerdida();
    if (file != null && mounted) {
      setState(() {
        _comprovanteFile = file;
        _fotoTiradaNoApp = true;
      });
    }
  }

  @override
  void dispose() {
    _valorController.dispose();
    _valorLitroController.dispose();
    _numeroNotaController.dispose();
    _localController.dispose();
    _descricaoController.dispose();
    _litrosController.dispose();
    _kmAtualController.dispose();
    super.dispose();
  }

  void _recalcularValorLitroDeTotal() {
    if (_syncingValorLitro) return;
    final litros = NovaDespesaFormValidator.parseNumero(_litrosController.text);
    if (litros != null && litros > 0 && _valorTotal > 0) {
      _syncingValorLitro = true;
      _valorLitroController.text = (_valorTotal / litros).toStringAsFixed(4).replaceAll('.', ',');
      _syncingValorLitro = false;
    }
  }

  void _recalcularTotalDeValorLitro(String texto) {
    if (_syncingValorLitro) return;
    final vl = NovaDespesaFormValidator.parseNumero(texto);
    final litros = NovaDespesaFormValidator.parseNumero(_litrosController.text);
    if (vl != null && vl > 0 && litros != null && litros > 0) {
      _syncingValorLitro = true;
      final total = double.parse((vl * litros).toStringAsFixed(2));
      _valorTotal = total;
      final formatter = NumberFormat.currency(locale: 'pt_BR', symbol: '', decimalDigits: 2);
      _valorController.text = formatter.format(total).trim();
      _syncingValorLitro = false;
    }
  }

  Future<void> _selecionarDataHoraDespesa() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dataDespesa,
      firstDate: DateTime(now.year - 2),
      lastDate: now.add(const Duration(days: 1)),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dataDespesa),
    );
    if (!mounted) return;

    setState(() {
      _dataDespesa = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime?.hour ?? _dataDespesa.hour,
        pickedTime?.minute ?? _dataDespesa.minute,
      );
    });
  }

  /// Aplica campos extraídos via QR Code fiscal (NFC-e / SAT / DANFE) ou OCR on-device (ML Kit).
  void _aplicarResultadoLeituraCupom(
    CupomFiscalResultado res, {
    bool sobrescreverExistentes = false,
  }) {
    final preenchidos = <String>[];
    final formatter = NumberFormat.currency(locale: 'pt_BR', symbol: '', decimalDigits: 2);

    setState(() {
      _origemLeitura = res.origemLeitura;
      if (res.chaveNfe != null && res.chaveNfe!.isNotEmpty) {
        _chaveNfe = res.chaveNfe;
        preenchidos.add('Chave NF-e');
      }
      if (res.cnpjFornecedor != null && res.cnpjFornecedor!.isNotEmpty) {
        _cnpjFornecedor = res.cnpjFornecedor;
      }
      if (_categoria == null && res.categoriaSugerida != null) {
        _categoria = CategoriaDespesa.fromCodigo(res.categoriaSugerida!);
        preenchidos.add('Categoria');
      }
      if (res.numeroNota != null &&
          res.numeroNota!.isNotEmpty &&
          (sobrescreverExistentes || _numeroNotaController.text.trim().isEmpty)) {
        _numeroNotaController.text = res.numeroNota!;
        preenchidos.add('Nº Nota');
      }
      if (res.local != null &&
          res.local!.isNotEmpty &&
          (sobrescreverExistentes || _localController.text.trim().isEmpty)) {
        _localController.text = res.local!;
        preenchidos.add('Estabelecimento');
      }
      if (res.valorTotal != null &&
          res.valorTotal! > 0 &&
          (sobrescreverExistentes || _valorTotal <= 0)) {
        _valorTotal = res.valorTotal!;
        _valorController.text = formatter.format(_valorTotal).trim();
        preenchidos.add('Valor Total');
      }
      if (res.litros != null &&
          res.litros! > 0 &&
          (sobrescreverExistentes || _litrosController.text.trim().isEmpty)) {
        _litrosController.text = res.litros!.toStringAsFixed(2).replaceAll('.', ',');
        preenchidos.add('Litros');
      }
      if (res.valorLitro != null &&
          res.valorLitro! > 0 &&
          (sobrescreverExistentes || _valorLitroController.text.trim().isEmpty)) {
        _valorLitroController.text = res.valorLitro!.toStringAsFixed(4).replaceAll('.', ',');
        preenchidos.add('Valor/Litro');
      } else if (res.litros != null && _valorTotal > 0 && _valorLitroController.text.trim().isEmpty) {
        _recalcularValorLitroDeTotal();
      }
      if (res.tipoCombustivel != null && res.tipoCombustivel!.isNotEmpty) {
        _tipoCombustivel = res.tipoCombustivel!;
        preenchidos.add('Combustível');
      }
      if (res.dataEmissao != null) {
        _dataDespesa = res.dataEmissao!;
        preenchidos.add('Data');
      }
    });

    if (mounted) {
      final origemLabel = res.origemLeitura == 'QR_CODE' ? 'QR Code fiscal' : 'OCR do cupom';
      final msg = preenchidos.isEmpty
          ? '$origemLabel lido. Campos já preenchidos foram mantidos.'
          : '$origemLabel aplicado: ${preenchidos.join(', ')}. Confira antes de salvar.';
      _exibirAlerta(context, msg, context.colors.success);
    }
  }

  Future<void> _abrirLeitorQrCode() async {
    final resultado = await Navigator.of(context).push<CupomFiscalResultado>(
      MaterialPageRoute(builder: (_) => const CupomQrScannerModal()),
    );
    if (resultado != null && resultado.temDados && mounted) {
      _aplicarResultadoLeituraCupom(resultado, sobrescreverExistentes: true);
    }
  }

  Future<void> _executarOcrNaFoto(File file, {bool manual = false}) async {
    if (_lendoOcr) return;
    setState(() => _lendoOcr = true);
    try {
      final resultado = await CupomOcrService.extrairDeImagem(file);
      if (!mounted) return;
      if (resultado != null && resultado.temDados) {
        _aplicarResultadoLeituraCupom(resultado, sobrescreverExistentes: manual);
      } else if (manual) {
        _exibirAlerta(
          context,
          'Não foi possível identificar valores nítidos na foto. Preencha manualmente ou use o QR Code.',
          context.colors.warning,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _lendoOcr = false);
      }
    }
  }

  Widget _buildBarraLeituraInteligente(AppColorsExtension colors) {
    final bool temFoto = _comprovanteFile != null;
    final String? chaveCurta = (_chaveNfe != null && _chaveNfe!.length == 44)
        ? '${_chaveNfe!.substring(0, 8)}...${_chaveNfe!.substring(36)}'
        : null;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.06),
        borderRadius: AppRadius.mdRadius,
        border: Border.all(color: colors.primary.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(LucideIcons.scanLine, size: 16, color: colors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Preenchimento automático do cupom (offline)',
                  style: GoogleFonts.lexend(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (_origemLeitura != 'MANUAL')
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: colors.success.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _origemLeitura == 'QR_CODE' ? 'QR Code' : 'OCR',
                    style: GoogleFonts.lexend(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: colors.success,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _abrirLeitorQrCode,
                  icon: Icon(LucideIcons.qrCode, size: 16, color: colors.primary),
                  label: Text(
                    'Ler QR / DANFE',
                    style: GoogleFonts.lexend(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: colors.primary.withValues(alpha: 0.4)),
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.smRadius),
                  ),
                ),
              ),
              if (temFoto) ...[
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _lendoOcr ? null : () => _executarOcrNaFoto(_comprovanteFile!, manual: true),
                    icon: _lendoOcr
                        ? SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2, color: colors.primary),
                          )
                        : Icon(LucideIcons.scanText, size: 16, color: colors.primary),
                    label: Text(
                      _lendoOcr ? 'Lendo OCR...' : 'Extrair OCR',
                      style: GoogleFonts.lexend(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: colors.primary.withValues(alpha: 0.4)),
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                      shape: RoundedRectangleBorder(borderRadius: AppRadius.smRadius),
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (chaveCurta != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Icon(LucideIcons.shieldCheck, size: 13, color: colors.success),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    'Chave NF-e validada: $chaveCurta',
                    style: GoogleFonts.lexend(fontSize: 11, color: colors.textSecondary),
                  ),
                ),
                InkWell(
                  onTap: () => setState(() {
                    _chaveNfe = null;
                    _cnpjFornecedor = null;
                    _origemLeitura = 'MANUAL';
                  }),
                  child: Icon(LucideIcons.x, size: 14, color: colors.textMuted),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // Trata a navegação de retorno (gesto do Android e botão voltar do AppBar)
  void _aoPressionarVoltar() {
    if (_categoria != null && widget.initialCategoria == null) {
      setState(() => _categoria = null);
      return;
    }
    NovaDespesaDraftManager.limpar();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final homeVM = context.watch<HomeViewModel>();
    final authVM = context.watch<AuthViewModel>();
    final viagemAtiva = homeVM.todasViagens.where((v) => v.status == 'em_andamento').firstOrNull;
    final targetViagemId = widget.viagemId ?? viagemAtiva?.uuid;

    final ViagemCollection? viagemObj = homeVM.todasViagens.cast<ViagemCollection?>().firstWhere(
          (v) => v?.uuid == targetViagemId,
          orElse: () => null,
        );

    final veiculo = authVM.findVehicleById(viagemObj?.veiculoId);

    double? capacidadeTanque;
    double? capacidadeArla;
    String? combustivelPreferencial;
    if (veiculo != null) {
      if (veiculo['capacidade_tanque'] != null) {
        capacidadeTanque = double.tryParse(veiculo['capacidade_tanque'].toString());
      }
      if (veiculo['capacidade_arla'] != null) {
        capacidadeArla = double.tryParse(veiculo['capacidade_arla'].toString());
      }
      if (veiculo['combustivel_preferencial'] != null) {
        combustivelPreferencial = veiculo['combustivel_preferencial'].toString().toUpperCase();
      }
    }

    final opcoesPermitidas = NovaDespesaSeletorCombustivel.obterOpcoesCombustivel(combustivelPreferencial);
    final String tipoCombustivelEfetivo = opcoesPermitidas.contains(_tipoCombustivel)
        ? _tipoCombustivel
        : opcoesPermitidas.first;

    final bool canPopDireto = _categoria == null || widget.initialCategoria != null;

    return PopScope(
      canPop: canPopDireto,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) return;
        _aoPressionarVoltar();
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          backgroundColor: colors.headerBackground,
          elevation: 0,
          centerTitle: false,
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: Icon(LucideIcons.arrowLeft, color: colors.primary),
            onPressed: () => _aoPressionarVoltar(),
          ),
          title: Text(
            NovaDespesaFieldHelper.obterTitulo(_categoria),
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
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.xxl),
                  physics: const BouncingScrollPhysics(),
                  child: targetViagemId == null
                      ? NovaDespesaSemViagem(onVoltar: () => Navigator.pop(context))
                      : _categoria == null
                          ? _buildSelecaoCategoria(colors)
                          : _buildFormularioDespesa(
                              context: context,
                              viagemId: targetViagemId,
                              viagemObj: viagemObj,
                              colors: colors,
                              capacidadeTanque: capacidadeTanque,
                              capacidadeArla: capacidadeArla,
                              combustivelPreferencial: combustivelPreferencial,
                              tipoCombustivelEfetivo: tipoCombustivelEfetivo,
                              exigirNumeroNota: authVM.exigirNumeroNotaAbastecimento,
                              exigirComprovante: authVM.exigirComprovanteFoto,
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Constrói a tela de seleção inicial quando a categoria ainda não foi escolhida
  Widget _buildSelecaoCategoria(AppColorsExtension colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Qual foi o gasto?',
          style: GoogleFonts.lexend(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Selecione a categoria da despesa abaixo ou escaneie o cupom fiscal',
          style: GoogleFonts.lexend(fontSize: 14, color: colors.textMuted),
        ),
        const SizedBox(height: AppSpacing.lg),
        _buildBarraLeituraInteligente(colors),
        const SizedBox(height: AppSpacing.xl),
        CategoriaSelectorGrid(
          selectedCategoria: _categoria,
          onSelected: (cat) => setState(() => _categoria = cat),
        ),
      ],
    );
  }

  // Constrói o formulário detalhado para inserção dos valores e comprovante
  Widget _buildFormularioDespesa({
    required BuildContext context,
    required String viagemId,
    required ViagemCollection? viagemObj,
    required AppColorsExtension colors,
    required double? capacidadeTanque,
    required double? capacidadeArla,
    required String? combustivelPreferencial,
    required String tipoCombustivelEfetivo,
    required bool exigirNumeroNota,
    required bool exigirComprovante,
  }) {
    final despesaVM = context.watch<DespesaViewModel>();
    final isAbastecimento = _categoria == CategoriaDespesa.abastecimento;
    final isAlimentacao = _categoria == CategoriaDespesa.alimentacao;

    final erroValor = NovaDespesaFormValidator.validarValorEmTempoReal(
      valorTotal: _valorTotal,
      textoValor: _valorController.text,
    );
    final erroLitros = NovaDespesaFormValidator.validarLitrosEmTempoReal(
      categoria: _categoria,
      textoLitros: _litrosController.text,
      tipoCombustivel: tipoCombustivelEfetivo,
      capacidadeTanque: capacidadeTanque,
      capacidadeArla: capacidadeArla,
    );
    final erroKm = NovaDespesaFormValidator.validarOdometroEmTempoReal(
      categoria: _categoria,
      textoKm: _kmAtualController.text,
      viagem: viagemObj,
    );
    final formValido = NovaDespesaFormValidator.isFormularioValido(
      categoria: _categoria,
      valorTotal: _valorTotal,
      textoLitros: _litrosController.text,
      textoKm: _kmAtualController.text,
      tipoCombustivel: tipoCombustivelEfetivo,
      viagem: viagemObj,
      capacidadeTanque: capacidadeTanque,
      capacidadeArla: capacidadeArla,
      combustivelPreferencial: combustivelPreferencial,
      textoNumeroNota: _numeroNotaController.text,
      exigirNumeroNota: exigirNumeroNota,
      exigirComprovante: exigirComprovante,
      temComprovante: _comprovanteFile != null,
    );
    final motivoBloqueio = NovaDespesaFormValidator.obterMensagemBloqueio(
      categoria: _categoria,
      valorTotal: _valorTotal,
      textoLitros: _litrosController.text,
      textoKm: _kmAtualController.text,
      tipoCombustivel: tipoCombustivelEfetivo,
      viagem: viagemObj,
      capacidadeTanque: capacidadeTanque,
      capacidadeArla: capacidadeArla,
      combustivelPreferencial: combustivelPreferencial,
      textoNumeroNota: _numeroNotaController.text,
      exigirNumeroNota: exigirNumeroNota,
      exigirComprovante: exigirComprovante,
      temComprovante: _comprovanteFile != null,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NovaDespesaCategoriaBanner(
          categoria: _categoria!,
          podeTrocar: widget.initialCategoria == null,
          onTrocar: () => setState(() => _categoria = null),
        ),
        const SizedBox(height: AppSpacing.md),
        _buildBarraLeituraInteligente(colors),
        const SizedBox(height: AppSpacing.xl),

        CurrencyInputField(
          label: r'Valor total (R$) *',
          controller: _valorController,
          helperText: NovaDespesaFieldHelper.obterHelperValor(_categoria),
          errorText: erroValor,
          onValueChanged: (val) => setState(() {
            _valorTotal = val;
            if (isAbastecimento) _recalcularValorLitroDeTotal();
          }),
        ),
        const SizedBox(height: AppSpacing.xl),

        if (isAbastecimento) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: LitersInputField(
                  label: 'Litros',
                  icon: LucideIcons.fuel,
                  controller: _litrosController,
                  hintText: '0,00',
                  helperText: tipoCombustivelEfetivo == 'ARLA_32'
                      ? ((capacidadeArla != null && capacidadeArla > 0)
                          ? 'Máx. ${capacidadeArla == capacidadeArla.toInt() ? capacidadeArla.toInt() : capacidadeArla.toStringAsFixed(1).replaceAll('.', ',')} L (Arla 32)'
                          : 'Máx. 150 L (Arla 32)')
                      : ((capacidadeTanque != null && capacidadeTanque > 0)
                          ? 'Máx. ${capacidadeTanque == capacidadeTanque.toInt() ? capacidadeTanque.toInt() : capacidadeTanque.toStringAsFixed(1).replaceAll('.', ',')} L (tanque)'
                          : null),
                  errorText: erroLitros,
                  onChanged: (_) => setState(() {
                    _recalcularValorLitroDeTotal();
                  }),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: OdometerInputField(
                  label: 'KM atual',
                  icon: LucideIcons.gauge,
                  controller: _kmAtualController,
                  hintText: '000.000',
                  errorText: erroKm,
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          LabeledInputField(
            label: r'Valor por litro (R$/L — até 4 casas decimais)',
            icon: LucideIcons.circleDollarSign,
            controller: _valorLitroController,
            hintText: 'Ex: 6,3899',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (val) => setState(() {
              _recalcularTotalDeValorLitro(val);
            }),
          ),
          const SizedBox(height: AppSpacing.md),
          SwitchListTile.adaptive(
            value: _tanqueCheio,
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Tanque cheio (completou o tanque)',
              style: GoogleFonts.lexend(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: colors.textPrimary,
              ),
            ),
            subtitle: Text(
              'Ajuda a apurar a média exata de consumo por trecho',
              style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
            ),
            activeThumbColor: colors.primary,
            onChanged: (v) => setState(() => _tanqueCheio = v),
          ),
          const SizedBox(height: AppSpacing.md),
          NovaDespesaSeletorCombustivel(
            tipoCombustivel: tipoCombustivelEfetivo,
            combustivelPreferencial: combustivelPreferencial,
            onChanged: (val) => setState(() => _tipoCombustivel = val),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],

        if (isAlimentacao) ...[
          DropdownButtonFormField<String?>(
            initialValue: _tipoRefeicao,
            isExpanded: true,
            dropdownColor: colors.cardBackground,
            decoration: InputDecoration(
              labelText: 'Tipo de refeição (opcional)',
              labelStyle: GoogleFonts.lexend(fontSize: 12, color: colors.textMuted),
              filled: true,
              fillColor: colors.inputBackground,
              border: OutlineInputBorder(
                borderRadius: AppRadius.mdRadius,
                borderSide: BorderSide(color: colors.border),
              ),
            ),
            style: GoogleFonts.lexend(fontSize: 14, color: colors.textPrimary),
            items: [
              const DropdownMenuItem<String?>(value: null, child: Text('Não informado')),
              ..._tiposRefeicao.map((t) => DropdownMenuItem<String?>(value: t, child: Text(t))),
            ],
            onChanged: (v) => setState(() => _tipoRefeicao = v),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],

        // Data e hora da despesa (permite lançamento retroativo de notas)
        InkWell(
          onTap: _selecionarDataHoraDespesa,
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
                        'Data e hora do comprovante',
                        style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                      ),
                      Text(
                        DateFormat('dd/MM/yyyy • HH:mm').format(_dataDespesa),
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
        const SizedBox(height: AppSpacing.xl),

        LabeledInputField(
          label: isAbastecimento && exigirNumeroNota
              ? 'Nº da Nota / Cupom fiscal *'
              : 'Nº da Nota / Cupom fiscal (opcional)',
          icon: LucideIcons.hash,
          controller: _numeroNotaController,
          hintText: 'Ex: 382633, NF-12345...',
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpacing.xl),

        LabeledInputField(
          label: NovaDespesaFieldHelper.obterLabelLocal(_categoria),
          icon: LucideIcons.mapPin,
          controller: _localController,
          hintText: NovaDespesaFieldHelper.obterHintLocal(_categoria),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpacing.xl),

        LabeledInputField(
          label: 'Observações (opcional)',
          icon: LucideIcons.fileText,
          controller: _descricaoController,
          hintText: NovaDespesaFieldHelper.obterHintDescricao(_categoria),
        ),
        const SizedBox(height: AppSpacing.md),
        SwitchListTile.adaptive(
          value: _pagoPeloMotorista,
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Paguei com meu dinheiro (solicitar reembolso)',
            style: GoogleFonts.lexend(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: colors.textPrimary,
            ),
          ),
          subtitle: Text(
            'Marque apenas quando você pagou do próprio bolso e a empresa precisa devolver',
            style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
          ),
          activeThumbColor: colors.primary,
          onChanged: (v) => setState(() => _pagoPeloMotorista = v),
        ),
        const SizedBox(height: AppSpacing.md),

        _buildCabecalhoComprovante(
          colors,
          exigirComprovante: isAbastecimento && exigirComprovante,
        ),
        const SizedBox(height: AppSpacing.sm),
        ComprovantePickerWidget(
          selectedImage: _comprovanteFile,
          onBeforePickImage: () => _salvarRascunhoAntesDaCamera(viagemId),
          onImageChanged: (file, isCamera) {
            setState(() {
              _comprovanteFile = file;
              _fotoTiradaNoApp = file != null && isCamera;
            });
            if (file != null) {
              _executarOcrNaFoto(file, manual: false);
            }
          },
        ),
        const SizedBox(height: AppSpacing.huge),

        if (!formValido && motivoBloqueio != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            decoration: BoxDecoration(
              color: colors.error.withValues(alpha: 0.08),
              borderRadius: AppRadius.mdRadius,
              border: Border.all(color: colors.error.withValues(alpha: 0.25)),
            ),
            child: Row(
              children: [
                Icon(LucideIcons.alertTriangle, size: 16, color: colors.error),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    motivoBloqueio,
                    style: GoogleFonts.lexend(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: colors.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],

        ElevatedButton(
          onPressed: (!formValido || despesaVM.isLoading)
              ? null
              : () => _salvar(
                    context: context,
                    viagemId: viagemId,
                    viagemObj: viagemObj,
                    colors: colors,
                    capacidadeTanque: capacidadeTanque,
                    capacidadeArla: capacidadeArla,
                    combustivelPreferencial: combustivelPreferencial,
                    tipoCombustivelEfetivo: tipoCombustivelEfetivo,
                    exigirNumeroNota: exigirNumeroNota,
                    exigirComprovante: exigirComprovante,
                  ),
          style: ElevatedButton.styleFrom(
            backgroundColor: formValido ? colors.primary : colors.surfaceOverlay,
            disabledBackgroundColor: colors.surfaceOverlay,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            shape: RoundedRectangleBorder(borderRadius: AppRadius.lgRadius),
            elevation: 0,
          ),
          child: despesaVM.isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      formValido ? LucideIcons.checkCircle2 : LucideIcons.lock,
                      color: formValido ? Colors.white : colors.textHint,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Salvar despesa',
                      style: GoogleFonts.lexend(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                        color: formValido ? Colors.white : colors.textHint,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  // Cabeçalho da seção de captura do comprovante fiscal
  Widget _buildCabecalhoComprovante(AppColorsExtension colors, {bool exigirComprovante = false}) {
    return Row(
      children: [
        Icon(LucideIcons.camera, color: colors.primary, size: 18),
        const SizedBox(width: AppSpacing.sm),
        Text(
          '${NovaDespesaFieldHelper.obterLabelComprovante(_categoria)}${exigirComprovante ? ' *' : ''}',
          style: GoogleFonts.lexend(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }

  // Salva rascunho temporário antes de delegar o controle para o aplicativo de câmera
  Future<void> _salvarRascunhoAntesDaCamera(String viagemId) {
    return NovaDespesaDraftManager.salvar(
      viagemId: viagemId,
      categoria: _categoria?.name,
      valorTotal: _valorTotal,
      local: _localController.text,
      descricao: _descricaoController.text,
      litros: _litrosController.text,
      km: _kmAtualController.text,
      combustivel: _tipoCombustivel,
      numeroNota: _numeroNotaController.text,
      valorLitro: _valorLitroController.text,
      tanqueCheio: _tanqueCheio,
      pagoPeloMotorista: _pagoPeloMotorista,
      tipoRefeicao: _tipoRefeicao,
      dataDespesa: _dataDespesa,
      chaveNfe: _chaveNfe,
      cnpjFornecedor: _cnpjFornecedor,
      origemLeitura: _origemLeitura,
    );
  }

  // Valida e envia a despesa para persistência local e sincronização
  Future<void> _salvar({
    required BuildContext context,
    required String viagemId,
    required ViagemCollection? viagemObj,
    required AppColorsExtension colors,
    required double? capacidadeTanque,
    required double? capacidadeArla,
    required String? combustivelPreferencial,
    required String tipoCombustivelEfetivo,
    required bool exigirNumeroNota,
    required bool exigirComprovante,
  }) async {
    final despesaVM = context.read<DespesaViewModel>();
    final double? litros = NovaDespesaFormValidator.parseNumero(_litrosController.text);
    final double? kmAtual = NovaDespesaFormValidator.parseNumero(_kmAtualController.text);
    final double? valorLitroInformado = NovaDespesaFormValidator.parseNumero(_valorLitroController.text);
    final double? valorLitroFinal = (valorLitroInformado != null && valorLitroInformado > 0)
        ? double.parse(valorLitroInformado.toStringAsFixed(4))
        : ((litros != null && litros > 0) ? double.parse((_valorTotal / litros).toStringAsFixed(4)) : null);
    final localTrim = _localController.text.trim();
    final numeroNotaTrim = _numeroNotaController.text.trim();

    // Validação estrita de domínio antes do salvamento
    final erroValidacao = DespesaViewModel.validarLancamento(
      valorTotal: _valorTotal,
      tipo: _categoria!.codigo,
      viagem: viagemObj,
      litros: litros,
      kmAtual: kmAtual,
      capacidadeTanque: capacidadeTanque,
      capacidadeArla: capacidadeArla,
      tipoCombustivel: _categoria == CategoriaDespesa.abastecimento ? tipoCombustivelEfetivo : null,
      combustivelPreferencial: combustivelPreferencial,
      descricao: _descricaoController.text.trim(),
      numeroNota: numeroNotaTrim,
      exigirNumeroNota: exigirNumeroNota,
      exigirComprovante: exigirComprovante,
      temComprovante: _comprovanteFile != null,
    );

    if (erroValidacao != null) {
      _exibirAlerta(context, erroValidacao, colors.warning);
      return;
    }

    final sucesso = await despesaVM.salvarDespesa(
      viagemId: viagemId,
      tipo: _categoria!.codigo,
      valorTotal: _valorTotal,
      data: _dataDespesa,
      local: localTrim,
      numeroNota: numeroNotaTrim,
      chaveNfe: _chaveNfe,
      cnpjFornecedor: _cnpjFornecedor,
      origemLeitura: _origemLeitura,
      descricao: _descricaoController.text.trim(),
      comprovanteFile: _comprovanteFile,
      fotoTiradaNoApp: _comprovanteFile != null && _fotoTiradaNoApp,
      litros: litros,
      valorLitro: _categoria == CategoriaDespesa.abastecimento ? valorLitroFinal : null,
      tipoCombustivel: _categoria == CategoriaDespesa.abastecimento ? tipoCombustivelEfetivo : null,
      kmAtual: kmAtual,
      tanqueCheio: _categoria == CategoriaDespesa.abastecimento ? _tanqueCheio : null,
      tipoRefeicao: _categoria == CategoriaDespesa.alimentacao ? _tipoRefeicao : null,
      oficinaNome: _categoria == CategoriaDespesa.manutencao && localTrim.isNotEmpty ? localTrim : null,
      pracaNome: _categoria == CategoriaDespesa.pedagio && localTrim.isNotEmpty ? localTrim : null,
      pagoPeloMotorista: _pagoPeloMotorista,
      capacidadeTanque: capacidadeTanque,
      capacidadeArla: capacidadeArla,
      combustivelPreferencial: combustivelPreferencial,
      exigirNumeroNota: exigirNumeroNota,
      exigirComprovante: exigirComprovante,
    );

    if (!context.mounted) return;

    if (!sucesso) {
      _exibirAlerta(context, despesaVM.errorMessage ?? 'Falha ao salvar a despesa.', colors.error);
      return;
    }

    _exibirAlerta(context, 'Despesa registrada com sucesso!', colors.success);
    await NovaDespesaDraftManager.limpar();
    if (!context.mounted) return;
    Navigator.pop(context);
  }

  // Exibe alertas e notificações ao usuário via SnackBar
  void _exibirAlerta(BuildContext context, String mensagem, Color cor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: cor,
      ),
    );
  }
}
