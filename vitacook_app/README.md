# VitaCook App

Aplicación móvil de VitaCook construida con Flutter y Clean Architecture.

## Arquitectura

Este proyecto sigue los principios de **Clean Architecture** para garantizar escalabilidad, mantenibilidad y testabilidad.

### Estructura del Proyecto

```
lib/
├── config/              # Configuración de la app
│   ├── routes/          # Rutas y navegación
│   ├── theme/           # Temas y estilos
│   └── constants/       # Constantes globales
├── core/                # Funcionalidades core
│   ├── di/              # Inyección de dependencias
│   ├── error/           # Manejo de errores
│   ├── network/         # Cliente HTTP (Dio)
│   └── usecases/        # Casos de uso base
├── features/            # Características por módulo
│   ├── recipes/         # Módulo de recetas
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       └── widgets/
│   └── pantry/          # Módulo de despensa
│       └── (misma estructura que recipes)
└── shared/              # Componentes compartidos
    └── widgets/         # Widgets reutilizables
```

## Tecnologías

- **Flutter**: Framework de UI multiplataforma
- **Dio**: Cliente HTTP para peticiones a la API
- **flutter_bloc**: Gestión de estado
- **get_it**: Inyección de dependencias
- **flutter_screenutil**: Diseño responsive
- **responsive_builder**: Adaptación a diferentes tamaños de pantalla
- **go_router**: Navegación declarativa

## Diseño Responsive

La aplicación está diseñada para adaptarse dinámicamente a:
- 📱 Teléfonos móviles
- 📱 Tablets
- 🖥️ Pantallas grandes

Utilizando:
- `flutter_screenutil` para escalado proporcional
- `responsive_builder` para layouts adaptativos

## Instalación

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en modo desarrollo
flutter run

# Generar APK de producción
flutter build apk --release

# Generar iOS
flutter build ios --release
```

## Configuración

Antes de ejecutar, asegúrate de configurar la URL del backend en:
```dart
lib/config/constants/api_constants.dart
```

## Características

### Módulos Implementados

- ✅ **Recetas**: Gestión de recetas culinarias
- ✅ **Despensa**: Administración de ingredientes

### Próximas Características

- [ ] Autenticación de usuarios
- [ ] Búsqueda y filtros
- [ ] Favoritos
- [ ] Modo offline
- [ ] Notificaciones

## Testing

```bash
# Ejecutar tests
flutter test

# Ejecutar tests con cobertura
flutter test --coverage
```

## Contribución

1. Crear una rama feature
2. Implementar cambios siguiendo Clean Architecture
3. Escribir tests
4. Crear Pull Request
