// lib/features/main_navigation/main_navigation_shell.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/database/local_database.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/custom_bottom_nav_bar.dart';
import '../../models/viagem_collection.dart';
import '../despesas/nova_despesa_page.dart';
import '../despesas/despesa_viewmodel.dart';
import '../home/home_page.dart';
import '../viagem/viagem_tab_page.dart';
import '../viagem/viagens_list_page.dart';
import '../rdv/diario_bordo_page.dart';
import '../perfil/perfil_page.dart';

// Shell de navegação principal da aplicação, gerenciando a troca de abas e a persistência do estado da interface
class MainNavigationShell extends StatefulWidget {
  final int initialIndex;

  const MainNavigationShell({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  late int _currentIndex;
  final Set<int> _loadedTabs = {};

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _loadedTabs.add(_currentIndex);
    _verificarFotoPendenteCamera();
  }

  Future<void> _verificarFotoPendenteCamera() async {
    if (!Platform.isAndroid) return;
    try {
      final picker = ImagePicker();
      final LostDataResponse response = await picker.retrieveLostData();
      if (!response.isEmpty && response.file != null) {
        debugPrint('[MainNavigationShell] Foto resgatada da câmera: ${response.file!.path}');
        final prefs = await SharedPreferences.getInstance();
        final lastViagemId = prefs.getString('despesa_draft_viagem_id');
        final lastCategoriaStr = prefs.getString('despesa_draft_categoria');
        final lastValor = prefs.getDouble('despesa_draft_valor') ?? 0.0;
        final lastLocal = prefs.getString('despesa_draft_local') ?? '';
        final lastDesc = prefs.getString('despesa_draft_descricao') ?? '';
        final lastLitros = prefs.getString('despesa_draft_litros') ?? '';
        final lastKm = prefs.getString('despesa_draft_km') ?? '';
        final lastCombustivel = prefs.getString('despesa_draft_combustivel') ?? 'DIESEL_S10';
        final lastNumeroNota = prefs.getString('despesa_draft_numero_nota') ?? '';
        final lastValorLitro = prefs.getString('despesa_draft_valor_litro') ?? '';
        final lastTanqueCheio = prefs.getBool('despesa_draft_tanque_cheio');
        final lastPagoMotorista = prefs.getBool('despesa_draft_pago_motorista');
        final lastTipoRefeicao = prefs.getString('despesa_draft_tipo_refeicao');
        final lastDataIso = prefs.getString('despesa_draft_data_iso');
        final lastData = lastDataIso != null ? DateTime.tryParse(lastDataIso) : null;
        final lastChaveNfe = prefs.getString('despesa_draft_chave_nfe');
        final lastCnpjFornecedor = prefs.getString('despesa_draft_cnpj_fornecedor');
        final lastOrigemLeitura = prefs.getString('despesa_draft_origem_leitura');

        final isar = LocalDatabase.isar;
        final viagemAtiva = await isar.viagemCollections
            .filter()
            .statusEqualTo('em_andamento')
            .findFirst();

        final targetViagemId = lastViagemId ?? viagemAtiva?.uuid;

        CategoriaDespesa? cat;
        if (lastCategoriaStr != null) {
          cat = CategoriaDespesa.values.where((c) => c.name == lastCategoriaStr).firstOrNull;
        }

        if (mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => NovaDespesaPage(
                  viagemId: targetViagemId,
                  initialCategoria: cat,
                  fotoRecuperada: File(response.file!.path),
                  initialValor: lastValor > 0 ? lastValor : null,
                  initialLocal: lastLocal.isNotEmpty ? lastLocal : null,
                  initialDescricao: lastDesc.isNotEmpty ? lastDesc : null,
                  initialLitros: lastLitros.isNotEmpty ? lastLitros : null,
                  initialKm: lastKm.isNotEmpty ? lastKm : null,
                  initialCombustivel: lastCombustivel,
                  initialNumeroNota: lastNumeroNota.isNotEmpty ? lastNumeroNota : null,
                  initialValorLitro: lastValorLitro.isNotEmpty ? lastValorLitro : null,
                  initialTanqueCheio: lastTanqueCheio,
                  initialPagoPeloMotorista: lastPagoMotorista,
                  initialTipoRefeicao: lastTipoRefeicao,
                  initialDataDespesa: lastData,
                  initialChaveNfe: lastChaveNfe,
                  initialCnpjFornecedor: lastCnpjFornecedor,
                  initialOrigemLeitura: lastOrigemLeitura,
                ),
              ),
            );
          });
        }
      }
    } catch (e) {
      debugPrint('[MainNavigationShell] Erro ao verificar LostData da câmera: $e');
    }
  }

  void switchTab(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _loadedTabs.add(index);
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.black,
        systemNavigationBarDividerColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: colors.background,
        body: IndexedStack(
        index: _currentIndex,
        children: [
          RepaintBoundary(
            child: _loadedTabs.contains(0)
                ? HomePage(onNavigateToTab: switchTab)
                : const SizedBox.shrink(),
          ),
          RepaintBoundary(
            child: _loadedTabs.contains(1)
                ? ViagemTabPage(onNavigateToTab: switchTab)
                : const SizedBox.shrink(),
          ),
          RepaintBoundary(
            child: _loadedTabs.contains(2)
                ? ViagensListPage(isTab: true, onNavigateToTab: switchTab)
                : const SizedBox.shrink(),
          ),
          RepaintBoundary(
            child: _loadedTabs.contains(3)
                ? DiarioBordoPage(isTab: true, onNavigateToTab: switchTab)
                : const SizedBox.shrink(),
          ),
          RepaintBoundary(
            child: _loadedTabs.contains(4)
                ? PerfilPage(isTab: true, onNavigateToTab: switchTab)
                : const SizedBox.shrink(),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          switchTab(index);
        },
      ),
    ),
  );
}
}
