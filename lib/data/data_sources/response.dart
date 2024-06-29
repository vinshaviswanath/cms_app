abstract class Responses {}

class SuccessResponse extends Responses {}

abstract class FailureResponse extends Responses {
  final String message;

  FailureResponse(this.message);
}

class AuthenticationFailure extends FailureResponse {
  AuthenticationFailure(super.message);
}

class NoInternetException extends FailureResponse {
  NoInternetException() : super("");
}

class GenericException extends FailureResponse {
  GenericException(super.message);
}
