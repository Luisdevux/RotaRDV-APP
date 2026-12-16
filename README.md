<div align="center">

# 📱 RotaRDV Mobile — Diário de Bordo, Viagens & Despesas Offline-First

**Aplicativo mobile Offline-First (Flutter + Isar NoSQL) para motoristas rodoviários registrarem viagens, abastecimentos, despesas reembolsáveis e Diário de Bordo legal (Lei 13.103/2015) mesmo sem sinal de internet.**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Isar Database](https://img.shields.io/badge/Isar_Database-3.1-4051B5?style=for-the-badge&logo=databricks&logoColor=white)](https://isar.dev)
[![Android](https://img.shields.io/badge/Android-47A248?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)
[![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

![Material Design 3](https://img.shields.io/badge/Material_Design_3-757575?style=flat-square&logo=materialdesign&logoColor=white)
![Provider MVVM](https://img.shields.io/badge/State-Provider_MVVM-blue?style=flat-square)
![Dio HTTP](https://img.shields.io/badge/HTTP-Dio_5-008080?style=flat-square)

</div>

---

## 📋 Sumário

- [Sobre o Projeto](#-sobre-o-projeto)
- [Principais Funcionalidades](#-principais-funcionalidades)
- [Arquitetura Offline-First & Sincronização](#-arquitetura-offline-first--sincronização)
- [Tecnologias & Bibliotecas](#-tecnologias--bibliotecas)
- [Estrutura de Pastas](#-estrutura-de-pastas)
- [Instalação & Execução](#-instalação--execução)
- [Testes & Análise Estática](#-testes--análise-estática)
- [Ecossistema RotaRDV](#-ecossistema-rotardv)

---

## 💡 Sobre o Projeto

O **RotaRDV Mobile** foi projetado para a realidade das rodovias brasileiras, onde motoristas passam horas sem conectividade. Sob o paradigma **Offline-First**, o banco local **Isar NoSQL** (isolado por usuário) atua como fonte primária de verdade, garantindo resposta imediata na estrada enquanto o motor de sincronização (`SyncService`) reconcilia tudo em segundo plano com a API RotaRDV.

---

## ✨ Principais Funcionalidades

- 🔐 **Autenticação Dupla & Sessão Resiliente:** Login local (E-mail/Senha) e **Google Sign-In**, com renovação automática de JWT via `DioClient` (interceptor de refresh token).
- 🚛 **Gestão de Viagens Completa:**
  - Seleção de veículo dentro do pool autorizado pela transportadora (quando habilitado em `Empresa.configuracoes`).
  - Seletor de **Rotas Oficiais com Metas (`RotaMetaCollection`)** sincronizadas offline, suporte a UP/Usina intermediária, regime de carga (`C/C`, `V/C`, `V/V`, `CITY`, `OUTRO`), rotas intra-cidade válidas e adiantamento opcional.
  - Card **Meta × Real** em tempo real nos detalhes e no encerramento da viagem (média real, índice %, saldo em litros e economia estimada, isolando Arla 32).
  - Card **Acerto / Reembolso da Viagem** exibindo saldo a receber ou troco a devolver com base em adiantamento e despesas pagas do próprio bolso (ignorando despesas da empresa e reprovadas).
- ⛽ **Lançamento Inteligente de Despesas (QR Code + OCR On-Device + GPS):**
  - **Leitor Offline de QR Code & DANFE (`mobile_scanner` + `CupomFiscalParser`):** decodifica NFC-e v1/v2, SAT CF-e e código de barras 44 dígitos (validação Módulo 11) sem precisar de internet, preenchendo automaticamente chave NF-e, nº da nota, CNPJ, data e valor.
  - **OCR On-Device (`google_mlkit_text_recognition`):** extrai automaticamente estabelecimento, valor total, litros, preço/litro, combustível, data, nº da nota e categoria diretamente da foto do comprovante fiscal (100% offline).
  - Abastecimento com preço unitário em **4 casas decimais**, recálculo bidirecional (`R$/L ↔ Total`), nº da nota/cupom fiscal, tanque cheio, carimbo GPS passivo da despesa, validação de capacidade do tanque/Arla e obrigatoriedade configurável por transportadora (`exigir_numero_nota_abastecimento` e `exigir_comprovante_abastecimento`).
  - Marcação *"Paguei com meu dinheiro (solicitar reembolso)"*, data/hora editável, tipo de refeição e badges de auditoria (`Pendente`, `Aprovada`, `Reprovada` com motivo).
  - **Rascunho à prova de perda pela câmera Android (`NovaDespesaDraftManager`):** salva e restaura todos os campos preenchidos (inclusive chave NF-e e origem QR/OCR) caso o Android encerre a Activity durante a captura do comprovante.
- 🛰️ **Geolocalização em Segundo Plano para Auditoria de Rotas (`BackgroundLocationService`):**
  - Rastreamento ativo **exclusivamente durante viagens em andamento** via Android Foreground Service e iOS Background Location (`geolocator`), respeitando todos os parâmetros da empresa (`Empresa.configuracoes.rastreamento`: ativo, intervalo, distância mínima e precisão máxima).
  - Filtragem anti-ruído, armazenamento offline-first em `PontoGpsCollection`, banner de status em tempo real na viagem e encerramento automático ao finalizar a rota ou sair da conta.
- 📋 **Diário de Bordo / RDV Legal (Lei 13.103/2015):**
  - Apontamento diário offline de trabalho, folga (com cidade), atestado, férias ou manutenção: início de jornada, refeição (com alerta CLT parametrizado), pernoite, **eventos diários**, **tempo de espera (Art. 235-C)** e **ocorrências/fiscalização**.
  - **Assinatura digital manuscrita (`SignaturePadWidget`)** com exportação PNG em escala exata, confirmação de termo de veracidade e selo criptográfico **SHA-256** com trava anti-rasura no ciclo fechado.
- 🛡️ **Barreira Anti-Perda de Dados no Logout:** Impede logout silencioso quando há viagens, despesas, fotos ou apontamentos do Diário de Bordo pendentes de envio (`PerfilPendenciasModal`).

---

## 🏛️ Arquitetura Offline-First & Sincronização

1. **Banco Isar Isolado por Motorista (`LocalDatabase.openForUser`):** 5 coleções locais:
   - `ViagemCollection`
   - `DespesaCollection`
   - `RotaMetaCollection`
   - `JornadaDiariaCollection`
   - `PontoGpsCollection`
2. **Two-Phase Sync com Fatiamento Adaptativo (HTTP 413) & Pull Paginado (`SyncService` + `SyncBatchHelper`):**
   - **Push em Lotes (`<= 90 KiB`):** Envia `viagens → despesas → jornadas → pontos_gps` em ordem topológica estrita. Caso o servidor responda **HTTP 413 Payload Too Large** (> 100 KiB), o lote é fatiado recursivamente ao meio com commit atômico por lote no Isar. Em seguida, sobe fotos de comprovantes via `POST /despesas/:id/foto`.
   - **Pull Delta Paginado por Cursor:** Consome `GET /sync/pull?limit=100&cursor=...` em loop seguro até `has_more == false`, reconciliando exclusões e gravando `server_time` autoritativo somente após a última página.
   - **Auto-Sync por Conectividade:** Listener reativo via `connectivity_plus` dispara sincronização automática assim que o sinal de rede retorna.

---

## 🛠️ Tecnologias & Bibliotecas

| Categoria | Bibliotecas |
| :--- | :--- |
| **Core** | Flutter 3.x, Dart 3.11+, Provider (MVVM) |
| **Persistência Local** | `isar` + `isar_flutter_libs` + `isar_generator`, `shared_preferences`, `path_provider` |
| **Rede & Auth** | `dio` (`DioClient` com auto-refresh JWT), `firebase_core`, `firebase_auth`, `google_sign_in`, `connectivity_plus`, `app_links` |
| **Mídia, OCR, QR & GPS** | `image_picker`, `mobile_scanner` (QR/DANFE), `google_mlkit_text_recognition` (OCR offline), `geolocator` (Foreground/Background GPS), `google_fonts`, `lucide_icons_flutter`, `intl`, `mask_text_input_formatter`, `uuid` |

---

## 📁 Estrutura de Pastas

```text
tcc-despesas-mobile/
├── lib/
│   ├── main.dart
│   ├── routes.dart
│   ├── core/
│   │   ├── database/local_database.dart        # Instância Isar isolada por usuário
│   │   ├── network/dio_client.dart             # HTTP client com Bearer JWT + auto-refresh
│   │   ├── theme/                              # Material 3 Dark/Light + AppColorsExtension
│   │   ├── utils/                              # OdometerValidator, StringUtils, formatadores
│   │   └── widgets/                            # NetworkStatusBar, CustomBottomNavBar, Inputs, Cards
│   ├── models/                                 # Coleções Isar (*.dart + *.g.dart)
│   │   ├── viagem_collection.dart
│   │   ├── despesa_collection.dart
│   │   ├── rota_meta_collection.dart
│   │   └── jornada_diaria_collection.dart
│   ├── services/                               # AuthService, SyncService, StorageCleanerService, DeepLinkService
│   └── features/
│       ├── auth/                               # Login, Google Sign-In, Recuperação, AuthViewModel
│       ├── home/                               # Dashboard do motorista + HomeViewModel
│       ├── main_navigation/                    # Shell 5 abas (Início, Viagem, Histórico, Diário RDV, Perfil)
│       ├── viagem/                             # NovaViagem, EncerrarViagem, Detalhes, ViagemMetaPerformanceCard, ViagemAcertoCard
│       ├── despesas/                           # NovaDespesa, DespesasViagem, DraftManager, FormValidator, ComprovanteViewerModal
│       ├── rdv/                                # DiarioBordoPage, JornadaHelper, SignaturePadWidget
│       └── perfil/                             # Perfil, troca de tema, foto offline, PerfilPendenciasModal
└── test/                                       # Testes unitários e de widgets por feature
    ├── core/
    └── features/
        ├── despesas/
        ├── rdv/
        └── viagem/
```

---

## 🚀 Instalação & Execução

```bash
# 1. Instalar dependências
flutter pub get

# 2. Gerar código do banco Isar (quando alterar models)
dart run build_runner build --delete-conflicting-outputs

# 3. Configurar arquivo .env na raiz (baseado em .env.example)
# API_URL=http://10.0.2.2:5040

# 4. Executar em dispositivo/emulador
flutter run
```

---

## 🧪 Testes & Análise Estática

```bash
# Análise estática
flutter analyze --no-pub

# Suíte de testes unitários e de widgets
flutter test --no-pub
```

---

## 🔗 Ecossistema RotaRDV

- **API RESTful:** `tcc-despesas-api`
- **Painel Web Administrativo:** `tcc-despesas-painel`

---

## 📄 Licença

MIT — desenvolvido por **Luis Felipe Lopes**.
