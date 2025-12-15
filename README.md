# 🎬 Cinemapedia - Prácticas 07 y 08

## 📋 Información del Alumno

- **Nombre:** Zamyra Cuevas Zamora
- **Matrícula:** 
- **Carrera:** Desarrollo Móvil Integral
- **Docente:** Marco Antonio Ramirez Hernandez
- **Fecha de Entrega:** 15 de diciembre de 2025

---

## 📱 Descripción del Proyecto

**Cinemapedia** es una aplicación móvil desarrollada en Flutter que permite a los usuarios explorar, buscar y obtener información detallada sobre películas utilizando la API de The Movie Database (TMDb). El proyecto implementa arquitectura limpia, gestión de estado con Riverpod, y navegación con GoRouter.

---

## 🎯 Práctica 07: Pantalla de Información de Película

### Objetivo
Implementar una pantalla de detalles que muestre información completa de cada película, incluyendo sinopsis, reparto, calificaciones y metadatos relevantes con un diseño atractivo y funcional.

### Características Implementadas

#### 1. **AppBar Expandible con Imagen de Fondo**
- `SliverAppBar` con altura expandible de 320px
- Imagen de backdrop como fondo con degradado
- Póster de la película sobrepuesto en la parte inferior
- Acciones rápidas: Favoritos y Compartir
- Título dinámico que se muestra al colapsar

```dart
SliverAppBar(
  pinned: true,
  expandedHeight: 320,
  backgroundColor: Colors.black,
  foregroundColor: Colors.white,
  actions: [
    IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
    IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
  ],
  flexibleSpace: FlexibleSpaceBar(
    background: Stack(
      // Backdrop con degradado y póster sobrepuesto
    ),
  ),
)
```

#### 2. **Tarjeta de Información Principal**
- Card elevada con diseño moderno (border radius 16px)
- Título de la película en tipografía destacada
- Chips informativos:
  - Géneros de la película
  - Calificación con icono de estrella
  - Fecha de estreno con icono de calendario
- Espaciado y diseño responsivo con `Wrap`

#### 3. **Sección de Sinopsis**
- Card independiente para mejor legibilidad
- Título de sección con estilo del tema
- Texto descriptivo formateado con el overview de TMDb
- Elevación sutil para separación visual

#### 4. **Carrusel de Reparto (Cast)**
- ListView horizontal con scroll
- Tarjetas de actores con:
  - Foto del actor (150x150px)
  - Nombre del actor en negrita
  - Nombre del personaje
  - Placeholder con icono cuando no hay foto
- Diseño elevado con border radius de 16px
- Separación consistente entre elementos

```dart
SizedBox(
  height: 230,
  child: FutureBuilder<List<Map<String, String>>>(
    future: _fetchCast(),
    builder: (context, snapshot) {
      // Renderiza carrusel horizontal de actores
    },
  ),
)
```

#### 5. **Integración con API de TMDb**
- Método `_fetchCast()` que consulta el endpoint de créditos
- Manejo de estados: loading, error, sin datos
- Mapeo de respuesta JSON a estructura de datos local
- Construcción de URLs para imágenes de perfil

### Archivos Principales

| Archivo | Descripción |
|---------|-------------|
| `lib/presentation/screens/movies/movie_screen.dart` | Pantalla principal de detalles de película |
| `lib/domain/entities/movie.dart` | Entidad de dominio para películas |
| `lib/config/constants/environment.dart` | Configuración de API keys |

### Flujo de Navegación
1. Usuario toca una película en el listado principal
2. La app navega a `/movie/{movieId}` con `GoRouter`
3. Se renderiza `MovieScreen` con los datos de la película
4. Se realiza petición a TMDb para obtener el reparto
5. La UI se actualiza con toda la información

---

## 🔍 Práctica 08: Buscador de Películas

### Objetivo
Implementar un sistema de búsqueda global que permita a los usuarios encontrar películas por título utilizando un SearchDelegate personalizado con resultados en tiempo real.

### Características Implementadas

#### 1. **SearchDelegate Personalizado**
- Clase `MovieSearchDelegate` que extiende `SearchDelegate<Movie?>`
- Barra de búsqueda integrada en el AppBar
- Campo de texto con limpieza rápida (botón X)
- Botón de retroceso para cerrar la búsqueda

