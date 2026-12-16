import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/viagem_collection.dart';

// Componente modular que renderiza o itinerário da rota com timeline gráfica de origem e destino, além das credenciais do veículo tracionador vinculado.
class ViagemRotaCard extends StatelessWidget {
  final ViagemCollection viagem;
  final Map<String, dynamic>? veiculo;

  const ViagemRotaCard({
    super.key,
    required this.viagem,
    this.veiculo,
  });

  String _formatDateTime(DateTime dt) {
    try {
      return DateFormat('dd/MM/yyyy • HH:mm').format(dt.toLocal());
    } catch (_) {
      return DateFormat('dd/MM/yyyy').format(dt.toLocal());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isEmAndamento = viagem.status == 'em_andamento';
    final isConcluida = viagem.status == ViagemStatus.concluida || viagem.status == 'concluida';

    final Color statusColor = isEmAndamento
        ? colors.warning
        : (isConcluida ? colors.success : colors.error);

    final IconData statusIcon = isEmAndamento
        ? LucideIcons.truck
        : (isConcluida ? LucideIcons.checkCircle2 : LucideIcons.xCircle);

    final String statusBadgeText = isEmAndamento
        ? 'Em andamento'
        : (isConcluida ? 'Concluída' : 'Cancelada');

    final String? veiculoModeloExibido = (viagem.veiculoModelo != null && viagem.veiculoModelo!.isNotEmpty)
        ? viagem.veiculoModelo
        : veiculo?['modelo']?.toString();
    final String? veiculoPlacaExibida = (viagem.veiculoPlaca != null && viagem.veiculoPlaca!.isNotEmpty)
        ? viagem.veiculoPlaca
        : veiculo?['placa']?.toString();
    final String? veiculoFrotaExibida = (viagem.veiculoNumeroFrota != null && viagem.veiculoNumeroFrota!.isNotEmpty)
        ? viagem.veiculoNumeroFrota
        : veiculo?['numero_frota']?.toString();
    final bool temInfoVeiculo = veiculoModeloExibido != null || veiculoPlacaExibida != null;

    final String origemDisplay = (viagem.origemLocalNome != null && viagem.origemLocalNome!.isNotEmpty)
        ? '${viagem.origemCidade}, ${viagem.origemEstado} • ${viagem.origemLocalNome}'
        : '${viagem.origemCidade}, ${viagem.origemEstado}';
    final String destinoDisplay = (viagem.destinoLocalNome != null && viagem.destinoLocalNome!.isNotEmpty)
        ? '${viagem.destinoCidade}, ${viagem.destinoEstado} • ${viagem.destinoLocalNome}'
        : '${viagem.destinoCidade}, ${viagem.destinoEstado}';

    return AppCard(
      backgroundColor: colors.cardBackground,
      borderColor: colors.borderSubtle,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: statusColor.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, size: 13, color: statusColor),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          statusBadgeText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.lexend(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  _formatDateTime(viagem.dataInicio),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: GoogleFonts.lexend(
                    fontSize: 11,
                    color: colors.textHint,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Timeline Visual: Origem ➔ Destino
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  const SizedBox(height: 2),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.background, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: statusColor.withValues(alpha: 0.35),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 38,
                    color: statusColor.withValues(alpha: 0.35),
                  ),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.background, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: statusColor.withValues(alpha: 0.35),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Origem',
                          style: GoogleFonts.lexend(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: colors.textHint,
                          ),
                        ),
                        Text(
                          origemDisplay,
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    if (viagem.pontoIntermediarioNome != null && viagem.pontoIntermediarioNome!.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          Icon(LucideIcons.factory, size: 12, color: colors.primary),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'UP/Usina: ${viagem.pontoIntermediarioNome}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lexend(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Destino',
                          style: GoogleFonts.lexend(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: colors.textHint,
                          ),
                        ),
                        Text(
                          destinoDisplay,
                          style: GoogleFonts.lexend(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          if ((viagem.regimeCarga != null && viagem.regimeCarga!.isNotEmpty) ||
              viagem.capacidadeUtilizada != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (viagem.regimeCarga != null && viagem.regimeCarga!.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Regime: ${viagem.regimeCarga}',
                      style: GoogleFonts.lexend(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                  ),
                if (viagem.capacidadeUtilizada != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: colors.surfaceOverlay,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Carga: ${NumberFormat('#,##0.##', 'pt_BR').format(viagem.capacidadeUtilizada)} ${viagem.unidadeCarga ?? 'L'}',
                      style: GoogleFonts.lexend(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ],

          if (temInfoVeiculo) ...[
            const SizedBox(height: AppSpacing.md),
            Divider(color: colors.borderSubtle, height: 1),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(LucideIcons.truck, size: 14, color: colors.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    [
                      if (veiculoFrotaExibida != null && veiculoFrotaExibida.isNotEmpty)
                        'Frota $veiculoFrotaExibida',
                      veiculoModeloExibido ?? 'Caminhão',
                      if (veiculoPlacaExibida != null && veiculoPlacaExibida.isNotEmpty)
                        'Placa $veiculoPlacaExibida',
                    ].join(' • '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.lexend(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
                if (viagem.dataFim != null) ...[
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Fim: ${_formatDateTime(viagem.dataFim!)}',
                    style: GoogleFonts.lexend(
                      fontSize: 11,
                      color: colors.textHint,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
