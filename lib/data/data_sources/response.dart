abstract class Responses {}

class SuccessResponse extends Responses {}

abstract class FailureResponse extends Responses {
  final String message;

  FailureResponse(this.message);
}

class AuthenticationFailure extends FailureResponse {
  AuthenticationFailure([String message = "Authentication failed"])
      : super(message);
}

class NoInternetException extends FailureResponse {
  NoInternetException([String message = "Check your internet connection"])
      : super(message);
}

class GenericException extends FailureResponse {
  GenericException([String message = "An Error is Occured"]) : super(message);
}
