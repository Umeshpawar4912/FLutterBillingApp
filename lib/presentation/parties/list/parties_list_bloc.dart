import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/party.dart';
import '../../../domain/repositories/party_repository.dart';
import 'parties_list_event.dart';
import 'parties_list_state.dart';

class PartiesListBloc extends Bloc<PartiesListEvent, PartiesListState> {
  final PartyRepository partyRepository;

  PartiesListBloc({required this.partyRepository})
      : super(const PartiesListState.initial()) {
    on<_Started>(_onStarted);
    on<_PartiesRequested>(_onPartiesRequested);
    on<_PartyCreated>(_onPartyCreated);
    on<_PartyUpdated>(_onPartyUpdated);
    on<_PartyDeleted>(_onPartyDeleted);
    on<_FilterApplied>(_onFilterApplied);
    on<_SearchQueryChanged>(_onSearchQueryChanged);
  }

  Future<void> _onStarted(_Started event, Emitter<PartiesListState> emit) async {
    await _loadParties(emit);
  }

  Future<void> _onPartiesRequested(
      _PartiesRequested event, Emitter<PartiesListState> emit) async {
    await _loadParties(emit);
  }

  Future<void> _loadParties(Emitter<PartiesListState> emit) async {
    emit(const PartiesListState.loading());
    try {
      final parties = await partyRepository.getAllParties();
      emit(PartiesListState.success(
        parties: parties,
        filteredParties: parties,
      ));
    } catch (e) {
      emit(PartiesListState.failure(message: e.toString()));
    }
  }

  FutureOr<void> _onPartyCreated(
      _PartyCreated event, Emitter<PartiesListState> emit) async {
    await _loadParties(emit);
  }

  FutureOr<void> _onPartyUpdated(
      _PartyUpdated event, Emitter<PartiesListState> emit) async {
    await _loadParties(emit);
  }

  FutureOr<void> _onPartyDeleted(
      _PartyDeleted event, Emitter<PartiesListState> emit) async {
    await _loadParties(emit);
  }

  FutureOr<void> _onFilterApplied(
      _FilterApplied event, Emitter<PartiesListState> emit) async {
    if (state is PartiesListStateSuccess) {
      final currentState = state as PartiesListStateSuccess;
      List<Party> filteredParties = currentState.parties;

      switch (event.filter) {
        case 'To Pay':
          filteredParties = currentState.parties.where((party) {
            return party.currentBalance > 0 && party.balanceType == BalanceType.iPay;
          }).toList();
          break;
        case 'To Collect':
          filteredParties = currentState.parties.where((party) {
            return party.currentBalance > 0 && party.balanceType == BalanceType.iReceive;
          }).toList();
          break;
        default:
          filteredParties = currentState.parties;
      }

      emit(currentState.copyWith(
        filter: event.filter,
        filteredParties: filteredParties,
      ));
    }
  }

  FutureOr<void> _onSearchQueryChanged(
      _SearchQueryChanged event, Emitter<PartiesListState> emit) async {
    if (state is PartiesListStateSuccess) {
      final currentState = state as PartiesListStateSuccess;
      final query = event.query.toLowerCase();
      
      List<Party> filteredParties = currentState.parties;
      if (query.isNotEmpty) {
        filteredParties = currentState.parties.where((party) {
          return party.name.toLowerCase().contains(query) ||
              party.contactNumber.contains(query);
        }).toList();
      }

      emit(currentState.copyWith(
        searchQuery: event.query,
        filteredParties: filteredParties,
      ));
    }
  }
}
