import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/database/local_database.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/odometer_validator.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/labeled_input_field.dart';
import '../../core/widgets/network_status_bar.dart';
import '../../core/widgets/odometer_input_field.dart';
import '../../models/viagem_collection.dart';
import '../../services/background_location_service.dart';
import '../../services/sync_service.dart';
import '../auth/auth_viewmodel.dart';
import '../despesas/despesa_viewmodel.dart';
import '../despesas/despesas_viagem_page.dart';
import '../home/home_viewmodel.dart';
import 'widgets/encerrar_viagem_consumo_card.dart';
import 'widgets/viagem_acerto_card.dart';
import 'widgets/viagem_meta_performance_card.dart';
import 'widgets/viagem_rota_card.dart';

// Página responsável pelo registro do odômetro final, cálculo de fechamento da rota, auditoria de abastecimentos e encerramento da jornada com persistência offline
class EncerrarViagemPage extends StatefulWidget {
  final ViagemCollection viagem;

  const EncerrarViagemPage({
    super.key,
    required this.viagem,
  });

  @override
  State<EncerrarViagemPage> createState() => _EncerrarViagemPageState();
}

class _EncerrarViagemPageState extends State<EncerrarViagemPage> {
  final TextEditingController _kmFinalController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  DateTime _dataFim = DateTime.now();
  double? _kmFinal;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _descricaoController.text = widget.viagem.descricao ?? '';
    if (widget.viagem.dataFim != null) {
      _dataFim = widget.viagem.dataFim!.toLocal();
    }
    if (widget.viagem.kmFinal != null &&
        widget.viagem.kmFinal! > widget.viagem.kmInicial &&
        widget.viagem.kmFinal! <= OdometerValidator.maxOdometroKm) {
      _kmFinal = widget.viagem.kmFinal;
      _kmFinalController.text = OdometerValidator.formatKm(_kmFinal!.toInt());
    }

