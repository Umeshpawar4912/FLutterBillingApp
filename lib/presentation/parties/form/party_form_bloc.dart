import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/party.dart';
import '../../../domain/entities/address.dart';
import '../../../domain/usecases/party/create_party.dart';
import '../../../domain/usecases/party/fetch_gst_details.dart';
import 'party_form_event.dart';
import 'party_form_state.dart';

class PartyFormBloc extends Bloc<PartyFormEvent, PartyFormState> {
  final CreatePartyUseCase createPartyUseCase;
  final FetchGstDetailsUseCase fetchGstDetailsUseCase;

  PartyFormBloc({
    required this.createPartyUseCase,
    required this.fetchGstDetailsUseCase,
  }) : super(PartyFormState.initial()) {
    on<_Started>(_onStarted);
    on<_NameChanged>(_onNameChanged);
    on<_ContactNumberChanged>(_onContactNumberChanged);
    on<_PartyTypeChanged>(_onPartyTypeChanged);
    on<_GstNumberChanged>(_onGstNumberChanged);
    on<_PanNumberChanged>(_onPanNumberChanged);
    on<_BillingAddressChanged>(_onBillingAddressChanged);
    on<_OpeningBalanceChanged>(_onOpeningBalanceChanged);
    on<_BalanceTypeChanged>(_onBalanceTypeChanged);
    on<_CreditPeriodChanged>(_onCreditPeriodChanged);
    on<_CreditLimitChanged>(_onCreditLimitChanged);
    on<_PartyCategoryChanged>(_onPartyCategoryChanged);
    on<_ContactPersonDetailsChanged>(_onContactPersonDetailsChanged);
    on<_GstAutofillRequested>(_onGstAutofillRequested);
    on<_GstAutofillSuccess>(_onGstAutofillSuccess);
    on<_GstAutofillFailure>(_onGstAutofillFailure);
    on<_SaveRequested>(_onSaveRequested);
  }

  void _onStarted(_Started event, Emitter<PartyFormState> emit) {
    // Initialize form
  }

  void _onNameChanged(_NameChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(name: event.name));
  }

  void _onContactNumberChanged(
      _ContactNumberChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(contactNumber: event.number));
  }

  void _onPartyTypeChanged(_PartyTypeChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(partyType: event.type));
  }

  void _onGstNumberChanged(_GstNumberChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(gstNumber: event.gstNumber));
  }

  void _onPanNumberChanged(_PanNumberChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(panNumber: event.panNumber));
  }

  void _onBillingAddressChanged(
      _BillingAddressChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(billingAddress: event.address));
  }

  void _onOpeningBalanceChanged(
      _OpeningBalanceChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(openingBalance: event.balance));
  }

  void _onBalanceTypeChanged(
      _BalanceTypeChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(balanceType: event.type));
  }

  void _onCreditPeriodChanged(
      _CreditPeriodChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(creditPeriodDays: event.days));
  }

  void _onCreditLimitChanged(
      _CreditLimitChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(creditLimit: event.limit));
  }

  void _onPartyCategoryChanged(
      _PartyCategoryChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(partyCategory: event.category));
  }

  void _onContactPersonDetailsChanged(
      _ContactPersonDetailsChanged event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(
      contactPersonName: event.name,
      contactPersonPhone: event.phone,
      contactPersonEmail: event.email,
    ));
  }

  Future<void> _onGstAutofillRequested(
      _GstAutofillRequested event, Emitter<PartyFormState> emit) async {
    emit(state.copyWith(status: FormStatus.loading));
    try {
      final gstDetails = await fetchGstDetailsUseCase.execute(event.gstNumber);
      
      emit(state.copyWith(
        status: FormStatus.success,
        autofilledData: gstDetails,
        name: gstDetails.name,
        panNumber: gstDetails.panNumber,
        billingAddress: gstDetails.billingAddress,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: FormStatus.failure,
        errorMessage: 'Failed to fetch GST details. Please enter manually.',
      ));
    }
  }

  void _onGstAutofillSuccess(
      _GstAutofillSuccess event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(
      status: FormStatus.success,
      autofilledData: event.autofilledData,
    ));
  }

  void _onGstAutofillFailure(
      _GstAutofillFailure event, Emitter<PartyFormState> emit) {
    emit(state.copyWith(
      status: FormStatus.failure,
      errorMessage: event.error,
    ));
  }

  Future<void> _onSaveRequested(
      _SaveRequested event, Emitter<PartyFormState> emit) async {
    // Validation
    if (state.name.isEmpty) {
      emit(state.copyWith(
        status: FormStatus.failure,
        errorMessage: 'Party name is required',
      ));
      return;
    }

    emit(state.copyWith(status: FormStatus.loading));

    try {
      final party = Party(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: state.name,
        contactNumber: state.contactNumber,
        type: state.partyType,
        gstNumber: state.gstNumber,
        panNumber: state.panNumber,
        billingAddress: state.billingAddress,
        openingBalance: state.openingBalance,
        balanceType: state.balanceType,
        creditPeriodDays: state.creditPeriodDays,
        creditLimit: state.creditLimit,
        partyCategory: state.partyCategory,
        contactPersonName: state.contactPersonName,
        contactPersonPhone: state.contactPersonPhone,
        contactPersonEmail: state.contactPersonEmail,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await createPartyUseCase.execute(party);
      emit(state.copyWith(status: FormStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: FormStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
