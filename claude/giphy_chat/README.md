# GiphyChat 🎭

App de chat con GIFs usando la API de Giphy. Arquitectura DDD.

## Estructura del proyecto (DDD)

```
lib/
├── config/
│   └── theme/              # Tema de la app
├── domain/                 # Capa de dominio (reglas de negocio)
│   ├── entities/           # Message, GifItem
│   ├── datasources/        # Contratos abstractos
│   └── repositories/       # Contratos abstractos
├── infrastructure/         # Implementaciones concretas
│   ├── models/             # GifItemModel (extiende entidades)
│   ├── datasources/        # Llama a la API de Giphy
│   └── repositories/       # Conecta datasource con dominio
└── presentation/           # UI
    ├── providers/          # ChatProvider (estado)
    ├── screens/            # ChatScreen
    └── widgets/chat/       # Burbujas, GifPicker
```

## Cómo configurar

### 1. Obtener API Key de Giphy (gratis)

1. Ve a https://developers.giphy.com
2. Crea una cuenta gratuita
3. Ve a "Create an App" → elige **API**
4. Copia tu **API Key**

### 2. Pegar la API Key

Abre `lib/infrastructure/datasources/giphy_datasource_impl.dart` y reemplaza:

```dart
static const String _apiKey = 'TU_API_KEY_AQUI';
```

### 3. Instalar dependencias

```bash
flutter pub get
```

### 4. Correr la app

```bash
flutter run
```

## Funcionalidades

- 💬 Chat estilo WhatsApp (tema oscuro)
- 🎭 Selector de GIFs con trending y búsqueda
- 🤖 El bot responde automáticamente con GIFs trending
- 📐 Arquitectura DDD completa

## Subir a GitHub

```bash
git init
git add .
git commit -m "feat: GiphyChat con arquitectura DDD"
git remote add origin https://github.com/TU_USUARIO/giphy_chat.git
git push -u origin main
```
