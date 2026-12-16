// lib/features/despesas/despesa_viewmodel.dart

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/local_database.dart';
import '../../core/utils/odometer_validator.dart';
import '../../models/despesa_collection.dart';
import '../../models/viagem_collection.dart';
import '../../services/background_location_service.dart';
import '../../services/sync_service.dart';

// Encapsula os cálculos estatísticos e de eficiência energética do veículo para um trecho específico ou para a totalidade da jornada.
class MetricasConsumoViagem {
  final double totalLitros;
  final double totalLitrosArla;
  final double valorCombustivel;
  final double kmPercorridoTotal;
  final double kmBaseMediaGeral;
  final double? mediaConsumoGeral;
  final int totalAbastecimentos;
  final int totalAbastecimentosArla;
  final double? ultimoKmInformado;
  final double? mediaUltimoAbastecimento;
  final double? kmTrechoUltimo;
  final double? litrosUltimoAbastecimento;

  const MetricasConsumoViagem({
    required this.totalLitros,
    this.totalLitrosArla = 0.0,
    this.valorCombustivel = 0.0,
    required this.kmPercorridoTotal,
    double? kmBaseMediaGeral,
    this.mediaConsumoGeral,
    required this.totalAbastecimentos,
    this.totalAbastecimentosArla = 0,
    this.ultimoKmInformado,
    this.mediaUltimoAbastecimento,
    this.kmTrechoUltimo,
    this.litrosUltimoAbastecimento,
  }) : kmBaseMediaGeral = kmBaseMediaGeral ?? kmPercorridoTotal;

  bool get temDadosAbastecimento => totalAbastecimentos > 0;
  bool get temArla => totalLitrosArla > 0;
}

// ENUM: CATEGORIAS DE DESPESA OPERACIONAL
enum CategoriaDespesa {
  abastecimento('ABASTECIMENTO', 'Abastecimento'),
  alimentacao('ALIMENTACAO', 'Alimentação'),
  manutencao('MANUTENCAO', 'Manutenção'),
  pedagio('PEDAGIO', 'Pedágio'),
  outros('OUTROS', 'Outros');

  final String codigo;
  final String label;
  const CategoriaDespesa(this.codigo, this.label);

  static CategoriaDespesa fromCodigo(String codigo) {
    return CategoriaDespesa.values.firstWhere(
      (c) => c.codigo == codigo.toUpperCase(),
      orElse: () => CategoriaDespesa.outros,
    );
  }
}

// ViewModel responsável pelo ciclo de vida das despesas operacionais, validação estrita de consistência de odômetro e cálculos de eficiência de consumo
class DespesaViewModel extends ChangeNotifier {
  Isar get _isar => LocalDatabase.isar;
  final SyncService _syncService = SyncService();

  List<DespesaCollection> _despesas = [];
  bool _isLoading = false;
  String? _currentViagemId;
  String? errorMessage;
  StreamSubscription<void>? _despesasWatcherSub;
  VoidCallback? _syncListener;

  DespesaViewModel() {
    _syncListener = () {
      if (_currentViagemId != null) {
        carregarDespesas(_currentViagemId!);
      }
    };
    _syncService.syncEventNotifier.addListener(_syncListener!);
  }

  void _iniciarWatcherIsar(String viagemId) {
    _despesasWatcherSub?.cancel();
    try {
      _despesasWatcherSub = _isar.despesaCollections
          .filter()
          .viagemIdEqualTo(viagemId)
          .watchLazy()
          .listen((_) async {
        try {
          final atualizadas = await _buscarDespesasAtivas(viagemId);
          _despesas = atualizadas;
          notifyListeners();
        } catch (e) {
          debugPrint('[DespesaViewModel] Erro no watcher Isar: ');
        }
      });
    } catch (e) {
      debugPrint('[DespesaViewModel] Nao foi possivel iniciar watcher Isar: ');
    }
  }

  List<DespesaCollection> get despesas => _despesas;
  bool get isLoading => _isLoading;
  String? get currentViagemId => _currentViagemId;

