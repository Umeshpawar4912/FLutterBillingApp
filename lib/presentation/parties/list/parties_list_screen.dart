import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../parties_list_bloc.dart';
import '../parties_list_event.dart';
import '../parties_list_state.dart';
import 'widgets/party_card.dart';
import 'widgets/party_filter_bar.dart';

class PartiesListScreen extends StatelessWidget {
  const PartiesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PartiesListBloc(
        partyRepository: context.read(),
      )..add(const PartiesListEvent.started()),
      child: const _PartiesListView(),
    );
  }
}

class _PartiesListView extends StatelessWidget {
  const _PartiesListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBackgroundColor,
        elevation: 0,
        title: Text('Parties', style: AppTextStyles.headlineMedium),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primaryColor),
            onPressed: () {
              _showSearch(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.link, color: AppColors.primaryColor),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.primaryColor),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          const PartyFilterBar(),
          Expanded(
            child: BlocBuilder<PartiesListBloc, PartiesListState>(
              builder: (context, state) {
                if (state is PartiesListStateLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is PartiesListStateFailure) {
                  return Center(child: Text(state.message));
                }
                if (state is PartiesListStateSuccess) {
                  if (state.filteredParties.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.people_outline,
                            size: 64,
                            color: AppColors.textPlaceholder,
                          ),
                          const SizedBox(height: AppTheme.spacingMD),
                          Text(
                            'No parties found',
                            style: AppTextStyles.bodyLarge,
                          ),
                          const SizedBox(height: AppTheme.spacingSM),
                          Text(
                            'Create your first party to get started',
                            style: AppTextStyles.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.all(AppTheme.spacingMD),
                    itemCount: state.filteredParties.length,
                    itemBuilder: (context, index) {
                      final party = state.filteredParties[index];
                      return PartyCard(
                        party: party,
                        onTap: () {
                          // Navigate to party details/edit
                        },
                        onSendReminder: () {
                          _sendWhatsAppReminder(party);
                        },
                      );
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          _buildFABGroup(context),
        ],
      ),
    );
  }

  void _showSearch(BuildContext context) {
    showSearch(
      context: context,
      delegate: _PartiesSearchDelegate(),
    );
  }

  void _sendWhatsAppReminder(dynamic party) {
    // TODO: Implement WhatsApp reminder functionality
    // This would use url_launcher to open WhatsApp with a pre-filled message
  }

  Widget _buildFABGroup(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        color: Colors.transparent,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.sharedLedgerBlue,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: AppTheme.fabShadow,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  onTap: () {
                    // Navigate to shared ledgers
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.book, color: AppColors.surfaceColor, size: 20),
                      SizedBox(width: AppTheme.spacingSM),
                      Text(
                        'SharedLedgers',
                        style: TextStyle(
                          color: AppColors.surfaceColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.secondaryDarkColor,
              shape: BoxShape.circle,
              boxShadow: AppTheme.fabShadow,
            ),
            child: IconButton(
              icon: const Icon(Icons.folder_upload, color: AppColors.surfaceColor),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: AppTheme.fabShadow,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  onTap: () {
                    // Navigate to create party
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: AppColors.surfaceColor, size: 20),
                      SizedBox(width: AppTheme.spacingSM),
                      Text(
                        'Create Party',
                        style: TextStyle(
                          color: AppColors.surfaceColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PartiesSearchDelegate extends SearchDelegate {
  @override
  List<String> get suggestions => [];

  @override
  Widget buildSuggestions(BuildContext context) {
    context.add(PartiesListEvent.searchQueryChanged(query));
    return const SizedBox.shrink();
  }

  @override
  Widget buildResults(BuildContext context) {
    return const SizedBox.shrink();
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      title: TextField(
        autofocus: true,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: 'Search parties...',
          hintStyle: const TextStyle(color: AppColors.textPlaceholder),
          border: InputBorder.none,
        ),
        onChanged: (value) {
          query = value;
          showSuggestions(context);
        },
      ),
    );
  }
}
