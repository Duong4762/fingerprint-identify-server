sealed class APIState<T> {
  const APIState();
}

class APISuccessState<T> extends APIState<T> {
  final T data;
  const APISuccessState(this.data);
}

class APIOtpState<T> extends APIState<T> {}

class APIErrorState<T> extends APIState<T> {
  final String message;
  const APIErrorState(this.message);
}
class APIVerifyOtpSuccess<T> extends APISuccessState<T> {
  const APIVerifyOtpSuccess(T data) : super(data);
}

class APIResendOtpSuccess<T> extends APISuccessState<T> {
  const APIResendOtpSuccess(T data) : super(data);
}

