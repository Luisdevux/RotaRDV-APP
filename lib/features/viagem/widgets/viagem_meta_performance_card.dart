// lib/features/viagem/widgets/viagem_meta_performance_card.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/viagem_collection.dart';
import '../../despesas/despesa_viewmodel.dart';

class ViagemMetaPerformanceCard extends StatelessWidget {
  final ViagemCollection viagem;
  final MetricasConsumoViagem metricas;

  const ViagemMetaPerformanceCard({
    super.key,
    required this.viagem,
    required this.metricas,
  });

  @override
  Widget build(BuildContext context) {
    final metaKmL = viagem.metaKmL;
    if (metaKmL == null || metaKmL <= 0) {
      return const SizedBox.shrink();
    }

    final colors = context.colors;
    final km = metricas.kmBaseMediaGeral;
    final litros = metricas.totalLitros;
    final mediaReal = metricas.mediaConsumoGeral;
    final precoMedio = litros > 0 && metricas.valorCombustivel > 0
        ? metricas.valorCombustivel / litros
        : null;

    final double? indicePct = mediaReal != null ? (mediaReal / metaKmL) * 100 : null;
    final double? litrosMeta = km > 0 ? km / metaKmL : null;
    final double? saldoLitros = (litrosMeta != null && litros > 0) ? (litrosMeta - litros) : null;
    final double? saldoReais = (saldoLitros != null && precoMedio != null) ? (saldoLitros * precoMedio) : null;
    final double? economiaPct = (saldoLitros != null && litros > 0) ? (saldoLitros / litros) * 100 : null;

    final bool positivo = (saldoLitros ?? 0) >= 0;
    final Color statusColor = indicePct == null
        ? colors.primary
        : (indicePct >= 100 ? colors.success : colors.error);

    final currFmt = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');

    return AppCard(
      backgroundColor: colors.cardBackground,
      borderColor: statusColor.withValues(alpha: 0.35),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.target, size: 16, color: statusColor),
                  const SizedBox(width: 6),
                  Text(
                    'Meta × Eficiência de Consumo',
                    style: GoogleFonts.lexend(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
              if (indicePct != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${indicePct.toStringAsFixed(1)}%',
                    style: GoogleFonts.lexend(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'Meta esperada',
                  value: '${metaKmL.toStringAsFixed(2).replaceAll('.', ',')} km/L',
                  colors: colors,
                ),
              ),
              Expanded(
                child: _MetricTile(
                  label: 'Média real',
                  value: mediaReal != null
                      ? '${mediaReal.toStringAsFixed(2).replaceAll('.', ',')} km/L'
                      : '-- km/L',
                  valueColor: mediaReal != null ? statusColor : null,
                  colors: colors,
                ),
              ),
              Expanded(
                child: _MetricTile(
                  label: 'Saldo litros',
                  value: saldoLitros != null
                      ? '${saldoLitros >= 0 ? '+' : ''}${saldoLitros.toStringAsFixed(1).replaceAll('.', ',')} L'
                      : '-- L',
                  valueColor: saldoLitros != null ? (positivo ? colors.success : colors.error) : null,
                  colors: colors,
                ),
              ),
            ],
          ),
          if (saldoReais != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Divider(color: colors.borderSubtle, height: 1),
            const SizedBox(height: AppSpacing.xs),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  positivo ? 'Economia estimada na viagem' : 'Excesso de consumo na viagem',
                  style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
                ),
                Text(
                  '${saldoReais >= 0 ? '+' : ''}${currFmt.format(saldoReais)}${economiaPct != null ? ' (${economiaPct >= 0 ? '+' : ''}${economiaPct.toStringAsFixed(1)}%)' : ''}',
                  style: GoogleFonts.lexend(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: positivo ? colors.success : colors.error,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final AppColorsExtension colors;

  const _MetricTile({
    required this.label,
    required this.value,
    this.valueColor,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lexend(fontSize: 10, color: colors.textMuted),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: GoogleFonts.lexend(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: valueColor ?? colors.textPrimary,
          ),
        ),
      ],
    );
  }
}
