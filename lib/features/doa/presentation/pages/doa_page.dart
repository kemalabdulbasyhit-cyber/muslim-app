import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/doa_cubit.dart';
import '../cubit/doa_state.dart';

class DoaPage extends StatefulWidget {
  const DoaPage({super.key});

  @override
  State<DoaPage> createState() => _DoaPageState();
}

class _DoaPageState extends State<DoaPage> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = context.read<DoaCubit>().state;
    if (state is! DoaLoaded) {
      context.read<DoaCubit>().loadDoa();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoaCubit, DoaState>(
      builder: (context, state) {
        if (state is DoaLoading || state is DoaInitial) {
          return _buildShimmer();
        }
        if (state is DoaError) {
          return _buildError(context, state.message);
        }
        if (state is DoaLoaded) {
          return _buildContent(context, state);
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppTheme.darkCard,
      highlightColor: AppTheme.darkCardHover,
      child: Column(
        children: [
          Container(
            height: 56,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.darkCard,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 8,
              itemBuilder: (_, __) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  height: 140,
                  decoration: BoxDecoration(
                    color: AppTheme.darkCard,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.sentiment_dissatisfied_rounded,
              size: 64, color: Colors.red.shade700),
          const SizedBox(height: 16),
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.darkTextMuted)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.read<DoaCubit>().loadDoa(),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Coba Lagi'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryGreenLight,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, DoaLoaded state) {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (v) => context.read<DoaCubit>().search(v),
            decoration: InputDecoration(
              hintText: 'Cari doa...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: state.query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: AppTheme.darkTextMuted),
                      onPressed: () {
                        _searchController.clear();
                        context.read<DoaCubit>().search('');
                      },
                    )
                  : null,
            ),
          ),
        ),
        // Result count
        if (state.query.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${state.filteredList.length} doa ditemukan',
                  style: const TextStyle(
                      fontSize: 12, color: AppTheme.darkTextMuted),
                ),
              ],
            ),
          ),
        // List
        Expanded(
          child: state.filteredList.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off_rounded,
                          size: 56, color: AppTheme.darkTextMuted),
                      SizedBox(height: 12),
                      Text('Doa tidak ditemukan',
                          style:
                              TextStyle(color: AppTheme.darkTextMuted)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  itemCount: state.filteredList.length,
                  itemBuilder: (_, i) =>
                      _DoaCard(doa: state.filteredList[i]),
                ),
        ),
      ],
    );
  }
}

// ── Doa Card ───────────────────────────────────────────────────
class _DoaCard extends StatefulWidget {
  final dynamic doa;
  const _DoaCard({required this.doa});

  @override
  State<_DoaCard> createState() => _DoaCardState();
}

class _DoaCardState extends State<_DoaCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.darkDivider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.auto_stories_rounded,
                        color: AppTheme.primaryGreenLight, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.doa.doa,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: AppTheme.darkTextMuted),
                  ),
                ],
              ),
            ),
          ),
          // Expandable body
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Divider(color: AppTheme.darkDivider),
                  const SizedBox(height: 12),
                  // Arab
                  Text(
                    widget.doa.ayat,
                    style: AppTheme.arabicStyle(fontSize: 20),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 12),
                  // Latin
                  Text(
                    widget.doa.latin,
                    style: AppTheme.latinStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  // Arti
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: AppTheme.primaryGreen.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      widget.doa.artinya,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.darkText,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: _expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}
