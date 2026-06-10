import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final TransactionRepository transactionRepository;

  DashboardBloc({required this.transactionRepository})
      : super(const DashboardState.initial()) {
    on<_Started>(_onStarted);
    on<_RefreshRequested>(_onRefreshRequested);
    on<_TransactionTapped>(_onTransactionTapped);
  }

  Future<void> _onStarted(_Started event, Emitter<DashboardState> emit) async {
    await _loadDashboardData(emit);
  }

  Future<void> _onRefreshRequested(
      _RefreshRequested event, Emitter<DashboardState> emit) async {
    await _loadDashboardData(emit);
  }

  Future<void> _loadDashboardData(Emitter<DashboardState> emit) async {
    emit(const DashboardState.loading());
    try {
      // TODO: Fetch actual data from repositories
      final transactions = <Transaction>[];
      
      emit(DashboardState.success(
        toCollect: 252242.0,
        toPay: 313307.0,
        stockValue: 0.0,
        thisWeekSale: 80558.0,
        totalBalance: 0.0,
        recentTransactions: transactions,
      ));
    } catch (e) {
      emit(DashboardState.failure(message: e.toString()));
    }
  }

  FutureOr<void> _onTransactionTapped(
      _TransactionTapped event, Emitter<DashboardState> emit) {
    // TODO: Navigate to transaction details
    // This would typically be handled by the presentation layer
  }
}
