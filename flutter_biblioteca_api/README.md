# Flutter Biblioteca API

Aplicativo Flutter para gerenciamento de biblioteca pessoal usando a API do Google Books.

## Funcionalidades

- Buscar livros usando a API do Google Books
- Adicionar livros aos favoritos
- Visualizar detalhes de livros
- Sistema de logs de ações (adicionar/remover livros)
- Interface responsiva para desktop, mobile e **web**
- Suporte multiplataforma (Windows, Linux, macOS, Android, iOS, Web)

## Requisitos

- Flutter 3.38.4 ou superior
- Dart 3.10.3 ou superior
- PHP 7.0+ (para o servidor de logs)

## Como Executar

### 1. Instalar Dependências

```bash
cd flutter_biblioteca_api
flutter pub get
```

### 2. Atualizar IP do Servidor (Opcional)

Se você vai executar o aplicativo em um dispositivo móvel (Android/iOS) que precisa se conectar ao servidor PHP no seu computador, execute o script para atualizar automaticamente o IP:

**Windows:**
```powershell
powershell -ExecutionPolicy Bypass -File ..\update_server_ip.ps1
```

**Linux/macOS:**
```bash
bash ../update_server_ip.sh
```

Este script detecta automaticamente o IP da sua máquina e atualiza as URLs no arquivo `end_points.dart`.

### 3. Iniciar o Servidor PHP (para logs)

O aplicativo usa um servidor PHP local para armazenar logs. **Para suporte web, o servidor deve estar acessível em todas as interfaces:**

```bash
cd ../apiflutter
php -S 0.0.0.0:8080
```

O servidor ficará rodando em `http://0.0.0.0:8080` (acessível via `http://127.0.0.1:8080` ou pelo IP da máquina). Mantenha este terminal aberto.

**Para parar o servidor PHP:**
- Pressione `Ctrl+C` no terminal onde o servidor está rodando, ou
- Execute: `pkill -f "php -S"` (Linux/macOS) ou `taskkill /F /FI "WINDOWTITLE eq php*"` (Windows)

### 4. Executar o Aplicativo Flutter

Em outro terminal:

```bash
cd flutter_biblioteca_api
flutter run -d linux
```

Para outros dispositivos:
- `flutter run -d chrome` - Para web
- `flutter run -d windows` - Para Windows
- `flutter run -d android` - Para Android
- `flutter run` - Para selecionar um dispositivo

## Suporte Web

O aplicativo foi otimizado para funcionar na web com as seguintes modificações:

### Armazenamento de Dados
- **Plataformas nativas** (Android, iOS, Desktop): Usa SQLite para armazenar favoritos
- **Web**: Usa SharedPreferences (localStorage do navegador) para armazenar favoritos

### CORS (Cross-Origin Resource Sharing)
Os arquivos PHP incluem headers CORS para permitir requisições do Flutter Web:
- `Access-Control-Allow-Origin: *`
- `Access-Control-Allow-Methods: GET, POST, OPTIONS`
- `Access-Control-Allow-Headers: Content-Type`

### Imagens
As URLs de imagens do Google Books são automaticamente convertidas de HTTP para HTTPS para evitar problemas de conteúdo misto em navegadores.

### Limitações na Web
- `HttpOverrides` não funciona na web (usado apenas em plataformas nativas)
- O servidor PHP deve estar acessível em `http://127.0.0.1:8080` (não use `localhost`)

## Testes

### Executar todos os testes

```bash
flutter test
```

### Executar testes específicos

```bash
# Testes unitários
flutter test test/unit/

# Testes de widget
flutter test test/widget/

# Testes de integração
flutter test integration_test/
```

## Estrutura do Projeto

```
lib/
├── main.dart                 # Ponto de entrada do aplicativo
├── about/                    # Tela sobre o app
├── book/                     # Funcionalidades de livros
│   ├── add_ui.dart          # Tela de busca e adição
│   ├── book_list_ui.dart    # Lista de favoritos
│   ├── book_ui.dart         # Detalhes do livro
│   ├── book_model.dart      # Modelo de dados
│   └── favorite.dart        # Modelo de favoritos
├── conexao/                  # Camada de dados
│   ├── database.dart        # SQLite (nativo) e SharedPreferences (web)
│   └── end_points.dart      # APIs
└── log/                      # Sistema de logs
    ├── log_ui.dart          # Interface de logs
    └── log_model.dart       # Modelo de logs

test/                         # Testes unitários e de widget
integration_test/            # Testes de integração

apiflutter/                   # Servidor PHP (fora do projeto Flutter)
├── list.php                 # Endpoint para listar logs (com CORS)
├── log.php                  # Endpoint para registrar logs (com CORS)
└── logs.txt                 # Arquivo de armazenamento de logs
```

## APIs Utilizadas

- **Google Books API v1** - Busca de livros (https://www.googleapis.com/books/v1/volumes)
- **Servidor PHP Local** - Armazenamento de logs (http://127.0.0.1:8080)

## Banco de Dados

### Plataformas Nativas (Android, iOS, Desktop)
O aplicativo usa **SQLite** (via sqflite) para armazenar os livros favoritos localmente. O banco é inicializado automaticamente na primeira execução.

### Web
O aplicativo usa **SharedPreferences** (localStorage) para armazenar os livros favoritos no navegador. Os dados são persistidos entre sessões.

## Dependências Principais

- `http` - Requisições HTTP
- `sqflite` - Banco de dados SQLite (plataformas nativas)
- `sqflite_common_ffi` - Suporte SQLite para desktop
- `shared_preferences` - Armazenamento local (web e nativo)
- `connectivity_plus` - Verificação de conectividade
- `path_provider` - Acesso a diretórios do sistema

## Problemas Conhecidos

- O servidor PHP precisa estar rodando para que a funcionalidade de logs funcione
- A API do Google Books tem limite de 100 requisições por dia sem API key
- **Web**: O servidor PHP deve usar `0.0.0.0:8080` em vez de `localhost:8080` para permitir acesso do navegador
- **Web**: Certificados SSL auto-assinados podem causar problemas (use HTTP para desenvolvimento local)

## Desenvolvimento

### Hot Reload

Durante o desenvolvimento, use `r` para hot reload após fazer alterações no código.

### Debug

Para habilitar logs de debug, verifique a saída do console enquanto o app está rodando.

