import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/party.dart';

part 'party_form_event.freezed.dart';

@freezed
class PartyFormEvent with _$PartyFormEvent {
  const factory PartyFormEvent.started() = _Started;
  const factory PartyFormEvent.nameChanged(String name) = _NameChanged;
  const factory PartyFormEvent.contactNumberChanged(String number) = _ContactNumberChanged;
  const factory PartyFormEvent.partyTypeChanged(PartyType type) = _PartyTypeChanged;
  const factory PartyFormEvent.gstNumberChanged(String gstNumber) = _GstNumberChanged;
  const factory PartyFormEvent.panNumberChanged(String panNumber) = _PanNumberChanged;
  const factory PartyFormEvent.billingAddressChanged(Address? address) = _BillingAddressChanged;
  const factory PartyFormEvent.openingBalanceChanged(double balance) = _OpeningBalanceChanged;
  const factory PartyFormEvent.balanceTypeChanged(BalanceType type) = _BalanceTypeChanged;
  const factory PartyFormEvent.creditPeriodChanged(int days) = _CreditPeriodChanged;
  const factory PartyFormEvent.creditLimitChanged(double limit) = _CreditLimitChanged;
  const factory PartyFormEvent.partyCategoryChanged(String category) = _PartyCategoryChanged;
  const factory PartyFormEvent.contactPersonDetailsChanged({
    String? name,
    String? phone,
    String? email,
  }) = _ContactPersonDetailsChanged;
  const factory PartyFormEvent.gstAutofillRequested(String gstNumber) = _GstAutofillRequested;
  const factory PartyFormEvent.gstAutofillSuccess(Party autofilledData) = _GstAutofillSuccess;
  const factory PartyFormEvent.gstAutofillFailure(String error) = _GstAutofillFailure;
  const factory PartyFormEvent.saveRequested() = _SaveRequested;
  const factory PartyFormEvent.saveSuccess() = _SaveSuccess;
  const factory PartyFormEvent.saveFailure(String error) = _SaveFailure;
}
