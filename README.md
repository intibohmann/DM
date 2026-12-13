<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0a192f,100:64ffda&height=160&section=header&text=App%20Pet%20%F0%9F%90%BE&fontColor=ccd6f6&fontSize=44&fontAlignY=38&desc=Aplicativo%20mobile%20em%20Flutter&descAlignY=60&descSize=16" width="100%" alt="Banner App Pet"/>

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white)

</div>

## 📱 Sobre o projeto

**App Pet** é um aplicativo **mobile multiplataforma (Android e iOS)** feito com **Dart e Flutter** durante as aulas de Desenvolvimento Mobile (DM).
Ele guarda os pets cadastrados num banco **SQLite local** no próprio celular e consulta a **[API Ninjas — Animals](https://api-ninjas.com/api/animals)** para buscar informações e nomes de espécies.

## ✨ Funcionalidades

| Tela | O que faz |
|------|-----------|
| 🏠 **Menu Principal** | Acesso rápido a todas as funções |
| ➕ **Cadastrar Pet** | Formulário com nome, idade, dono, espécie e sexo. A espécie tem **busca automática** pela API |
| 📋 **Meus Pets** | Lista os pets salvos no SQLite |
| 🧮 **Calculadora de Idade** | Converte a idade do cão em “anos humanos” (× 7) |
| 📅 **Estatísticas** | Calcula quantos anos o pet tem a partir do ano de nascimento |
| 🔎 **Procurar Animais** | Pesquisa animais na API e mostra os dados retornados |

## 🧰 Tecnologias

- **Flutter / Dart** (SDK `>=3.2.3`)
- **sqflite** + **path**: banco SQLite local (tabela `pets`)
- **http**: consumo da API REST

## 📂 Estrutura

```
lib/
├── main.dart              # Rotas e tema do app
├── data/
│   ├── database.dart      # DatabaseHandler (SQLite)
│   └── endpoint.dart      # Chamadas à API Ninjas
├── models/
│   ├── pet.dart           # Modelo local do pet
│   └── animal_api.dart    # Modelo da resposta da API
├── screens/               # Telas do app
└── utils/
    └── conexao.dart       # Teste de conexão e GET/POST seguros
```

## ▶️ Como rodar

Pré-requisitos: [Flutter SDK](https://docs.flutter.dev/get-started/install) e um emulador Android/iOS ou celular conectado.

```bash
git clone -b biblioteca https://github.com/intibohmann/DM.git
cd DM
flutter create .        # gera as pastas android/ e ios/, caso não existam
flutter pub get
flutter run
```

> 💡 A busca de espécies usa a API Ninjas. Para usar a sua própria chave, troque o valor de `_apiKey` em `lib/data/endpoint.dart`.
> O `pubspec.yaml` declara o asset `assets/logo.png`: adicione uma imagem nesse caminho se ela não existir.

## 👨‍💻 Autor

Feito por **[Inti Bohmann](https://github.com/intibohmann)** — veja mais no meu [portfólio](https://intibohmann.github.io/portifolio-inti/).

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:64ffda,100:0a192f&height=100&section=footer" width="100%" alt="Rodapé"/>
