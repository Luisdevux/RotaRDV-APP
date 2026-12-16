// lib/features/viagem/widgets/viagem_acerto_card.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/despesa_collection.dart';
import '../../../models/viagem_collection.dart';

class ViagemAcertoCard extends StatelessWidget {
  final ViagemCollection viagem;
  final List<DespesaCollection> despesas;

  const ViagemAcertoCard({
    super.key,
    required this.viagem,
    required this.despesas,
  });

  @override
  Widget build(BuildContext context) {
    final double adiantamento = viagem.valorAdiantamento ?? 0.0;
    double pagoMotorista = 0.0;
    double pagoEmpresa = 0.0;

    for (final d in despesas) {
      if (d.statusSincronizacao == 'deletado') continue;
      if (d.pagoPeloMotorista == true) {
        if (d.statusAuditoria != 'reprovada') {
          pagoMotorista += d.valorTotal;
        }
      } else {
        pagoEmpresa += d.valorTotal;
      }
    }

    if (adiantamento <= 0 && pagoMotorista <= 0) {
      return const SizedBox.shrink();
    }

    final colors = context.colors;
    final currFmt = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');
    final double saldo = pagoMotorista - adiantamento;
    final String resumoTexto;
    final Color statusColor;

    if (saldo > 0.005) {
      resumoTexto = 'A receber (reembolso): ${currFmt.format(saldo)}';
      statusColor = colors.warning;
    } else if (saldo < -0.005) {
      resumoTexto = 'Troco a devolver: ${currFmt.format(saldo.abs())}';
      statusColor = colors.primary;
    } else {
      resumoTexto = 'Acerto quitado (R\$ 0,00)';
      statusColor = colors.success;
    }

    return AppCard(
      backgroundColor: colors.cardBackground,
      borderColor: statusColor.withValues(alpha: 0.35),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.wallet, size: 16, color: statusColor),
              const SizedBox(width: 6),
              Text(
                'Acerto / Reembolso da Viagem',
                style: GoogleFonts.lexend(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              resumoTexto,
              style: GoogleFonts.lexend(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Adiantamento: ${currFmt.format(adiantamento)}',
                style: GoogleFonts.lexend(fontSize: 11, color: colors.textMuted),
              ),
              Text(
                'Do bolso: ${currFmt.format(pagoMotorista)}',
                style: GoogleFonts.lexend(fontSize: 11, fontWeight: FontWeight.w600, color: colors.textSecondary),
              ),
            ],
          ),
          if (pagoEmpresa > 0) ...[
            const SizedBox(height: 2),
            Text(
              'Pago pela empresa: ${currFmt.format(pagoEmpresa)} (não entra no reembolso)',
              style: GoogleFonts.lexend(fontSize: 10, color: colors.textHint),
            ),
          ],
        ],
      ),
    );
  }
}
