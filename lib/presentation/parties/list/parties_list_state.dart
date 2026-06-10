import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/party.dart';

part 'parties_list_state.freezed.dart';

@freezed
class PartiesListState with _$PartiesListState {
  const factory PartiesListState.initial() = _Initial;
  const factory PartiesListState.loading() = _Loading;
  const factory PartiesListState.success({
    required List<Party> parties,
    required List<Party> filteredParties,
    String? filter,
    String? searchQuery,
  }) = _Success;
  const factory PartiesListState.failure({required String message}) = _Failure;
}
