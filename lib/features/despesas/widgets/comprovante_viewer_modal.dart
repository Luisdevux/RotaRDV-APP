import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:isar/isar.dart';
import 'package:provider/provider.dart';
import '../../../core/database/local_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_dialog.dart';
import '../../../core/widgets/full_screen_image_viewer.dart';
import '../../../models/despesa_collection.dart';
import '../../../services/sync_service.dart';
import '../despesa_viewmodel.dart';

// Bottom Sheet modal que exibe a auditoria completa de um lançamento financeiro, foto do comprovante com zoom, dados fiscais e opção de exclusão offline-first
class ComprovanteViewerModal extends StatefulWidget {
  final DespesaCollection despesa;
  final bool podeExcluir;

  const ComprovanteViewerModal({
    super.key,
    required this.despesa,
    this.podeExcluir = false,
  });

  static void show(
    BuildContext context, {
    required DespesaCollection despesa,
    bool podeExcluir = false,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ComprovanteViewerModal(
        despesa: despesa,
        podeExcluir: podeExcluir,
      ),
    );
  }

  @override
  State<ComprovanteViewerModal> createState() => _ComprovanteViewerModalState();
}

class _ComprovanteViewerModalState extends State<ComprovanteViewerModal> {
  static final _currencyFormat = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');
  static final _currency4Format = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$', decimalDigits: 4);
  static final _kmFormat = NumberFormat('#,###', 'pt_BR');
  static final _litrosFormat = NumberFormat('#,##0.00', 'pt_BR');
  static final _dateFormat = DateFormat("dd/MM/yyyy 'às' HH:mm", 'pt_BR');
  String? _fotoLocalPath;
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _fotoLocalPath = widget.despesa.fotoAnexoLocalPath;
    _verificarOuRecuperarFoto();
  }

  Future<void> _verificarOuRecuperarFoto() async {
    final pathValido = _fotoLocalPath != null &&
        _fotoLocalPath!.isNotEmpty &&
        await File(_fotoLocalPath!).exists();

    if (!pathValido) {
      final recuperado = await resolverOuRecuperarFotoLocal(
        widget.despesa.uuid,
        _fotoLocalPath,
      );
      if (recuperado != null && mounted) {
        setState(() {
          _fotoLocalPath = recuperado;
        });
        try {
          final isar = LocalDatabase.isar;
          final d = await isar.despesaCollections.filter().uuidEqualTo(widget.despesa.uuid).findFirst();
          if (d != null) {
            d.fotoAnexoLocalPath = recuperado;
            await isar.writeTxn(() async {
              await isar.despesaCollections.put(d);
            });
          }
        } catch (e) {
          debugPrint('[ComprovanteViewerModal] Erro ao persistir path recuperado: $e');
        }
      }
    }
  }

  String _formatCurrency(double val) {
    try {
      return _currencyFormat.format(val);
    } catch (_) {
      return 'R\$ ${val.toStringAsFixed(2)}';
    }
  }

  String _formatValorLitro(double val) {
    try {
      return _currency4Format.format(val);
    } catch (_) {
      return 'R\$ ${val.toStringAsFixed(4)}';
    }
  }

  Future<void> _confirmarExclusao(AppColorsExtension colors) async {
    if (_isDeleting) return;
    final confirmar = await AppDialog.show(
      context: context,
      title: 'Excluir despesa',
      message: widget.despesa.statusSincronizacao == 'erro_validacao'
          ? 'Esta despesa foi rejeitada pela validação do servidor e não será sincronizada. Deseja removê-la do aparelho para lançá-la novamente?'
          : 'Tem certeza que deseja excluir esta despesa da viagem?',
      confirmText: 'Excluir',
      cancelText: 'Cancelar',
      icon: LucideIcons.trash2,
    );
    if (confirmar != true || !mounted) return;

    setState(() => _isDeleting = true);
    final ok = await context.read<DespesaViewModel>().excluirDespesa(widget.despesa);
    if (!mounted) return;
    setState(() => _isDeleting = false);

    if (ok) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Despesa removida com sucesso.'),
          backgroundColor: colors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Não foi possível excluir a despesa.'),
          backgroundColor: colors.error,
        ),
      );
    }
  }

  String _formatKm(num val) {
    try {
      return _kmFormat.format(val);
    } catch (_) {
      return val.toStringAsFixed(0);
    }
  }

  String _formatLitros(double val) {
    try {
      return _litrosFormat.format(val);
    } catch (_) {
      return val.toStringAsFixed(2);
    }
  }

  String _formatDate(DateTime dt) {
    final localDt = dt.toLocal();
    try {
      return _dateFormat.format(localDt);
    } catch (_) {
      final dia = localDt.day.toString().padLeft(2, '0');
      final mes = localDt.month.toString().padLeft(2, '0');
      final ano = localDt.year;
      final hora = localDt.hour.toString().padLeft(2, '0');
      final minuto = localDt.minute.toString().padLeft(2, '0');
      return '$dia/$mes/$ano às $hora:$minuto';
    }
  }


  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final cat = CategoriaDespesa.fromCodigo(widget.despesa.tipo);

    final hasLocalFoto = _fotoLocalPath != null &&
        _fotoLocalPath!.isNotEmpty;
    final hasRemoteFoto = widget.despesa.fotoAnexoUrl != null &&
        widget.despesa.fotoAnexoUrl!.isNotEmpty;
    final temFotoPendente = hasLocalFoto && !hasRemoteFoto;
    final isErroValidacao = widget.despesa.statusSincronizacao == 'erro_validacao';
    final isSincronizado = widget.despesa.statusSincronizacao == 'sincronizado' && !temFotoPendente;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollController) => Container(
        decoration: BoxDecoration(
          color: colors.cardBackground,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
          border: Border(top: BorderSide(color: colors.border, width: 1)),
        ),
        child: Column(
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: colors.border,
                  borderRadius: AppRadius.xsRadius,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(LucideIcons.receipt, color: colors.primary, size: 22),
                        const SizedBox(width: AppSpacing.md),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cat.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.lexend(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: colors.textPrimary,
                                ),
                              ),
                              Text(
                                _formatDate(widget.despesa.data),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.lexend(
                                  fontSize: 12,
                                  color: colors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(LucideIcons.x, color: colors.textMuted),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(AppSpacing.xl),
                children: [
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'Valor total',
                          style: GoogleFonts.lexend(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: colors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatCurrency(widget.despesa.valorTotal),
                          style: GoogleFonts.lexend(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (isErroValidacao) ...[
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      margin: const EdgeInsets.only(bottom: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: colors.error.withValues(alpha: 0.10),
                        borderRadius: AppRadius.mdRadius,
                        border: Border.all(color: colors.error.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(LucideIcons.alertTriangle, size: 18, color: colors.error),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Despesa rejeitada na sincronização',
                                  style: GoogleFonts.lexend(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: colors.error,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  widget.despesa.motivoErroValidacao ?? 'Dados inconsistentes com as regras da transportadora.',
                                  style: GoogleFonts.lexend(
                                    fontSize: 12,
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
                  if (widget.despesa.statusAuditoria == 'reprovada') ...[
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      margin: const EdgeInsets.only(bottom: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: colors.error.withValues(alpha: 0.10),
                        borderRadius: AppRadius.mdRadius,
                        border: Border.all(color: colors.error.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(LucideIcons.shieldAlert, size: 18, color: colors.error),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Reprovada na conferência',
                                  style: GoogleFonts.lexend(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: colors.error,
                                  ),
                                ),
                                if (widget.despesa.motivoReprovacao != null && widget.despesa.motivoReprovacao!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    widget.despesa.motivoReprovacao!,
                                    style: GoogleFonts.lexend(
                                      fontSize: 12,
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  AppCard(
                    backgroundColor: colors.surfaceOverlay,
                    borderColor: colors.borderSubtle,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          colors: colors,
                          icon: LucideIcons.tag,
                          label: 'Categoria',
                          value: cat.label,
                        ),
                        if (widget.despesa.numeroNota != null && widget.despesa.numeroNota!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.hash,
                            label: 'Nº da Nota / Cupom',
                            value: widget.despesa.numeroNota!,
                          ),
                        ],
                        if (widget.despesa.local != null && widget.despesa.local!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.mapPin,
                            label: 'Local / Estabelecimento',
                            value: widget.despesa.local!,
                          ),
                        ],
                        if (widget.despesa.tipoCombustivel != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.fuel,
                            label: 'Combustível',
                            value: widget.despesa.tipoCombustivel!,
                          ),
                        ],
                        if (widget.despesa.litros != null && widget.despesa.litros! > 0) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.droplet,
                            label: 'Litros',
                            value: '${_formatLitros(widget.despesa.litros!)} L',
                          ),
                        ],
                        if (widget.despesa.valorLitro != null && widget.despesa.valorLitro! > 0) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.circleDollarSign,
                            label: 'Preço por Litro',
                            value: _formatValorLitro(widget.despesa.valorLitro!),
                          ),
                        ],
                        if (widget.despesa.tanqueCheio != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.fuel,
                            label: 'Tanque cheio',
                            value: widget.despesa.tanqueCheio! ? 'Sim' : 'Parcial',
                          ),
                        ],
                        if (widget.despesa.tipoRefeicao != null && widget.despesa.tipoRefeicao!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.utensils,
                            label: 'Tipo de refeição',
                            value: widget.despesa.tipoRefeicao!,
                          ),
                        ],
                        if (widget.despesa.oficinaNome != null && widget.despesa.oficinaNome!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.wrench,
                            label: 'Oficina',
                            value: widget.despesa.oficinaNome!,
                          ),
                        ],
                        if (widget.despesa.pracaNome != null && widget.despesa.pracaNome!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.milestone,
                            label: 'Praça de pedágio',
                            value: widget.despesa.pracaNome!,
                          ),
                        ],
                        if (widget.despesa.kmAtual != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.gauge,
                            label: 'Odômetro Registrado',
                            value: '${_formatKm(widget.despesa.kmAtual!)} KM',
                          ),
                        ],
                        if (widget.despesa.descricao != null && widget.despesa.descricao!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.fileText,
                            label: 'Observações',
                            value: widget.despesa.descricao!,
                          ),
                        ],
                        if (widget.despesa.pagoPeloMotorista == true) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: LucideIcons.wallet,
                            iconColor: colors.warning,
                            label: 'Reembolso',
                            value: 'Pago pelo motorista (a reembolsar)',
                            valueColor: colors.warning,
                          ),
                        ],
                        if (widget.despesa.statusAuditoria != null && widget.despesa.statusAuditoria!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          _buildInfoRow(
                            colors: colors,
                            icon: widget.despesa.statusAuditoria == 'aprovada'
                                ? LucideIcons.shieldCheck
                                : (widget.despesa.statusAuditoria == 'reprovada'
                                    ? LucideIcons.shieldAlert
                                    : LucideIcons.clock),
                            iconColor: widget.despesa.statusAuditoria == 'aprovada'
                                ? colors.success
                                : (widget.despesa.statusAuditoria == 'reprovada'
                                    ? colors.error
                                    : colors.warning),
                            label: 'Conferência',
                            value: widget.despesa.statusAuditoria == 'aprovada'
                                ? 'Aprovada'
                                : (widget.despesa.statusAuditoria == 'reprovada' ? 'Reprovada' : 'Pendente'),
                            valueColor: widget.despesa.statusAuditoria == 'aprovada'
                                ? colors.success
                                : (widget.despesa.statusAuditoria == 'reprovada'
                                    ? colors.error
                                    : colors.warning),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        _buildInfoRow(
                          colors: colors,
                          icon: isErroValidacao
                              ? LucideIcons.cloudAlert
                              : (isSincronizado ? LucideIcons.cloudCheck : LucideIcons.cloudUpload),
                          iconColor: isErroValidacao
                              ? colors.error
                              : (isSincronizado ? colors.success : colors.warning),
                          label: 'Sincronização',
                          value: isErroValidacao
                              ? 'Rejeitada (Erro de validação)'
                              : (isSincronizado ? 'Sincronizado na Nuvem' : 'Pendente de Envio'),
                          valueColor: isErroValidacao
                              ? colors.error
                              : (isSincronizado ? colors.success : colors.warning),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'Comprovante Fiscal',
                    style: GoogleFonts.lexend(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (hasLocalFoto)
                    ClipRRect(
                      borderRadius: AppRadius.lgRadius,
                      child: GestureDetector(
                        onTap: () => FullScreenImageViewer.show(
                          context,
                          file: File(_fotoLocalPath!),
                          title: 'Comprovante Fiscal - ${cat.label}',
                        ),
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Image.file(
                              File(_fotoLocalPath!),
                              fit: BoxFit.contain,
                            ),
                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(LucideIcons.maximize2, size: 12, color: Colors.white),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Toque para expandir',
                                    style: GoogleFonts.lexend(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (hasRemoteFoto)
                    ClipRRect(
                      borderRadius: AppRadius.lgRadius,
                      child: GestureDetector(
                        onTap: () => FullScreenImageViewer.show(
                          context,
                          url: widget.despesa.fotoAnexoUrl!,
                          title: 'Comprovante Fiscal - ${cat.label}',
                        ),
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Image.network(
                              widget.despesa.fotoAnexoUrl!,
                              fit: BoxFit.contain,
                              loadingBuilder: (_, child, progress) {
                                if (progress == null) return child;
                                return Container(
                                  height: 200,
                                  color: colors.surfaceOverlay,
                                  child: const Center(child: CircularProgressIndicator()),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) => Container(
                                padding: const EdgeInsets.all(AppSpacing.xl),
                                color: colors.surfaceOverlay,
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(LucideIcons.cloudOff, color: colors.primary, size: 36),
                                      const SizedBox(height: 10),
                                      Text(
                                        'Comprovante salvo na nuvem',
                                        style: GoogleFonts.lexend(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: colors.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Disponível online. Conecte-se à internet para visualizar.',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.lexend(
                                          fontSize: 12,
                                          color: colors.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(LucideIcons.maximize2, size: 12, color: Colors.white),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Toque para expandir',
                                    style: GoogleFonts.lexend(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      decoration: BoxDecoration(
                        color: colors.surfaceOverlay,
                        borderRadius: AppRadius.lgRadius,
                        border: Border.all(color: colors.borderSubtle),
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(LucideIcons.fileX, size: 36, color: colors.textHint),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'Nenhum comprovante anexado',
                              style: GoogleFonts.lexend(
                                fontSize: 13,
                                color: colors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (widget.podeExcluir || isErroValidacao) ...[
                    const SizedBox(height: AppSpacing.xl),
                    OutlinedButton.icon(
                      onPressed: _isDeleting ? null : () => _confirmarExclusao(colors),
                      icon: _isDeleting
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: colors.error),
                            )
                          : Icon(LucideIcons.trash2, size: 16, color: colors.error),
                      label: Text(
                        isErroValidacao ? 'Remover despesa rejeitada' : 'Excluir despesa',
                        style: GoogleFonts.lexend(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: colors.error,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: colors.error.withValues(alpha: 0.5)),
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                        shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required AppColorsExtension colors,
    required IconData icon,
    required String label,
    required String value,
    Color? iconColor,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: iconColor ?? colors.textMuted),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.lexend(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: colors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.md),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: GoogleFonts.lexend(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: valueColor ?? colors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
