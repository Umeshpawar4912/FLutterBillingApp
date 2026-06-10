import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transaction.dart';

part 'dashboard_state.freezed.dart';

@freezed
class DashboardState with _$DashboardState {
  const factory DashboardState.initial() = _Initial;
  const factory DashboardState.loading() = _Loading;
  const factory DashboardState.success({
    required double toCollect,
    required double toPay,
    required double stockValue,
    required double thisWeekSale,
    required double totalBalance,
    required List<Transaction> recentTransactions,
  }) = _Success;
  const factory DashboardState.failure({required String message}) = _Failure;
}
