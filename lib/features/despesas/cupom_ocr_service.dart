// lib/features/despesas/cupom_ocr_service.dart

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'cupom_fiscal_parser.dart';

/// Serviço de OCR 100% on-device (offline) usando Google ML Kit Text Recognition
/// para extrair automaticamente os dados de cupons fiscais fotografados pelo motorista.
class CupomOcrService {
  static Future<CupomFiscalResultado?> extrairDeImagem(File imageFile) async {
    if (!await imageFile.exists()) return null;

    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final inputImage = InputImage.fromFile(imageFile);
      final recognizedText = await recognizer.processImage(inputImage);
      final texto = recognizedText.text.trim();
      if (texto.isEmpty) return null;
      return CupomFiscalParser.parseOcrText(texto);
    } catch (e) {
      debugPrint('[CupomOcrService] Falha ao executar OCR local: $e');
      return null;
    } finally {
      await recognizer.close();
    }
  }
}