```dart
class MovieSearchDelegate extends SearchDelegate<Movie?> {
  final MoviesRepository repository;
  final void Function(String)? onQuerySaved;

  MovieSearchDelegate(this.repository, {this.onQuerySaved});
  
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear)),
    ];
  }
}
```

#### 2. **Búsqueda en Tiempo Real**
- Método `buildSuggestions` y `buildResults` que consultan la API
- `FutureBuilder` para manejar estados asíncronos
- Búsqueda se activa al escribir en el campo de texto
- Indicador de carga mientras se obtienen resultados

#### 3. **Lista de Resultados Interactiva**
- ListView con tarjetas de película
- Cada resultado muestra:
  - Poster thumbnail (80x120px)
  - Título de la película (máx. 2 líneas)
  - Overview/sinopsis (máx. 2 líneas)
  - Calificación con icono de estrella
- Animación `FadeIn` con paquete `animate_do`
- Placeholder para imágenes que fallan en cargar

```dart
return ListView.builder(
  itemCount: movies.length,
  itemBuilder: (context, index) {
    final movie = movies[index];
    return InkWell(
      onTap: () {
        context.push('/movie/${movie.id}', extra: movie);
        close(context, movie);
      },
      child: // Tarjeta de película
    );
  },
)
```

#### 4. **Navegación Directa**
- Tap en resultado navega a la pantalla de detalles
- Cierra automáticamente el buscador
- Pasa el objeto `Movie` como parámetro extra
- Integración con `GoRouter` para deep linking

#### 5. **Manejo de Estados**
- **Vacío:** Muestra container vacío cuando no hay query
- **Cargando:** CircularProgressIndicator centrado
- **Sin resultados:** Mensaje "No se encontraron resultados"
- **Con datos:** Renderiza lista de películas

#### 6. **Callback de Query Guardado**
- Parámetro opcional `onQuerySaved` para guardar historial
- Se ejecuta al cerrar el delegate
- Permite implementar búsquedas recientes

### Integración en la App

El buscador se activa desde el `CustomAppBar`:

```dart
IconButton(
  onPressed: () {
    final repo = ref.read(movieRepositoryProvider);
    showSearch(
      context: context,
      delegate: MovieSearchDelegate(
        repo,
        onQuerySaved: (query) {
          // Guardar en historial
        },
      ),
    );
  },
  icon: const Icon(Icons.search),
)
```

### Archivos Principales

| Archivo | Descripción |
|---------|-------------|
| `lib/presentation/search/movie_search_delegate.dart` | Delegate de búsqueda personalizado |
| `lib/presentation/widgets/shared/custom_appbar.dart` | AppBar con botón de búsqueda |
| `lib/domain/repositories/movies_repository.dart` | Interfaz con método `searchMovies()` |
| `lib/infrastructure/datasources/moviedb_datasource.dart` | Implementación de búsqueda en TMDb |

### Flujo de Búsqueda
1. Usuario toca el icono de búsqueda en el AppBar
2. Se abre `showSearch()` con `MovieSearchDelegate`
3. Usuario escribe query en el campo de texto
4. Se ejecuta `repository.searchMovies(query)` en cada cambio
5. La API de TMDb retorna resultados coincidentes
6. Se renderizan los resultados en la lista
7. Usuario toca una película → navega a detalles

---

## 🏗️ Arquitectura del Proyecto

### Clean Architecture

```
lib/
├── domain/               # Entidades y casos de uso
│   ├── entities/
│   │   ├── movie.dart
│   │   └── tv_serie.dart
│   ├── repositories/
│   └── datasources/
├── infrastructure/       # Implementaciones concretas
│   ├── datasources/
│   │   └── moviedb_datasource.dart
│   ├── repositories/
│   └── models/
├── presentation/         # UI y lógica de presentación
│   ├── screens/
│   │   └── movies/
│   │       └── movie_screen.dart
│   ├── widgets/
│   ├── providers/        # Riverpod state management
│   └── search/
│       └── movie_search_delegate.dart
└── config/              # Configuración global
    ├── router/
    ├── theme/
    └── constants/
```

### Patrones de Diseño Utilizados
- **Repository Pattern:** Abstracción de fuentes de datos
- **Provider Pattern:** Gestión de estado con Riverpod
- **Delegate Pattern:** SearchDelegate para búsqueda
- **Builder Pattern:** FutureBuilder para estados asíncronos
- **Factory Pattern:** Mappers para convertir modelos

