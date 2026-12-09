import 'dart:async';
import 'package:dio/dio.dart';

/// Centralized utility to ensure technical error strings never leak into user-facing UI.
class UserFriendlyError {
  static String format(dynamic error) {
    if (error == null) return 'An unexpected error occurred. Please try again.';

    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'The request timed out. Please check your network connection and try again.';
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode == 401 || statusCode == 403) {
            return 'Your session has expired. Please sign in again to continue.';
          } else if (statusCode == 404) {
            return 'The requested information could not be found.';
          } else if (statusCode != null && statusCode >= 500) {
            return 'Server issue detected. Our team is looking into it. Please try again shortly.';
          }
          final resData = error.response?.data;
          if (resData is Map && resData['message'] is String) {
            final msg = resData['message'] as String;
            if (!_isTechnicalString(msg)) return msg;
          }
          return 'Service temporarily unavailable. Please try again.';
        case DioExceptionType.cancel:
          return 'Request was cancelled.';
        case DioExceptionType.connectionError:
          return 'Unable to connect to server. Please check your internet connection.';
        default:
          return 'Network error encountered. Please check your connection and retry.';
      }
    }

    if (error is TimeoutException) {
      return 'Connection timed out. Please verify your internet access and try again.';
    }

    if (error is TypeError || error is FormatException) {
      return 'We had trouble parsing data from the server. Please try refreshing.';
    }

    final str = error.toString();
    if (_isTechnicalString(str)) {
      return 'Something went wrong while loading data. Please try again.';
    }

    // Clean up "Exception: " prefix if present
    if (str.startsWith('Exception: ')) {
      final cleaned = str.substring(11).trim();
      return _isTechnicalString(cleaned) ? 'An error occurred. Please try again.' : cleaned;
    }

    return str;
  }

  static bool _isTechnicalString(String str) {
    final lower = str.toLowerCase();
    return lower.contains('subtype') ||
        lower.contains('type cast') ||
        lower.contains('null check') ||
        lower.contains('nosuchmethod') ||
        lower.contains('requestoptions') ||
        lower.contains('receivetimeout') ||
        lower.contains('dioexception') ||
        lower.contains('sql') ||
        lower.contains('postgres') ||
        lower.contains('column') ||
        lower.contains('relation');
  }
}