  double get totalGasto => despesas.fold(0.0, (acc, d) => acc + d.valorTotal);

  Map<String, double> get gastosPorCategoria {
    final Map<String, double> mapa = {
      'ABASTECIMENTO': 0.0,
      'ALIMENTACAO': 0.0,
      'MANUTENCAO': 0.0,
      'PEDAGIO': 0.0,
      'OUTROS': 0.0,
    };
    for (final d in despesas) {
      mapa[d.tipo] = (mapa[d.tipo] ?? 0.0) + d.valorTotal;
    }
    return mapa;
  }

  // VALIDAÇÃO DE DOMÍNIO //

  // Valida as regras de negócio para lançamento de despesa, impedindo inconsistências de odômetro e campos numéricos ausentes antes da persistência.
  static String? validarLancamento({
    required double valorTotal,
    required String tipo,
    required ViagemCollection? viagem,
    double? litros,
    double? kmAtual,
    double? capacidadeTanque,
    double? capacidadeArla,
    String? tipoCombustivel,
    String? combustivelPreferencial,
    String? descricao,
    String? numeroNota,
    bool exigirNumeroNota = false,
    bool exigirComprovante = false,
    bool temComprovante = false,
  }) {
    if (valorTotal <= 0) {
      return 'O valor total da despesa deve ser maior que zero.';
    }

    if (tipo.toUpperCase() == 'ABASTECIMENTO') {
      if (exigirComprovante && !temComprovante) {
        return 'A transportadora exige o envio da foto do comprovante para abastecimentos.';
      }
      if (exigirNumeroNota && (numeroNota == null || numeroNota.trim().isEmpty)) {
        return 'Informe o número da nota ou cupom fiscal do abastecimento.';
      }
      if (litros == null || litros <= 0) {
        return 'Informe a quantidade de litros abastecidos.';
      }

      if (tipoCombustivel == 'ARLA_32') {
        final double limiteArla = (capacidadeArla != null && capacidadeArla > 0)
            ? capacidadeArla
            : 150.0;
        if (litros > limiteArla) {
          final capStr = limiteArla == limiteArla.toInt()
              ? limiteArla.toInt().toString()
              : limiteArla.toStringAsFixed(1).replaceAll('.', ',');
          return 'A quantidade de Arla 32 ($litros L) excede a capacidade do reservatório ($capStr L).';
        }
      } else {
        if (capacidadeTanque != null && capacidadeTanque > 0 && litros > capacidadeTanque) {
          final capStr = capacidadeTanque == capacidadeTanque.toInt()
              ? capacidadeTanque.toInt().toString()
              : capacidadeTanque.toStringAsFixed(1).replaceAll('.', ',');
          return 'A quantidade de litros ($litros L) excede a capacidade máxima do tanque do veículo ($capStr L).';
        }
      }

      // Validação de combustível:
      // Veículos a diesel operam exclusivamente com o diesel cadastrado (+ Arla 32)
      // Veículos não-diesel aceitam Gasolina, Etanol ou Outro
      if (combustivelPreferencial != null && tipoCombustivel != null) {
        final pref = combustivelPreferencial.toUpperCase();
        final comb = tipoCombustivel.toUpperCase();
        final isDiesel = pref == 'DIESEL_S10' || pref == 'DIESEL_S500';

        if (isDiesel) {
          if (comb == 'ARLA_32') {
            // Permitido para veículos a diesel
          } else if (comb != pref) {
            return 'O combustível \'$comb\' não é permitido para este veículo. O abastecimento deve ser exclusivamente com $pref.';
          }
        } else {
          if (comb == 'DIESEL_S10' || comb == 'DIESEL_S500' || comb == 'ARLA_32') {
            return 'O combustível \'$comb\' não é compatível com veículos não-diesel.';
          }
        }
      }

      if (litros > 50000) {
        return 'A quantidade de litros não pode ultrapassar 50.000 L.';
      }
      if (kmAtual == null || kmAtual <= 0) {
        return 'Informe o odômetro (KM) atual do veículo para o abastecimento.';
      }
      if (kmAtual > OdometerValidator.maxOdometroKm) {
        return 'O odômetro informado excede o limite máximo permitido.';
      }
      if (viagem != null && kmAtual < viagem.kmInicial) {
        final kmIni = viagem.kmInicial.toInt();
        final kmInf = kmAtual.toInt();
        return 'O KM informado ($kmInf) não pode ser menor que o odômetro inicial da rota ($kmIni).';
      }
    }

    return null;
  }

