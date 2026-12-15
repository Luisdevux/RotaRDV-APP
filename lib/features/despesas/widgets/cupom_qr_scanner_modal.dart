// lib/features/despesas/widgets/cupom_qr_scanner_modal.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../cupom_fiscal_parser.dart';

/// Modal de leitura ao vivo de QR Code (NFC-e / SAT CF-e) e Código de Barras (DANFE 44 dígitos)
/// com decodificação determinística 100% offline.
class CupomQrScannerModal extends StatefulWidget {
  const CupomQrScannerModal({super.key});

  @override
  State<CupomQrScannerModal> createState() => _CupomQrScannerModalState();
}

class _CupomQrScannerModalState extends State<CupomQrScannerModal> {
  final MobileScannerController _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode, BarcodeFormat.code128],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _captured = false;
  bool _torchOn = false;
  String? _hintError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_captured) return;
    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue;
      if (raw == null || raw.trim().isEmpty) continue;

      final parsed = CupomFiscalParser.parseQrCode(raw);
      if (parsed != null && parsed.temDados) {
        _captured = true;
        if (mounted) {
          Navigator.of(context).pop<CupomFiscalResultado>(parsed);
        }
        return;
      } else if (mounted) {
        setState(() {
          _hintError = 'QR Code lido, mas não corresponde a um cupom NFC-e, SAT ou DANFE válido.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          'Ler QR Code / DANFE',
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            tooltip: _torchOn ? 'Desligar lanterna' : 'Ligar lanterna',
            icon: Icon(_torchOn ? LucideIcons.flashlightOff : LucideIcons.flashlight),
            onPressed: () async {
              await _controller.toggleTorch();
              if (mounted) {
                setState(() => _torchOn = !_torchOn);
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
          ),
          Center(
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.amberAccent, width: 2.5),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 32,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white24),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Aponte para o QR Code do cupom fiscal (NFC-e / SAT) ou código de barras do DANFE.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Funciona 100% offline — extrai número da nota, CNPJ, chave de acesso e valor.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(color: Colors.white70, fontSize: 11.5),
                  ),
                  if (_hintError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _hintError!,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: Colors.amberAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
