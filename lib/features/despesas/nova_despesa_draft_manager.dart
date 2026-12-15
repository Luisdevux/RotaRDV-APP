// lib/features/despesas/nova_despesa_draft_manager.dart

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Gerenciador de rascunhos em disco e recuperação de fotos perdidas pelo ciclo de vida do Android
abstract class NovaDespesaDraftManager {
  static const String _keyViagemId = 'despesa_draft_viagem_id';
  static const String _keyCategoria = 'despesa_draft_categoria';
  static const String _keyValor = 'despesa_draft_valor';
  static const String _keyLocal = 'despesa_draft_local';
  static const String _keyDescricao = 'despesa_draft_descricao';
  static const String _keyLitros = 'despesa_draft_litros';
  static const String _keyKm = 'despesa_draft_km';
  static const String _keyCombustivel = 'despesa_draft_combustivel';
  static const String _keyNumeroNota = 'despesa_draft_numero_nota';
  static const String _keyValorLitro = 'despesa_draft_valor_litro';
  static const String _keyTanqueCheio = 'despesa_draft_tanque_cheio';
  static const String _keyPagoMotorista = 'despesa_draft_pago_motorista';
  static const String _keyTipoRefeicao = 'despesa_draft_tipo_refeicao';
  static const String _keyDataIso = 'despesa_draft_data_iso';
  static const String _keyChaveNfe = 'despesa_draft_chave_nfe';
  static const String _keyCnpjFornecedor = 'despesa_draft_cnpj_fornecedor';
  static const String _keyOrigemLeitura = 'despesa_draft_origem_leitura';

  // Salva os campos preenchidos antes de abrir a câmera externa
  static Future<void> salvar({
    required String viagemId,
    required String? categoria,
    required double valorTotal,
    required String local,
    required String descricao,
    required String litros,
    required String km,
    required String combustivel,
    String numeroNota = '',
    String valorLitro = '',
    bool tanqueCheio = true,
    bool pagoPeloMotorista = false,
    String? tipoRefeicao,
    DateTime? dataDespesa,
    String? chaveNfe,
    String? cnpjFornecedor,
    String? origemLeitura,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyViagemId, viagemId);
      if (categoria != null) {
        await prefs.setString(_keyCategoria, categoria);
      }
      await prefs.setDouble(_keyValor, valorTotal);
      await prefs.setString(_keyLocal, local);
      await prefs.setString(_keyDescricao, descricao);
      await prefs.setString(_keyLitros, litros);
      await prefs.setString(_keyKm, km);
      await prefs.setString(_keyCombustivel, combustivel);
      await prefs.setString(_keyNumeroNota, numeroNota);
      await prefs.setString(_keyValorLitro, valorLitro);
      await prefs.setBool(_keyTanqueCheio, tanqueCheio);
      await prefs.setBool(_keyPagoMotorista, pagoPeloMotorista);
      if (tipoRefeicao != null && tipoRefeicao.isNotEmpty) {
        await prefs.setString(_keyTipoRefeicao, tipoRefeicao);
      } else {
        await prefs.remove(_keyTipoRefeicao);
      }
      if (dataDespesa != null) {
        await prefs.setString(_keyDataIso, dataDespesa.toIso8601String());
      }
      if (chaveNfe != null && chaveNfe.isNotEmpty) {
        await prefs.setString(_keyChaveNfe, chaveNfe);
      } else {
        await prefs.remove(_keyChaveNfe);
      }
      if (cnpjFornecedor != null && cnpjFornecedor.isNotEmpty) {
        await prefs.setString(_keyCnpjFornecedor, cnpjFornecedor);
      } else {
        await prefs.remove(_keyCnpjFornecedor);
      }
      if (origemLeitura != null && origemLeitura.isNotEmpty) {
        await prefs.setString(_keyOrigemLeitura, origemLeitura);
      } else {
        await prefs.remove(_keyOrigemLeitura);
      }
    } catch (e) {
      debugPrint('[NovaDespesaDraftManager] Erro ao salvar rascunho: $e');
    }
  }

  // Limpa todos os dados temporários do rascunho após salvar ou cancelar
  static Future<void> limpar() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      const chaves = [
        _keyViagemId,
        _keyCategoria,
        _keyValor,
        _keyLocal,
        _keyDescricao,
        _keyLitros,
        _keyKm,
        _keyCombustivel,
        _keyNumeroNota,
        _keyValorLitro,
        _keyTanqueCheio,
        _keyPagoMotorista,
        _keyTipoRefeicao,
        _keyDataIso,
        _keyChaveNfe,
        _keyCnpjFornecedor,
        _keyOrigemLeitura,
      ];
      for (final chave in chaves) {
        await prefs.remove(chave);
      }
    } catch (e) {
      debugPrint('[NovaDespesaDraftManager] Erro ao limpar rascunho: $e');
    }
  }

  // Recupera imagem capturada caso o sistema operacional tenha finalizado a Activity
  static Future<File?> recuperarFotoPerdida() async {
    try {
      final picker = ImagePicker();
      final LostDataResponse response = await picker.retrieveLostData();
      if (!response.isEmpty && response.file != null) {
        return File(response.file!.path);
      }
    } catch (e) {
      debugPrint('[NovaDespesaDraftManager] Erro ao recuperar foto perdida: $e');
    }
    return null;
  }
}
