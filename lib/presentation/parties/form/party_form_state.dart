import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/party.dart';
import '../../../domain/entities/address.dart';

part 'party_form_state.freezed.dart';

enum FormStatus { initial, loading, success, failure }

@freezed
class PartyFormState with _$PartyFormState {
  const factory PartyFormState({
    required String name,
    required String contactNumber,
    required PartyType partyType,
    String? gstNumber,
    String? panNumber,
    Address? billingAddress,
    required double openingBalance,
    required BalanceType balanceType,
    required int creditPeriodDays,
    required double creditLimit,
    String? partyCategory,
    String? contactPersonName,
    String? contactPersonPhone,
    String? contactPersonEmail,
    required FormStatus status,
    String? errorMessage,
    bool showGstBanner,
    Party? autofilledData,
  }) = _PartyFormState;

  factory PartyFormState.initial() => const PartyFormState(
        name: '',
        contactNumber: '',
        partyType: PartyType.customer,
        openingBalance: 0.0,
        balanceType: BalanceType.iReceive,
        creditPeriodDays: 0,
        creditLimit: 0.0,
        status: FormStatus.initial,
        showGstBanner: true,
      );
}
