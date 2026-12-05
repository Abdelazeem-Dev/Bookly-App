import 'package:dio/dio.dart';

abstract class Failures {}

class ServerFailures extends Failures {
  final String errorMessage;

  ServerFailures(this.errorMessage);

  factory ServerFailures.fromDioError(DioException dioError){
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      // TODO: Handle this case.
        return ServerFailures('connectionTimeout');
      case DioExceptionType.sendTimeout:
      // TODO: Handle this case.
        return ServerFailures('sendTimeout');
      case DioExceptionType.receiveTimeout:
      // TODO: Handle this case.
        return ServerFailures('receiveTimeout');
      case DioExceptionType.badCertificate:
      // TODO: Handle this case.
        return ServerFailures('badCertificate');
      case DioExceptionType.badResponse:
      // TODO: Handle this case.
        return ServerFailures.badRequest(
            dioError.response!.statusCode!, dioError.response!.data);
      case DioExceptionType.cancel:
        return ServerFailures('cancel');
        throw UnimplementedError();
      case DioExceptionType.connectionError:
      // TODO: Handle this case.
        return ServerFailures('connectionError');
      case DioExceptionType.unknown:
      // TODO: Handle this case.
        return ServerFailures('unknown');
      case DioExceptionType.transformTimeout:
      // TODO: Handle this case.
         return ServerFailures('transformTimeout');
    }
  }

  factory ServerFailures.badRequest(int statusCode, dynamic responseBody){
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailures(responseBody['error']['message']);
    } else {
      return ServerFailures('error');
    }
  }
}