import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/sholat_cubit.dart';
import '../cubit/sholat_state.dart';
import '../widgets/kota_picker_sheet.dart';

class SholatPage extends StatefulWidget {
  const SholatPage({super.key});

  @override
  State<SholatPage> createState() => _SholatPageState();
}

class _SholatPageState extends State<SholatPage> {
  @override
  void initState() {
    super.initState();
    context.read<SholatCubit>().loadJadwal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<SholatCubit, SholatState>(
        builder: (context, state) {
          if (state is SholatLoading || state is SholatInitial) {
            return _buildShimmer();
          }
          if (state is SholatError) {
            return _buildError(context, state.message);
          }
          if (state is SholatLoaded) {
            return _buildContent(context, state);
          }
          return const SizedBox();
        },
      ),
    );
  }

  // ── Shimmer ───────────────────────────────────────────────
  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppTheme.darkCard,
      highlightColor: AppTheme.darkCardHover,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: AppTheme.darkCard,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              5,
              (_) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppTheme.darkCard,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Error ─────────────────────────────────────────────────
  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.darkCard,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.red.shade900, width: 1),
              ),
              child: Icon(Icons.wifi_off_rounded,
                  size: 48, color: Colors.red.shade400),
            ),
            const SizedBox(height: 20),
            Text(
              'Gagal Memuat Data',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: AppTheme.darkText),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppTheme.darkTextMuted),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => context.read<SholatCubit>().loadJadwal(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryGreenLight,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Content ───────────────────────────────────────────────
  Widget _buildContent(BuildContext context, SholatLoaded state) {
    final today = state.todayJadwal;
    final now = DateTime.now();
    final monthName = DateFormat('MMMM yyyy', 'id_ID').format(now);

    return CustomScrollView(
      slivers: [
        // ── Header card ──
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: _TodayCard(
              kotaName: state.kotaName,
              jadwal: today,
              monthName: monthName,
              onKotaChange: () => _showKotaPicker(context),
            ),
          ),
        ),

        // ── Section title ──
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Row(
              children: [
                const Icon(Icons.calendar_month_rounded,
                    color: AppTheme.primaryGreenLight, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Jadwal Bulan Ini',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppTheme.primaryGreenLight,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),

        // ── Monthly list ──
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final jadwal = state.jadwalList[index];
              final isToday = jadwal == today;
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: _JadwalTile(jadwal: jadwal, isToday: isToday),
              );
            },
            childCount: state.jadwalList.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  void _showKotaPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.darkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => KotaPickerSheet(
        cubit: context.read<SholatCubit>(),
      ),
    );
  }
}

// ── Today Card ────────────────────────────────────────────────
class _TodayCard extends StatelessWidget {
  final String kotaName;
  final dynamic jadwal;
  final String monthName;
  final VoidCallback onKotaChange;

  const _TodayCard({
    required this.kotaName,
    required this.jadwal,
    required this.monthName,
    required this.onKotaChange,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dayName = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(now);

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreenLight.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // kota row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded,
                        color: Colors.white70, size: 18),
                    const SizedBox(width: 4),
                    Text(kotaName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
                GestureDetector(
                  onTap: onKotaChange,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.edit_location_alt_rounded,
                            color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text('Ganti',
                            style: TextStyle(
                                color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(dayName,
                style:
                    const TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 16),
            if (jadwal != null) ...[
              const Divider(color: Colors.white24),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 8,
                childAspectRatio: 0.9,
                children: [
                  _WaktuItem('Subuh', jadwal.subuh),
                  _WaktuItem('Dzuhur', jadwal.dzuhur),
                  _WaktuItem('Ashar', jadwal.ashar),
                  _WaktuItem('Maghrib', jadwal.maghrib),
                  _WaktuItem('Isya', jadwal.isya),
                  _WaktuItem('Imsak', jadwal.imsak),
                  _WaktuItem('Terbit', jadwal.terbit),
                  _WaktuItem('Dhuha', jadwal.dhuha),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WaktuItem extends StatelessWidget {
  final String label;
  final String time;
  const _WaktuItem(this.label, this.time);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          time,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}

// ── Jadwal Tile ────────────────────────────────────────────────
class _JadwalTile extends StatelessWidget {
  final dynamic jadwal;
  final bool isToday;
  const _JadwalTile({required this.jadwal, required this.isToday});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isToday
            ? AppTheme.primaryGreen.withValues(alpha: 0.3)
            : AppTheme.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isToday
              ? AppTheme.primaryGreenLight
              : AppTheme.darkDivider,
          width: isToday ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          if (isToday)
            Container(
              width: 6,
              height: 40,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreenLight,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          Expanded(
            flex: 2,
            child: Text(
              jadwal.tanggal.split('-').last,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isToday
                    ? AppTheme.primaryGreenLight
                    : AppTheme.darkTextMuted,
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _TimeCol('Subuh', jadwal.subuh),
                _TimeCol('Dzuhur', jadwal.dzuhur),
                _TimeCol('Ashar', jadwal.ashar),
                _TimeCol('Maghrib', jadwal.maghrib),
                _TimeCol('Isya', jadwal.isya),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeCol extends StatelessWidget {
  final String label;
  final String time;
  const _TimeCol(this.label, this.time);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(time,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkText)),
        Text(label,
            style: const TextStyle(
                fontSize: 9, color: AppTheme.darkTextMuted)),
      ],
    );
  }
}
