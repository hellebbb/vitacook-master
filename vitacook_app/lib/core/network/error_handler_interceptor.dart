import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class ErrorHandlerInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = _handleError(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: exception,
        type: err.type,
        response: err.response,
      ),
    );
  }

  Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(
          'La conexión ha tardado demasiado. Por favor, verifica tu conexión a internet.',
        );

      case DioExceptionType.badResponse:
        return _handleHttpError(error);

      case DioExceptionType.cancel:
        return NetworkException('La petición fue cancelada.');

      case DioExceptionType.connectionError:
        return NetworkException(
          'No se pudo conectar al servidor. Verifica que el backend esté corriendo.',
        );

      case DioExceptionType.badCertificate:
        return NetworkException(
          'Error de certificado SSL. La conexión no es segura.',
        );

      case DioExceptionType.unknown:
        if (error.message?.contains('SocketException') ?? false) {
          return NetworkException(
            'No se pudo conectar al servidor. Verifica tu conexión a internet.',
          );
        }
        return NetworkException(
          'Ocurrió un error inesperado: ${error.message ?? "Error desconocido"}',
        );
    }
  }

  Exception _handleHttpError(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    String message;

    switch (statusCode) {
      case 400:
        message = _extractErrorMessage(
          responseData,
          'Solicitud incorrecta. Verifica los datos enviados.',
        );
        break;

      case 401:
        message = 'No autorizado. Por favor, inicia sesión nuevamente.';
        break;

      case 403:
        message = 'Acceso denegado. No tienes permisos para esta acción.';
        break;

      case 404:
        message = _extractErrorMessage(
          responseData,
          'Recurso no encontrado. La URL solicitada no existe.',
        );
        break;

      case 422:
        message = _extractErrorMessage(
          responseData,
          'Error de validación. Verifica los datos enviados.',
        );
        break;

      case 429:
        message = 'Demasiadas peticiones. Por favor, espera un momento.';
        break;

      case 500:
        message = 'Error interno del servidor. Intenta nuevamente más tarde.';
        break;

      case 502:
        message = 'El servidor no está disponible. Intenta nuevamente.';
        break;

      case 503:
        message = 'Servicio no disponible. El servidor está en mantenimiento.';
        break;

      case 504:
        message =
            'Tiempo de espera agotado. El servidor tardó demasiado en responder.';
        break;

      default:
        message = _extractErrorMessage(
          responseData,
          'Error del servidor (código $statusCode).',
        );
    }

    return ServerException(message);
  }

  String _extractErrorMessage(dynamic responseData, String defaultMessage) {
    if (responseData == null) return defaultMessage;

    if (responseData is Map<String, dynamic>) {
      if (responseData.containsKey('message')) {
        return responseData['message'].toString();
      }
      if (responseData.containsKey('error')) {
        return responseData['error'].toString();
      }
      if (responseData.containsKey('detail')) {
        return responseData['detail'].toString();
      }
    }

    if (responseData is String) {
      return responseData;
    }

    return defaultMessage;
  }
}