  // ──────────────────────── CARREGAMENTO DE DADOS ─────────────────────── //

  // Carrega as despesas registradas para a rota especificada
  Future<void> carregarDespesas(String viagemId) async {
    _currentViagemId = viagemId;
    _iniciarWatcherIsar(viagemId);
    _isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      _despesas = await _buscarDespesasAtivas(viagemId);
      await _verificarRecuperacaoFotosLocais(viagemId);
    } catch (e) {
      debugPrint('[DespesaViewModel] Erro ao carregar despesas: $e');
      errorMessage = 'Não foi possível carregar as despesas da rota.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<DespesaCollection>> _buscarDespesasAtivas(String viagemId) {
    return _isar.despesaCollections
        .filter()
        .viagemIdEqualTo(viagemId)
        .and()
        .not()
        .statusSincronizacaoEqualTo('deletado')
        .sortByDataDesc()
        .findAll();
  }

  Future<void> _verificarRecuperacaoFotosLocais(String viagemId) async {
    bool houveRecuperacao = false;

    for (final d in _despesas) {
      final semFotoRemota = d.fotoAnexoUrl == null || d.fotoAnexoUrl!.isEmpty;
      if (!semFotoRemota) continue;

      // Só tenta recuperação se a despesa originalmente possuía foto local registrada ou tirada no app (Item 2.1)
      final tinhaFotoOriginal = (d.fotoAnexoLocalPath != null && d.fotoAnexoLocalPath!.isNotEmpty) ||
          d.fotoTiradaNoApp == true;
      if (!tinhaFotoOriginal) continue;

      final recuperado = await resolverOuRecuperarFotoLocal(d.uuid, d.fotoAnexoLocalPath);
      if (recuperado != null && recuperado != d.fotoAnexoLocalPath) {
        d.fotoAnexoLocalPath = recuperado;
        await _isar.writeTxn(() => _isar.despesaCollections.put(d));
        houveRecuperacao = true;
      }
    }

    if (houveRecuperacao) {
      _despesas = await _buscarDespesasAtivas(viagemId);
    }
  }

  // CÁLCULOS DE CONSUMO //

  // Calcula as métricas consolidadas de consumo e eficiência (km/l)
  MetricasConsumoViagem calcularMetricasConsumo(
    ViagemCollection viagem, {
    double? kmFinalTemporario,
  }) {
    return calcularMetricasParaLista(
      viagem,
      despesas,
      kmFinalTemporario: kmFinalTemporario,
    );
  }

