enum DetailsStatus { initial, success, error }

class DetailsState {
  final DetailsStatus status;
  final String? errorMessage;

  const DetailsState({this.status = DetailsStatus.initial, this.errorMessage});

  DetailsState copyWith({DetailsStatus? status, String? errorMessage}) {
    return DetailsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
