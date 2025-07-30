sealed class WidgetState<T> {
  const WidgetState();
}

class WidgetShimmerState extends WidgetState<Never> {}

class WidgetNoDataState extends WidgetState<Never> {}

class WidgetHasDataState<T> extends WidgetState<T> {
  final T data;
  const WidgetHasDataState(this.data);
}