  // Cálculo puro e determinístico de consumo (testável sem banco embarcado)
  static MetricasConsumoViagem calcularMetricasParaLista(
    ViagemCollection viagem,
    List<DespesaCollection> despesas, {
    double? kmFinalTemporario,
  }) {
    // Separa abastecimentos de combustível do motor (Diesel, Gasolina, Etanol) e aditivo Arla 32
    final abastecimentosCombustivel = _extrairAbastecimentosOrdenados(despesas, apenasCombustivel: true);
    final abastecimentosArla = _extrairAbastecimentosOrdenados(despesas, apenasArla: true);
    final todosAbastecimentos = _extrairAbastecimentosOrdenados(despesas);

    final double totalLitros = _somarLitros(abastecimentosCombustivel);
    final double totalLitrosArla = _somarLitros(abastecimentosArla);
    final double valorCombustivel = abastecimentosCombustivel.fold(0.0, (acc, d) => acc + d.valorTotal);
    final double? maxKmRegistrado = _obterMaiorKm(todosAbastecimentos);
    final double? maxKmCombustivel = _obterMaiorKm(abastecimentosCombustivel);

    // Distância total observada na viagem (inclui qualquer registro de odômetro válido)
    final double kmPercorridoTotal = _calcularDistanciaPercorrida(
      kmInicial: viagem.kmInicial,
      kmFinalViagem: viagem.kmFinal,
      kmFinalTemporario: kmFinalTemporario,
      maxKmRegistrado: maxKmRegistrado,
    );

    // Distância correspondente ao combustível (quando a viagem ainda está aberta, não usa KM isolado de Arla 32)
    final double kmParaMediaCombustivel = _calcularDistanciaPercorrida(
      kmInicial: viagem.kmInicial,
      kmFinalViagem: viagem.kmFinal,
      kmFinalTemporario: kmFinalTemporario,
      maxKmRegistrado: maxKmCombustivel,
    );

    // Média de consumo (km/l) avalia exclusivamente o combustível do motor, sem contaminação do Arla 32
    final double? mediaGeral = (totalLitros > 0 && kmParaMediaCombustivel > 0)
        ? (kmParaMediaCombustivel / totalLitros)
        : null;

    final trecho = _calcularUltimoTrecho(
      abastecimentos: abastecimentosCombustivel,
      kmInicial: viagem.kmInicial,
    );

    return MetricasConsumoViagem(
      totalLitros: totalLitros,
      totalLitrosArla: totalLitrosArla,
      valorCombustivel: valorCombustivel,
      kmPercorridoTotal: kmPercorridoTotal,
      kmBaseMediaGeral: kmParaMediaCombustivel,
      mediaConsumoGeral: mediaGeral,
      totalAbastecimentos: abastecimentosCombustivel.length,
      totalAbastecimentosArla: abastecimentosArla.length,
      ultimoKmInformado: maxKmRegistrado,
      mediaUltimoAbastecimento: trecho.media,
      kmTrechoUltimo: trecho.distancia,
      litrosUltimoAbastecimento: trecho.litros,
    );
  }

  static List<DespesaCollection> _extrairAbastecimentosOrdenados(
    List<DespesaCollection> despesas, {
    bool apenasCombustivel = false,
    bool apenasArla = false,
  }) {
    final lista = despesas
        .where((d) {
          if (d.tipo != 'ABASTECIMENTO' || d.statusSincronizacao == 'deletado') return false;
          if (apenasCombustivel && d.tipoCombustivel == 'ARLA_32') return false;
          if (apenasArla && d.tipoCombustivel != 'ARLA_32') return false;
          return true;
        })
        .toList();

    lista.sort((a, b) {
      if (a.kmAtual != null && b.kmAtual != null) {
        return a.kmAtual!.compareTo(b.kmAtual!);
      }
      return a.data.compareTo(b.data);
    });

    return lista;
  }

  static double _somarLitros(List<DespesaCollection> abastecimentos) {
    return abastecimentos.fold(0.0, (acc, d) => acc + (d.litros ?? 0.0));
  }

  static double? _obterMaiorKm(List<DespesaCollection> abastecimentos) {
    double? maxKm;
    for (final d in abastecimentos) {
      if (d.kmAtual != null && (maxKm == null || d.kmAtual! > maxKm)) {
        maxKm = d.kmAtual;
      }
    }
    return maxKm;
  }

  static double _calcularDistanciaPercorrida({
    required double kmInicial,
    double? kmFinalViagem,
    double? kmFinalTemporario,
    double? maxKmRegistrado,
  }) {
    if (kmFinalTemporario != null && kmFinalTemporario > kmInicial) {
      return kmFinalTemporario - kmInicial;
    }
    if (kmFinalViagem != null && kmFinalViagem > kmInicial) {
      return kmFinalViagem - kmInicial;
    }
    if (maxKmRegistrado != null && maxKmRegistrado > kmInicial) {
      return maxKmRegistrado - kmInicial;
    }
    return 0.0;
  }

