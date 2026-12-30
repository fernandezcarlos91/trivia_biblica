# Trivia Bíblica — Desafío Bíblico (20 Preguntas)

Aplicación móvil y multiplataforma de preguntas y respuestas sobre la Biblia desarrollada con **Flutter**, inspirada en el formato clásico de concursos de televisión (*¿Quién quiere ser millonario?*).

El jugador debe superar **20 preguntas progresivas** (de nivel Fácil a Experto) seleccionadas aleatoriamente en cada partida de un banco de **100 preguntas**, contando con música ambiental, efectos de sonido, animaciones de suspenso, comodines y una escala de puntos con zonas seguras hasta alcanzar los **10,000,000 Pts**.

---

## Tabla de contenidos

1. [Características principales](#características-principales)
2. [Mecánica de juego](#mecánica-de-juego)
   - [Banco de preguntas y dificultad](#banco-de-preguntas-y-dificultad)
   - [Escala de puntos y zonas seguras](#escala-de-puntos-y-zonas-seguras)
   - [Comodines](#comodines)
   - [Audio y animaciones](#audio-y-animaciones)
3. [Tecnologías y dependencias](#tecnologías-y-dependencias)
4. [Estructura del proyecto](#estructura-del-proyecto)
5. [Arquitectura del código](#arquitectura-del-código)
6. [Requisitos previos](#requisitos-previos)
7. [Instalación y ejecución](#instalación-y-ejecución)
8. [Compilación para producción](#compilación-para-producción)
9. [Cómo agregar o modificar contenido](#cómo-agregar-o-modificar-contenido)
10. [Notas técnicas y mejoras recomendadas](#notas-técnicas-y-mejoras-recomendadas)

---

## Características principales

- **100 preguntas bíblicas** divididas equitativamente en 4 niveles de dificultad (25 por nivel).
- **Partidas dinámicas sin repetición**: cada juego selecciona 20 preguntas aleatorias manteniendo una curva de dificultad progresiva.
- **Interfaz temática oscura**: fondo con degradado radial azul marino (`#101B4B` → `#020212`), acentos dorados (`Colors.amber`) y cajas hexagonales personalizadas (`MillionaireBoxClipper`).
- **2 comodines clásicos** de un solo uso por partida: **50:50** y **Votación del Público**.
- **Árbol de progreso de 20 niveles** con 2 zonas seguras (`1,000 Pts` y `32,000 Pts`) y consulta rápida desde la barra superior.
- **Experiencia audiovisual completa**: música de bienvenida, pista de suspenso en bucle, efectos de acierto/error y animaciones de parpadeo al confirmar y revelar respuestas.
- **Monetización integrada con AdMob**: soporte de banners publicitarios mediante `google_mobile_ads` (`BannerAdWidget`).
- **Soporte multiplataforma Flutter**: proyecto configurado con targets para Android, iOS, Web, macOS, Windows y Linux.

---

## Mecánica de juego

### Banco de preguntas y dificultad

El banco maestro (`masterQuestionBank` en `lib/main.dart`) contiene **100 preguntas** de opción múltiple (4 opciones: `A`, `B`, `C`, `D`). Al iniciar cada partida, `_generateRandomQuizList()` construye una secuencia única de 20 preguntas sin duplicados:

| Nivel | Dificultad | Rango de preguntas en partida | Cantidad en el banco |
| :---: | :--- | :---: | :---: |
| **1** | Fácil | Preguntas 1 a 5 | 25 |
| **2** | Medio | Preguntas 6 a 10 | 25 |
| **3** | Difícil | Preguntas 11 a 15 | 25 |
| **4** | Experto | Preguntas 16 a 20 | 25 |

### Escala de puntos y zonas seguras

Cada pregunta acertada hace avanzar al jugador por la escala definida en `scoreTree`:

| # | Puntaje | Estado | # | Puntaje | Estado |
| :-: | :--- | :--- | :-: | :--- | :--- |
| 1 | `100 Pts` | — | 11 | `64,000 Pts` | — |
| 2 | `200 Pts` | — | 12 | `125,000 Pts` | — |
| 3 | `300 Pts` | — | 13 | `250,000 Pts` | — |
| 4 | `500 Pts` | — | 14 | `500,000 Pts` | — |
| **5** | **`1,000 Pts`** | **Zona Segura 1** | 15 | `750,000 Pts` | — |
| 6 | `2,000 Pts` | — | 16 | `1,000,000 Pts` | — |
| 7 | `4,000 Pts` | — | 17 | `2,500,000 Pts` | — |
| 8 | `8,000 Pts` | — | 18 | `5,000,000 Pts` | — |
| 9 | `16,000 Pts` | — | 19 | `7,500,000 Pts` | — |
| **10** | **`32,000 Pts`** | **Zona Segura 2** | **20** | **`10,000,000 Pts`** | **Gran Premio Final** |

- Al responder correctamente las preguntas 1 a 19, se abre la pantalla **Escala de Puntos** (`ProgressTreeScreen`) indicando el progreso antes de continuar.
- Al fallar una pregunta, la partida finaliza y el jugador conserva el puntaje correspondiente a la última zona segura alcanzada (`0 Pts`, `1,000 Pts` o `32,000 Pts`).
- Al completar las 20 preguntas, se muestra el diálogo de victoria con el Gran Premio Final (`10,000,000 Pts`).

### Comodines

Disponibles en la parte superior de la pantalla de juego (un solo uso por partida):

- **50:50**: oculta aleatoriamente 2 opciones incorrectas de la pregunta actual.
- **Votación del Público**: abre un diálogo con barras de porcentaje simuladas para las opciones visibles, asignando entre **55% y 80%** a la respuesta correcta y distribuyendo el resto entre las demás opciones activas (respeta las opciones ocultas si previamente se usó el 50:50).

### Audio y animaciones

- **Flujo de respuesta**:
  1. Al tocar una opción, las interacciones se bloquean y la opción seleccionada parpadea en color naranja durante **2.5 segundos**.
  2. Se pausa la música de suspenso y se reproduce el efecto de sonido correspondiente (`correct.mp3` o `wrong.mp3`).
  3. Durante **2 segundos**, la respuesta correcta parpadea en verde; si el jugador falló, su selección se resalta en rojo mientras la correcta parpadea en verde.
- **Pistas de audio (`assets/sounds/`)**:
  - `bg_music.mp3`: música de fondo en bucle en la pantalla de bienvenida.
  - `suspense.mp3`: música de suspenso en bucle durante la partida.
  - `correct.mp3`: efecto sonoro de respuesta correcta.
  - `wrong.mp3`: efecto sonoro de respuesta incorrecta.

---

## Tecnologías y dependencias

- **Framework**: Flutter (Material Design, tema oscuro)
- **Lenguaje**: Dart (`sdk: ^3.12.2`)
- **Versión de la app**: `1.0.0+1`

| Paquete | Versión | Tipo | Uso |
| :--- | :--- | :--- | :--- |
| `flutter` | SDK | Producción | Framework principal de UI |
| `audioplayers` | `^6.0.0` | Producción | Reproducción de música de fondo, suspenso y efectos de sonido |
| `google_mobile_ads` | `^5.1.0` | Producción | Integración de banners publicitarios de Google AdMob |
| `cupertino_icons` | `^1.0.8` | Producción | Íconos estilo iOS |
| `flutter_test` | SDK | Desarrollo | Pruebas de widgets y unitarias |
| `flutter_lints` | `^6.0.0` | Desarrollo | Reglas de análisis estático recomendadas para Flutter |
| `publish` | `^1.3.6` | Desarrollo | Utilidad de publicación |

---

## Estructura del proyecto

```text
trivia_biblica/
├── lib/
│   └── main.dart                 # Código fuente completo de la aplicación (modelos, banco y pantallas)
├── assets/
│   └── sounds/
│       ├── bg_music.mp3          # Música de bienvenida
│       ├── suspense.mp3          # Música de suspenso durante el juego
│       ├── correct.mp3           # Efecto de respuesta correcta
│       └── wrong.mp3             # Efecto de respuesta incorrecta
├── test/
│   └── widget_test.dart          # Pruebas de Flutter (plantilla inicial)
├── android/                      # Configuración Android (Gradle, AdMob, firma release, Java 17)
├── ios/                          # Configuración del proyecto iOS (Runner, Info.plist)
├── web/                          # Configuración PWA / Web (index.html, manifest.json, íconos)
├── macos/                        # Soporte de escritorio macOS
├── windows/                      # Soporte de escritorio Windows
├── linux/                        # Soporte de escritorio Linux
├── pubspec.yaml                  # Metadatos, dependencias y declaración de assets
├── analysis_options.yaml         # Configuración del linter (flutter_lints)
└── README.md                     # Documentación del proyecto
```

---

## Arquitectura del código

Actualmente la aplicación está concentrada en un único archivo principal ([`lib/main.dart`](lib/main.dart)), organizado en las siguientes secciones:

| Componente | Tipo | Responsabilidad |
| :--- | :--- | :--- |
| `Question` | Modelo | Encapsula `question`, `options` (4 cadenas), `correctAnswerIndex` y `difficulty` (`1`–`4`). |
| `scoreTree` | Constante de datos | Lista ordenada con las 20 recompensas de puntaje. |
| `masterQuestionBank` | Constante de datos | Catálogo de las 100 preguntas bíblicas clasificadas por dificultad. |
| `MyApp` | `StatelessWidget` | Configura `MaterialApp`, título (`Trivia Bíblica`), tema oscuro y pantalla inicial. |
| `MillionaireBoxClipper` | `CustomClipper<Path>` | Recorta contenedores con bordes diagonales de `15 px` estilo hexágono horizontal. |
| `BannerAdWidget` | `StatefulWidget` | Carga y renderiza el banner de Google AdMob (`AdSize.banner`, altura de `50 px`). |
| `WelcomeScreen` | `StatefulWidget` | Pantalla de inicio con emblema circular, música de bienvenida en bucle y botón **JUGAR**. |
| `AnswerState` | `enum` | Estados visuales de una opción: `normal`, `selected`, `correct`, `wrong`. |
| `QuizGameScreen` | `StatefulWidget` | Núcleo del juego: selección aleatoria, comodines, temporizadores, animación de parpadeo (`TickerProviderStateMixin`), dos reproductores de audio (`_suspensePlayer`, `_sfxPlayer`), confirmación de salida y diálogo de fin de partida. |
| `ProgressTreeScreen` | `StatelessWidget` | Muestra la escala de puntos en orden invertido (`ListView.builder(reverse: true)`). Soporta modo interactivo (botón **CONTINUAR** entre preguntas) y modo de consulta (ícono de cerrar desde la `AppBar`). |

---

## Requisitos previos

- **Flutter SDK** instalado y disponible en el `PATH`.
- **Dart SDK** `^3.12.2` (incluido con una versión reciente de Flutter).
- Según la plataforma destino:
  - **Android**: Android Studio / Android SDK y **JDK 17** (`sourceCompatibility` y `targetCompatibility` configurados en Java 17).
  - **iOS / macOS**: Xcode y CocoaPods (solo en macOS).
  - **Web**: Google Chrome o navegador compatible.

Puedes verificar tu entorno ejecutando:

```bash
flutter doctor
```

---

## Instalación y ejecución

1. **Clonar o abrir el proyecto**:

   ```bash
   cd trivia_biblica
   ```

2. **Instalar dependencias**:

   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicación**:

   ```bash
   # En el dispositivo o emulador activo
   flutter run

   # O especificando una plataforma
   flutter run -d chrome
   flutter run -d macos
   ```

4. **Análisis estático y pruebas**:

   ```bash
   flutter analyze
   flutter test
   ```

---

## Compilación para producción

```bash
# Android APK
flutter build apk --release

# Android App Bundle (recomendado para Google Play)
flutter build appbundle --release

# iOS (requiere macOS y Xcode configurado)
flutter build ios --release

# Web
flutter build web --release
```

> **Nota sobre firma y AdMob en Android**:
> - `android/app/build.gradle` configura la firma de producción (`signingConfigs.release`) leyendo `android/key.properties` (ignorado en `.gitignore`) y activa ofuscación/minificación (`minifyEnabled true`).
> - Antes de publicar en Google Play, reemplaza el `applicationId` (`com.example.trivia_biblica`) por tu identificador único y sustituye los IDs de prueba de Google AdMob en `android/app/src/main/AndroidManifest.xml` (`com.google.android.gms.ads.APPLICATION_ID`) y en `BannerAdWidget` (`lib/main.dart`) por tus IDs reales de producción.

---

## Cómo agregar o modificar contenido

### Agregar nuevas preguntas

Edita `masterQuestionBank` en `lib/main.dart` añadiendo instancias de `Question` con el nivel de dificultad correspondiente (`1`: Fácil, `2`: Medio, `3`: Difícil, `4`: Experto):

```dart
Question(
  question: '¿Quién interpretó los sueños del faraón en Egipto?',
  options: ['Moisés', 'José', 'Daniel', 'Aarón'],
  correctAnswerIndex: 1, // Índice base 0 ('José')
  difficulty: 1,
),
```

### Personalizar audios

Reemplaza los archivos dentro de `assets/sounds/` manteniendo los mismos nombres (`bg_music.mp3`, `suspense.mp3`, `correct.mp3`, `wrong.mp3`). Todos los archivos en ese directorio se empaquetan automáticamente gracias a la configuración en `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/sounds/
```

---

## Notas técnicas y mejoras recomendadas

Al revisar el estado actual del proyecto, se destacan los siguientes puntos para próximas iteraciones:

1. **Actualizar pruebas (`test/widget_test.dart`)**: el archivo de pruebas actual mantiene el test por defecto del contador de Flutter. Conviene reemplazarlo por pruebas reales del flujo de bienvenida, comodines y selección de respuestas.
2. **IDs de producción de AdMob y `applicationId`**: reemplazar los IDs de prueba de Google AdMob (`ca-app-pub-3940256099942544...`) y el `applicationId` (`com.example.trivia_biblica`) antes de lanzar a producción.
3. **Limpiar archivos Gradle redundantes**: en `android/app/` coexisten `build.gradle` y `build.gradle.kts`; conviene mantener un único archivo de configuración activo para evitar confusiones en builds futuras.
4. **Refactorización modular**: dividir `lib/main.dart` en módulos (`models/`, `data/`, `screens/`, `widgets/`, `services/audio_service.dart`) y cargar las preguntas desde un archivo JSON en `assets/` facilitará el mantenimiento y el soporte multilenguaje.
5. **Funcionalidades futuras sugeridas**: control de silencio/volumen en la interfaz, persistencia local del puntaje máximo (por ejemplo con `shared_preferences`), temporizador opcional por pregunta y referencias bíblicas (cita del versículo) al revelar la respuesta.
