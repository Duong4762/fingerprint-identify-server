sealed class APIException implements Exception {
  APIException({this.message, this.code});
  final String? message;
  final int? code;
}

/// Default Unknown Exceptions
class UnknownEx extends APIException {
  UnknownEx({required super.message, super.code = 9999});
}

class ConnectTimeoutEx extends APIException {
  ConnectTimeoutEx();
}

class SendTimeoutEx extends APIException {
  SendTimeoutEx();
}

class ReceiveTimeoutEx extends APIException {
  ReceiveTimeoutEx();
}

class BadResponseEx extends APIException {
  BadResponseEx();
}

class ConnectionNetwork extends APIException {
  ConnectionNetwork();
}