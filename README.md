# To Do List App 📱

Aplicativo To Do List feito em Flutter.

## Pre-requisitos 📐

| Tecnologia | Versão recomendada | Guia de instalação                                                    |
| ---------- | ------------------ | --------------------------------------------------------------------- |
| Flutter    | v3.35.6            | [Flutter Official Docs](https://flutter.dev/docs/get-started/install) |
| Dart       | v3.9.2             | Instalado automaticamente com o Flutter                               |

## Vamos começar 🚀

Rode os comandos abaixo.

- `flutter pub get` para instalar as dependências.

- `flutter pub run build_runner build --delete-conflicting-outputs` para gerar os mock files.

- `flutter test` para rodar os testes (Opcional, apenas se quiser rodar os testes).

- `flutter run` com um dispositivo conectado, para rodar o projeto, esse passo também pode ser feito a partir do VSCode, ou outra IDE.

## Telas do app

## <img src="/assets/screenshots/home.PNG?raw=true" alt="ToDo" height="600" />

<p>


  <img src="/assets/screenshots/splash.gif?raw=true" alt="Home" width="200" height="400" />

  <img src="/assets/screenshots/new-task.gif?raw=true" alt="Home" width="200" height="400" />

  <img src="/assets/screenshots/remove-task.gif?raw=true" alt="Home" width="200" height="400" />

  <img src="/assets/screenshots/mark-and-unmark.gif?raw=true" alt="Home" width="200" height="400" />

  <img src="/assets/screenshots/filter.gif?raw=true" alt="Home" width="200" height="400" />
</p>

## Estrutura de pastas do projeto

O aplicativo segue os padrões da Clean Architecture.

A Aplicação é dividida em camadas, onde cada camada contem uma responsabilidade.

Temos uma pasta Core onde ficam arquivos de uso geral da aplicação e em seguida uma pasta para cada camada.

Na camada Data ficam os **datasources**, **models** e as implementações dos repositórios.

Na camada Domain ficam as **entities**, os **usecases** e as as interfaces dos repositórios.

Na camada Presentation fica a parte das interfaces das **telas**, onde pra cada tela ou módulo tem uma pasta e cada uma dessas sendo dividida em **bloc**, **pages** e **widgets**.

### Core

Contém elementos compartilhados entre todas as camadas:

#### di – Configuração de injeção de dependências.

#### enums – Enums da para representar tipos de dados simples da aplicação.

#### helpers – Classes auxiliares encapsulando métodos de algum outro serviço.

#### logger – Auxiliar que implementa métodos para exibição de mensagens estruturadas de log.

#### theme – Cores e estilos de texto padrão.

#### usecases – Classe base que define a estrutura de um caso de uso.

#### widgets – Componentes reutilizáveis em diferentes telas (botões, diálogos etc).

### Data

Gerencia o acesso e a transformação dos dados:

#### datasource – Fontes de dados (APIs, banco local, arquivos etc).

#### models – Representações das entidades, com conversões fromJson e toJson.

#### repository – Implementações concretas dos repositórios, que conectam os data sources ao domínio.

### Domain

Define as regras e estruturas de negócio da aplicação:

#### usecases – Casos de uso que representam ações e fluxos do sistema.

#### entities – Entidades puras com apenas atributos.

#### repositories – Interfaces que definem como os dados devem ser acessados ou manipulados.

### Presentation

Responsável pela camada visual e interação do usuário:

#### bloc – Gerencia o estado e a lógica de negócios da interface.

#### pages – Telas da aplicação, geralmente organizadas por feature.

#### widgets – Componentes visuais reutilizáveis dentro das páginas.
