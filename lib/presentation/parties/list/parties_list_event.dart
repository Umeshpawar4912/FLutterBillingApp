import 'package:freezed_annotation/freezed_annotation.dart';

part 'parties_list_event.freezed.dart';

@freezed
class PartiesListEvent with _$PartiesListEvent {
  const factory PartiesListEvent.started() = _Started;
  const factory PartiesListEvent.partiesRequested() = _PartiesRequested;
  const factory PartiesListEvent.partyCreated(String partyId) = _PartyCreated;
  const factory PartiesListEvent.partyUpdated(String partyId) = _PartyUpdated;
  const factory PartiesListEvent.partyDeleted(String partyId) = _PartyDeleted;
  const factory PartiesListEvent.filterApplied(String filter) = _FilterApplied;
  const factory PartiesListEvent.searchQueryChanged(String query) = _SearchQueryChanged;
}
