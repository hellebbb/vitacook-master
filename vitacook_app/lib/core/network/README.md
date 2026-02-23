# Network Layer - VitaCook

## Configuración del Cliente HTTP

Esta carpeta contiene la configuración del cliente HTTP usando Dio con interceptores personalizados para logging y manejo de errores.

## Archivos

### `dio_client.dart`
Cliente HTTP principal que encapsula Dio con métodos convenientes para GET, POST, PUT, DELETE.

### `api_interceptor.dart`
Interceptor para logging detallado de peticiones y respuestas en consola (solo en modo debug).

**Formato de logs:**
```
╔════════════════════════════════════════════════════════════════
║ 📤 REQUEST
╠════════════════════════════════════════════════════════════════
║ Method: GET
║ URL: http://10.0.2.2:8000/api/v1/recipes/
║ Headers: {Content-Type: application/json, Accept: application/json}
╚════════════════════════════════════════════════════════════════
```

### `error_handler_interceptor.dart`
Interceptor para manejo centralizado de errores HTTP con mensajes amigables en español.

**Códigos HTTP manejados:**
- `400` - Solicitud incorrecta
- `401` - No autorizado
- `403` - Acceso denegado
- `404` - Recurso no encontrado
- `422` - Error de validación
- `429` - Demasiadas peticiones
- `500` - Error interno del servidor
- `502` - Servidor no disponible
- `503` - Servicio en mantenimiento
- `504` - Timeout del servidor

## Configuración de Variables de Entorno

### Desarrollo Local (Emulador Android)

Por defecto, en modo debug se usa `http://10.0.2.2:8000` para conectar al backend en tu máquina host.

### Usar Variable de Entorno Personalizada

Para usar una URL personalizada, ejecuta la app con:

```bash
flutter run --dart-define=API_BASE_URL=http://tu-servidor:8000
```

O para build:

```bash
flutter build apk --dart-define=API_BASE_URL=https://api.vitacook.com
```

### Producción

En modo release (sin variable de entorno), se usa `https://api.vitacook.com`.

## Uso del DioClient

```dart
// Inyectado automáticamente vía Provider
final dioClient = context.read<DioClient>();

// GET
final data = await dioClient.get('/api/v1/recipes/');

// POST
final newRecipe = await dioClient.post(
  '/api/v1/recipes/',
  data: {
    'titulo': 'Pasta Carbonara',
    'instrucciones': 'Cocinar pasta...',
    'ingredient_ids': [1, 2, 3],
  },
);

// PUT
await dioClient.put('/api/v1/recipes/1', data: {...});

// DELETE
await dioClient.delete('/api/v1/recipes/1');
```

## Manejo de Errores

Todos los errores se convierten automáticamente a excepciones personalizadas:

- `NetworkException` - Errores de red/conexión
- `ServerException` - Errores del servidor HTTP

```dart
try {
  final recipes = await dioClient.get('/api/v1/recipes/');
} on NetworkException catch (e) {
  print('Error de red: ${e.message}');
} on ServerException catch (e) {
  print('Error del servidor: ${e.message}');
}
```

## Configuración de Timeouts

Los timeouts están configurados en `ApiConstants`:

- **Connection Timeout**: 30 segundos
- **Receive Timeout**: 30 segundos

Para modificarlos, edita `lib/config/constants/api_constants.dart`.