  static ({double? media, double? distancia, double? litros}) _calcularUltimoTrecho({
    required List<DespesaCollection> abastecimentos,
    required double kmInicial,
  }) {
    final validos = abastecimentos
        .where((a) => (a.litros ?? 0) > 0 && (a.kmAtual ?? 0) > kmInicial)
        .toList();

    if (validos.isEmpty) {
      return (media: null, distancia: null, litros: null);
    }

    final ultimo = validos.last;
    final int index = validos.indexOf(ultimo);
    final double kmAnterior = (index > 0) ? (validos[index - 1].kmAtual ?? kmInicial) : kmInicial;

    if (ultimo.kmAtual! <= kmAnterior) {
      return (media: null, distancia: null, litros: ultimo.litros);
    }

    final distancia = ultimo.kmAtual! - kmAnterior;
    final litros = ultimo.litros;
    final media = (litros != null && litros > 0) ? (distancia / litros) : null;

    return (media: media, distancia: distancia, litros: litros);
  }

  // PERSISTÊNCIA DE DESPESA //

  // Persiste a nova despesa no banco local após validação de consistência
  Future<bool> salvarDespesa({
    required String viagemId,
    required String tipo,
    required double valorTotal,
    required DateTime data,
    String? local,
    String? numeroNota,
    String? chaveNfe,
    String? cnpjFornecedor,
    String? origemLeitura,
    String? descricao,
    File? comprovanteFile,
    bool fotoTiradaNoApp = false,
    double? litros,
    double? valorLitro,
    String? tipoCombustivel,
    double? kmAtual,
    bool? tanqueCheio,
    String? tipoRefeicao,
    String? oficinaNome,
    String? pracaNome,
    bool pagoPeloMotorista = false,
    double? capacidadeTanque,
    double? capacidadeArla,
    String? combustivelPreferencial,
    bool exigirNumeroNota = false,
    bool exigirComprovante = false,
  }) async {
    _isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Validação de consistência contra a viagem no banco
      final viagem = await _isar.viagemCollections.filter().uuidEqualTo(viagemId).findFirst();
      final erro = validarLancamento(
        valorTotal: valorTotal,
        tipo: tipo,
        viagem: viagem,
        litros: litros,
        kmAtual: kmAtual,
        capacidadeTanque: capacidadeTanque,
        capacidadeArla: capacidadeArla,
        tipoCombustivel: tipoCombustivel,
        combustivelPreferencial: combustivelPreferencial,
        descricao: descricao,
        numeroNota: numeroNota,
        exigirNumeroNota: exigirNumeroNota,
        exigirComprovante: exigirComprovante,
        temComprovante: comprovanteFile != null,
      );

      if (erro != null) {
        errorMessage = erro;
        return false;
      }

      final novaDespesaUuid = const Uuid().v4();
      final bool capturadaNaCamera = comprovanteFile != null && fotoTiradaNoApp;
      final localFotoPath = await _salvarArquivoComprovante(
        novaDespesaUuid,
        comprovanteFile,
        deleteSourceIfTemp: capturadaNaCamera,
      );

      // Carimbo GPS passivo (não-bloqueante) para prova de localização da despesa
      final geoStamp = await BackgroundLocationService().capturarPosicaoRapida();

      final novaDespesa = DespesaCollection()
        ..uuid = novaDespesaUuid
        ..viagemId = viagemId
        ..tipo = tipo.toUpperCase()
        ..valorTotal = valorTotal
        ..data = data
        ..local = local?.trim().isNotEmpty == true ? local!.trim() : null
        ..numeroNota = numeroNota?.trim().isNotEmpty == true ? numeroNota!.trim() : null
        ..chaveNfe = chaveNfe?.trim().isNotEmpty == true ? chaveNfe!.trim() : null
        ..cnpjFornecedor = cnpjFornecedor?.trim().isNotEmpty == true ? cnpjFornecedor!.trim() : null
        ..origemLeitura = origemLeitura?.trim().isNotEmpty == true ? origemLeitura!.trim() : 'MANUAL'
        ..latitude = geoStamp?.latitude
        ..longitude = geoStamp?.longitude
        ..precisaoGps = geoStamp?.precisao
        ..descricao = descricao?.trim().isNotEmpty == true ? descricao!.trim() : null
        ..fotoAnexoLocalPath = localFotoPath
        ..fotoTiradaNoApp = capturadaNaCamera
        ..litros = litros
        ..valorLitro = valorLitro
        ..tipoCombustivel = tipoCombustivel
        ..kmAtual = kmAtual
        ..tanqueCheio = tanqueCheio
        ..tipoRefeicao = tipoRefeicao?.trim().isNotEmpty == true ? tipoRefeicao!.trim() : null
        ..oficinaNome = oficinaNome?.trim().isNotEmpty == true ? oficinaNome!.trim() : null
        ..pracaNome = pracaNome?.trim().isNotEmpty == true ? pracaNome!.trim() : null
        ..pagoPeloMotorista = pagoPeloMotorista
        ..statusAuditoria = 'pendente'
        ..statusSincronizacao = 'criado';

      await _isar.writeTxn(() => _isar.despesaCollections.put(novaDespesa));
      await carregarDespesas(viagemId);

      _syncService.syncAll();
      return true;
    } catch (e) {
      debugPrint('[DespesaViewModel] Falha ao persistir despesa: $e');
      errorMessage = 'Falha ao salvar a despesa no armazenamento local.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Exclui uma despesa localmente (para itens não sincronizados ou com erro de validação) ou agenda exclusão no servidor
  Future<bool> excluirDespesa(DespesaCollection despesa) async {
    try {
      final isApenasLocal = despesa.statusSincronizacao == 'criado' ||
          despesa.statusSincronizacao == 'erro_validacao';

      if (despesa.fotoTiradaNoApp == true &&
          despesa.fotoAnexoLocalPath != null &&
          despesa.fotoAnexoLocalPath!.isNotEmpty) {
        try {
          final f = File(despesa.fotoAnexoLocalPath!);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      }

      await _isar.writeTxn(() async {
        if (isApenasLocal) {
          await _isar.despesaCollections.delete(despesa.id);
        } else {
          despesa.statusSincronizacao = 'deletado';
          await _isar.despesaCollections.put(despesa);
        }
      });

      if (_currentViagemId != null) {
        _despesas = await _buscarDespesasAtivas(_currentViagemId!);
        notifyListeners();
      }

      if (!isApenasLocal) {
        _syncService.syncAll();
      }
      return true;
    } catch (e) {
      debugPrint('[DespesaViewModel] Erro ao excluir despesa: $e');
      errorMessage = 'Não foi possível excluir a despesa.';
      notifyListeners();
      return false;
    }
  }

  Future<String?> _salvarArquivoComprovante(
    String despesaUuid,
    File? file, {
    bool deleteSourceIfTemp = false,
  }) async {
    if (file == null || !await file.exists()) return null;

    final appDir = await getApplicationDocumentsDirectory();
    final comprovantesDir = Directory('${appDir.path}/comprovantes');
    if (!await comprovantesDir.exists()) {
      await comprovantesDir.create(recursive: true);
    }

    final destino = '${comprovantesDir.path}/comprovante_$despesaUuid.jpg';
    final arquivoSalvo = await file.copy(destino);

    // Limpa o arquivo temporário original no cache para evitar inchaço de armazenamento (Item 4.2)
    if (deleteSourceIfTemp && file.path != arquivoSalvo.path) {
      try {
        final tempDir = await getTemporaryDirectory();
        if (file.path.startsWith(tempDir.path)) {
          await file.delete();
          debugPrint('[DespesaViewModel] Arquivo temporário da câmera excluído do cache: ${file.path}');
        }
      } catch (e) {
        debugPrint('[DespesaViewModel] Aviso ao limpar arquivo temporário: $e');
      }
    }

    return arquivoSalvo.path;
  }

  @override
  void dispose() {
    _despesasWatcherSub?.cancel();
    if (_syncListener != null) {
      _syncService.syncEventNotifier.removeListener(_syncListener!);
    }
    super.dispose();
  }
}