---

## 🛠️ Tecnologías y Paquetes

### Dependencias Principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Gestión de estado
  flutter_riverpod: ^2.x.x
  
  # Navegación
  go_router: ^13.x.x
  
  # Peticiones HTTP
  dio: ^5.x.x
  
  # Animaciones
  animate_do: ^3.x.x
  
  # Variables de entorno
  flutter_dotenv: ^5.x.x
```

### API Externa
- **The Movie Database (TMDb):** https://api.themoviedb.org/3
- **Endpoints utilizados:**
  - `/movie/{movie_id}` - Detalles de película
  - `/movie/{movie_id}/credits` - Reparto y equipo
  - `/search/movie` - Búsqueda de películas
  - `/movie/now_playing` - Películas en cartelera
  - `/movie/popular` - Películas populares
  - `/movie/top_rated` - Películas mejor valoradas

---

## 📸 Capturas de Pantalla

### Pantalla de Inicio
Muestra el listado principal de películas con carruseles y categorías.

![Pantalla de Inicio](assets/evidencias/inicio.jpeg)

### Práctica 07: Información de Película y Reparto
Pantalla de detalles con AppBar expandible, información completa de la película, sinopsis y carrusel de actores.

![Información y Actores](assets/evidencias/actores.jpeg)

### Práctica 08: Buscador de Películas
Sistema de búsqueda en tiempo real que permite encontrar películas por título con resultados instantáneos.

![Buscador](assets/evidencias/buscador.jpeg)

---

## 🚀 Instalación y Ejecución

### Prerrequisitos
- Flutter SDK 3.x o superior
- Dart 3.x o superior
- Android Studio / VS Code con extensiones de Flutter
- Cuenta en TMDb para obtener API Key

### Pasos de Instalación

1. **Clonar el repositorio**
```bash
git clone https://github.com/ZamyCuevas/Practica-07-y-08.git
cd Practica-07-y-08
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Configurar API Key**
- Crear archivo `.env` en la raíz del proyecto
- Agregar tu API Key de TMDb:
```
TMDB_API_KEY=tu_api_key_aqui
```

4. **Ejecutar la aplicación**
```bash
flutter run
```

### Comandos Útiles

```bash
# Análisis de código
flutter analyze

# Ejecutar tests
flutter test

# Generar APK
flutter build apk --release

# Ejecutar en dispositivo específico
flutter run -d <device_id>

# Hot reload durante desarrollo
Presionar 'r' en la terminal

# Hot restart
Presionar 'R' en la terminal
```

---

## 🎨 Funcionalidades Destacadas

### Experiencia de Usuario
- ✅ Navegación fluida con transiciones animadas
- ✅ Imágenes cargadas con lazy loading y placeholders
- ✅ Diseño responsivo que se adapta a diferentes tamaños
- ✅ Estados de carga visibles con indicadores
- ✅ Manejo gracioso de errores (imágenes faltantes, sin conexión)
- ✅ Scroll suave en listas y carruseles
- ✅ Búsqueda instantánea sin necesidad de botón

### Rendimiento
- ⚡ Caché de imágenes con NetworkImage
- ⚡ FutureBuilder para operaciones asíncronas eficientes
- ⚡ Scroll con Slivers para optimización de memoria
- ⚡ Lazy loading de datos al hacer scroll

---

## 📝 Aprendizajes y Conclusiones

### Práctica 07
- Implementación de layouts complejos con Slivers
- Uso de SliverAppBar para efectos visuales dinámicos
- Integración de múltiples endpoints de API
- Diseño de componentes reutilizables y modulares
- Manejo de estados asíncronos con FutureBuilder

### Práctica 08
- Creación de SearchDelegates personalizados
- Implementación de búsqueda en tiempo real
- Optimización de peticiones de red
- Mejora de UX con animaciones y transiciones
- Navegación programática con contexto

---

## 👨‍💻 Autor

**Nombre:** Zamira Cuevas Zamora
**Matrícula:** 
**Contacto:**   
**GitHub:** ZamyCuevas

---

## 📄 Licencia

Este proyecto es parte de las prácticas académicas del curso de Desarrollo Móvil Integral y está destinado únicamente para fines educativos.

---


**Última actualización:** 15 de diciembre de 2025
