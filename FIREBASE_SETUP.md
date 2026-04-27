# ONPE Flutter - Guía de Configuración de Firebase

## 🔧 Configuración Inicial

### 1. Instalar Dependencias
```bash
flutter pub get
```

### 2. Configurar Variables de Entorno

#### Paso 1: Crear archivo `.env`
Copia el archivo `.env.example` a `.env`:
```bash
cp .env.example .env
```

#### Paso 2: Obtener Credenciales de Firebase

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Crea un nuevo proyecto o selecciona uno existente
3. Ve a Project Settings (⚙️ en la esquina superior izquierda)

##### Para **Web**:
- En "Your apps", selecciona la app web
- Copia los valores de la configuración Firebase

##### Para **Android**:
- Descarga el archivo `google-services.json`
- Colócalo en `android/app/`
- Copia los valores necesarios al archivo `.env`

##### Para **iOS**:
- Descarga el archivo `GoogleService-Info.plist`
- Colócalo en `ios/Runner/`
- Copia los valores necesarios al archivo `.env`

#### Paso 3: Actualizar archivo `.env`
Completa el archivo `.env` con tus credenciales:
```env
FIREBASE_PROJECT_ID=tu-proyecto-id
FIREBASE_MESSAGING_SENDER_ID=tu-messaging-sender-id
FIREBASE_DATABASE_URL=https://tu-proyecto-id.firebaseio.com
FIREBASE_STORAGE_BUCKET=tu-proyecto-id.appspot.com
FIREBASE_API_KEY_WEB=tu-api-key-web
FIREBASE_APP_ID_WEB=1:123456789:web:abc123def456
FIREBASE_AUTH_DOMAIN=tu-proyecto-id.firebaseapp.com
FIREBASE_MEASUREMENT_ID=G-XXXXXXXXXX
FIREBASE_API_KEY_ANDROID=tu-api-key-android
FIREBASE_APP_ID_ANDROID=1:123456789:android:abc123def456
FIREBASE_API_KEY_IOS=tu-api-key-ios
FIREBASE_APP_ID_IOS=1:123456789:ios:abc123def456
```

### 3. Usar Firebase en tu Aplicación

#### Acceder a Firebase Services:
```dart
import 'package:onpe_flutter/services/firebase_service.dart';

final firebaseService = FirebaseService();

// Acceder a Firestore
final db = firebaseService.firestore;

// Acceder a Authentication
final auth = firebaseService.auth;

// Acceder a Storage
final storage = firebaseService.storage;

// Verificar usuario autenticado
if (firebaseService.isAuthenticated) {
  print('Usuario: ${firebaseService.currentUser?.email}');
}
```

### 4. Configuración Específica por Plataforma

#### Android (`android/app/build.gradle`)
Asegúrate que el minSdkVersion sea al menos 21:
```gradle
android {
    compileSdkVersion 34

    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

#### iOS (`ios/Podfile`)
Descomenta la plataforma mínima:
```ruby
platform :ios, '12.0'
```

### 5. Seguridad

⚠️ **IMPORTANTE:**
- ✅ El archivo `.env` está ignido en `.gitignore`
- ✅ **Nunca** commitees el archivo `.env`
- ✅ Comparte las variables de entorno con el equipo mediante canales seguros
- ✅ Usa diferentes proyectos/credenciales para desarrollo, staging y producción

## 📦 Dependencias Agregadas

- **firebase_core**: ^2.24.2 - Core de Firebase
- **firebase_auth**: ^4.15.3 - Autenticación
- **cloud_firestore**: ^4.14.0 - Base de datos
- **firebase_storage**: ^11.6.0 - Almacenamiento
- **flutter_dotenv**: ^5.1.0 - Manejo de variables de entorno

## 🧪 Testing Local

Para desarrollo local, usa credenciales de emulador (opcional):
```bash
# Iniciar emuladores de Firebase
firebase emulators:start
```

## 🚀 Deployment

Antes de desplegar:
1. Crea variables de entorno en tu plataforma de deploymente (CI/CD)
2. Asegúrate de que las credenciales sean diferentes para producción
3. Usa Reglas de Seguridad en Firebase Console para proteger datos

## 📚 Recursos

- [Firebase Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [Flutter Dotenv Package](https://pub.dev/packages/flutter_dotenv)

## ❓ Troubleshooting

### Firebase no inicia
- Verifica que el archivo `.env` existe y tiene las credenciales correctas
- Revisa los logs: `flutter logs`

### Errores de credenciales
- Confirma que las claves API son correctas
- Verifica que el proyecto de Firebase está activo
- Comprueba que las restricciones de claves permiten tu app

### Platform específicos no funcionan
- Android: Confirma que `google-services.json` está en `android/app/`
- iOS: Confirma que `GoogleService-Info.plist` está en `ios/Runner/`