    _kmFinalController.addListener(() {
      final val = OdometerValidator.parseNumero(_kmFinalController.text);
      if (val != _kmFinal) {
        setState(() {
          _kmFinal = val;
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<DespesaViewModel>().carregarDespesas(widget.viagem.uuid);
      }
    });
  }

  @override
  void dispose() {
    _kmFinalController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  Future<void> _selecionarDataHoraFim() async {
    final now = DateTime.now();
    final minDate = widget.viagem.dataInicio.toLocal();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dataFim.isBefore(minDate) ? minDate : _dataFim,
      firstDate: DateTime(minDate.year, minDate.month, minDate.day),
      lastDate: now.add(const Duration(days: 1)),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dataFim),
    );
    if (!mounted) return;

    final novaData = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime?.hour ?? _dataFim.hour,
      pickedTime?.minute ?? _dataFim.minute,
    );
    setState(() {
      _dataFim = novaData.isBefore(minDate) ? minDate : novaData;
    });
  }

  String _formatCurrency(double val) {
    try {
      return NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$').format(val);
    } catch (_) {
      return 'R\$ ${val.toStringAsFixed(2)}';
    }
  }

  Future<void> _confirmarEncerramento(
    BuildContext context,
    AppColorsExtension colors,
    MetricasConsumoViagem metricas,
  ) async {
    final validacaoKm = OdometerValidator.validarKmFinal(
      textoKm: _kmFinalController.text,
      kmInicial: widget.viagem.kmInicial,
      ultimoKmAbastecimento: metricas.ultimoKmInformado,
    );
    if (_isSaving || _kmFinal == null || validacaoKm.mensagemErro != null) return;

    // Alerta de discrepância acentuada (diferença > 10.000 KM em relação ao último odômetro)
    final double kmReferencia = metricas.ultimoKmInformado ?? widget.viagem.kmInicial;
    if (OdometerValidator.isSaltoDiscrepante(
      kmInformado: _kmFinal!,
      kmReferencia: kmReferencia,
    )) {
      final String labelReferencia = metricas.ultimoKmInformado != null
          ? 'último abastecimento'
          : 'KM inicial';
      final bool? confirmarSalto = await AppDialog.show(
        context: context,
        title: 'Quilometragem discrepante',
        message:
            'O KM final informado (${OdometerValidator.formatKm(_kmFinal!)} KM) é mais de 10.000 KM superior ao $labelReferencia (${OdometerValidator.formatKm(kmReferencia)} KM).\n\nConfirma que este valor está correto?',
        confirmText: 'Sim, está correto',
        cancelText: 'Revisar',
        icon: LucideIcons.alertTriangle,
      );
      if (confirmarSalto != true || !context.mounted) return;
    }

    final bool? confirm = await AppDialog.show(
      context: context,
      title: 'Encerrar viagem',
      message: 'Confirma o encerramento desta rota com KM final de ${OdometerValidator.formatKm(_kmFinal!)} KM?',
      confirmText: 'Encerrar viagem',
      cancelText: 'Cancelar',
      icon: LucideIcons.checkCircle2,
    );

    if (confirm != true || !context.mounted) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final isar = LocalDatabase.isar;
      final dataEncerramento = _dataFim.isBefore(widget.viagem.dataInicio)
          ? DateTime.now()
          : _dataFim;
      final descFinal = _descricaoController.text.trim();
      await isar.writeTxn(() async {
        widget.viagem.kmFinal = _kmFinal;
        widget.viagem.dataFim = dataEncerramento;
        if (descFinal.isNotEmpty) {
          widget.viagem.descricao = descFinal;
        }
        widget.viagem.status = ViagemStatus.concluida;
        widget.viagem.statusSincronizacao = widget.viagem.statusSincronizacao == 'criado' ? 'criado' : 'editado';
        await isar.viagemCollections.put(widget.viagem);
      });

      // Encerra imediatamente o rastreamento GPS em segundo plano ao finalizar a viagem
      await BackgroundLocationService().stopTracking();

      if (context.mounted) {
        context.read<HomeViewModel>().init();
      }

      SyncService().syncAll();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(LucideIcons.checkCircle2, color: Colors.white),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Viagem encerrada com sucesso!'),
                ),
              ],
            ),
            backgroundColor: colors.success,
          ),
        );
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    } catch (e) {
      debugPrint('[EncerrarViagem] Erro ao encerrar viagem: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Erro ao registrar encerramento da viagem.'),
            backgroundColor: colors.error,
          ),
        );
      }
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
    final kmInicial = widget.viagem.kmInicial;
    final authVM = context.watch<AuthViewModel>();
    final veiculo = authVM.findVehicleById(widget.viagem.veiculoId);
    final despesaVM = context.watch<DespesaViewModel>();

    final metricasBase = despesaVM.calcularMetricasConsumo(widget.viagem);
    final validacaoKm = OdometerValidator.validarKmFinal(
      textoKm: _kmFinalController.text,
      kmInicial: kmInicial,
      ultimoKmAbastecimento: metricasBase.ultimoKmInformado,
    );
    final bool isKmInvalido = validacaoKm.mensagemErro != null;

    // Só repassa o KM temporário para cálculo de média quando estiver dentro dos limites válidos
    final metricas = (!isKmInvalido && _kmFinal != null)
        ? despesaVM.calcularMetricasConsumo(
            widget.viagem,
            kmFinalTemporario: _kmFinal,
          )
        : metricasBase;

    final double? kmPercorridoExibido;
    final bool isParcial;

    if (_kmFinal != null) {
      if (!isKmInvalido) {
        kmPercorridoExibido = _kmFinal! - kmInicial;
        isParcial = false;
      } else {
        kmPercorridoExibido = null;
        isParcial = false;
      }
    } else if (widget.viagem.kmFinal != null &&
        widget.viagem.kmFinal! > kmInicial &&
        widget.viagem.kmFinal! <= OdometerValidator.maxOdometroKm) {
      kmPercorridoExibido = widget.viagem.kmFinal! - kmInicial;
      isParcial = false;
    } else if (metricas.kmPercorridoTotal > 0) {
      kmPercorridoExibido = metricas.kmPercorridoTotal;
      isParcial = true;
    } else {
      kmPercorridoExibido = null;
      isParcial = false;
    }

    final String kmPercorridoSubtitulo;
    final Color kmPercorridoSubtituloColor;

    if (validacaoKm.subtituloCurto != null) {
      kmPercorridoSubtitulo = validacaoKm.subtituloCurto!;
      kmPercorridoSubtituloColor = colors.error;
    } else if (isParcial && kmPercorridoExibido != null) {
      kmPercorridoSubtitulo = metricas.ultimoKmInformado != null
          ? 'Último reg.: ${OdometerValidator.formatKm(metricas.ultimoKmInformado!)} KM'
          : 'Parcial dos abastecimentos';
      kmPercorridoSubtituloColor = colors.textMuted;
    } else if (_kmFinal != null && kmPercorridoExibido != null) {
      kmPercorridoSubtitulo =
          'Inicial: ${OdometerValidator.formatKm(kmInicial)} • Final: ${OdometerValidator.formatKm(_kmFinal!)}';
      kmPercorridoSubtituloColor = colors.textMuted;
    } else {
      kmPercorridoSubtitulo = 'Inicial: ${OdometerValidator.formatKm(kmInicial)} KM';
      kmPercorridoSubtituloColor = colors.textMuted;
    }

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
          'Encerrar viagem',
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
                    padding: const EdgeInsets.all(AppSpacing.xxl),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: math.max(0.0, constraints.maxHeight - (AppSpacing.xxl * 2)),
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                    ViagemRotaCard(
                      viagem: widget.viagem,
                      veiculo: veiculo,
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    // Campo de Odômetro (KM Final)
                    OdometerInputField(
                      label: 'KM final (odômetro na chegada)*',
                      icon: LucideIcons.gauge,
                      controller: _kmFinalController,
                      hintText: '000.000',
                      errorText: validacaoKm.mensagemErro,
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Data/Hora de Chegada (permite ajuste retroativo)
                    InkWell(
                      onTap: _selecionarDataHoraFim,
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
                                    'Data e hora de chegada',
                                    style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                                  ),
                                  Text(
                                    DateFormat('dd/MM/yyyy • HH:mm').format(_dataFim),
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

                    LabeledInputField(
                      label: 'Observações de encerramento (opcional)',
                      icon: LucideIcons.fileText,
                      controller: _descricaoController,
                      hintText: 'Ex: Chegada sem intercorrências, descarga concluída...',
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Métricas: Total Percorrido e Despesas
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: AppCard(
                              backgroundColor: colors.cardBackground,
                              borderColor: isKmInvalido
                                  ? colors.error.withValues(alpha: 0.5)
                                  : colors.borderSubtle,
                              padding: const EdgeInsets.all(AppSpacing.md),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                'Percorrido',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.lexend(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w600,
                                                  color: colors.textHint,
                                                ),
                                              ),
                                            ),
                                            if (isParcial && kmPercorridoExibido != null) ...[
                                              const SizedBox(width: 4),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                                decoration: BoxDecoration(
                                                  color: colors.primary.withValues(alpha: 0.12),
                                                  borderRadius: AppRadius.xsRadius,
                                                ),
                                                child: Text(
                                                  'Parcial',
                                                  style: GoogleFonts.lexend(
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.w700,
                                                    color: colors.primary,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                      Icon(LucideIcons.gauge, size: 14, color: colors.primary),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      kmPercorridoExibido != null
                                          ? '${OdometerValidator.formatKm(kmPercorridoExibido)} KM'
                                          : '-- KM',
                                      maxLines: 1,
                                      style: GoogleFonts.lexend(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: colors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    kmPercorridoSubtitulo,
                                    style: GoogleFonts.lexend(
                                      fontSize: 11,
                                      color: kmPercorridoSubtituloColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: AppCard(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DespesasViagemPage(
                                      viagem: widget.viagem,
                                      viagemId: widget.viagem.uuid,
                                    ),
                                  ),
                                );
                              },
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
                                        'Despesas',
                                        style: GoogleFonts.lexend(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: colors.textHint,
                                        ),
                                      ),
                                      Icon(LucideIcons.chevronRight, size: 14, color: colors.textSecondary),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      _formatCurrency(despesaVM.totalGasto),
                                      maxLines: 1,
                                      style: GoogleFonts.lexend(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: colors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${despesaVM.despesas.length} ${despesaVM.despesas.length == 1 ? 'lançamento' : 'lançamentos'}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lexend(
                                      fontSize: 11,
                                      color: colors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Card de Consumo Médio da Rota
                    EncerrarViagemConsumoCard(metricas: metricas),
                    if (widget.viagem.metaKmL != null && widget.viagem.metaKmL! > 0) ...[
                      const SizedBox(height: AppSpacing.md),
                      ViagemMetaPerformanceCard(
                        viagem: widget.viagem,
                        metricas: metricas,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    ViagemAcertoCard(
                      viagem: widget.viagem,
                      despesas: despesaVM.despesas,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: colors.surfaceOverlay,
                        borderRadius: AppRadius.mdRadius,
                        border: Border.all(color: colors.borderSubtle),
                      ),
                      child: Row(
                        children: [
                          Icon(LucideIcons.shieldCheck, size: 18, color: colors.textHint),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              'Ao encerrar, os dados da viagem e comprovantes serão sincronizados com a transportadora.',
                              style: GoogleFonts.lexend(
                                fontSize: 12,
                                color: colors.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.huge),
                    const Spacer(),

                    // Botão de Confirmação
                    Builder(
                      builder: (context) {
                        final bool botaoHabilitado = !_isSaving && _kmFinal != null && !isKmInvalido;
                        return ElevatedButton(
                          onPressed: botaoHabilitado ? () => _confirmarEncerramento(context, colors, metricas) : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: botaoHabilitado ? colors.success : colors.surfaceOverlay,
                            disabledBackgroundColor: colors.surfaceOverlay,
                            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                            shape: RoundedRectangleBorder(borderRadius: AppRadius.lgRadius),
                          ),
                          child: _isSaving
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      botaoHabilitado ? LucideIcons.checkCircle2 : LucideIcons.lock,
                                      color: botaoHabilitado ? Colors.white : colors.textHint,
                                      size: 20,
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Flexible(
                                      child: Text(
                                        'Encerrar viagem',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.lexend(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 0.8,
                                          color: botaoHabilitado ? Colors.white : colors.textHint,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        );
                      },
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
