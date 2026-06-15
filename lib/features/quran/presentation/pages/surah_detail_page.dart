import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/quran_cubit.dart';
import '../cubit/quran_state.dart';

class SurahDetailPage extends StatefulWidget {
  final int nomor;
  const SurahDetailPage({super.key, required this.nomor});

  @override
  State<SurahDetailPage> createState() => _SurahDetailPageState();
}

class _SurahDetailPageState extends State<SurahDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<QuranCubit>().loadSurahDetail(widget.nomor);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<QuranCubit, QuranState>(
        builder: (context, state) {
          if (state is SurahDetailLoading || state is QuranLoading) {
            return _buildShimmer();
          }
          if (state is QuranError) {
            return _buildError(context, state.message);
          }
          if (state is SurahDetailLoaded) {
            return _buildDetail(context, state);
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppTheme.darkCard,
      highlightColor: AppTheme.darkCardHover,
      child: Column(
        children: [
          Container(
              height: 180,
              color: AppTheme.darkCard,
              margin: const EdgeInsets.only(bottom: 16)),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 10,
              itemBuilder: (_, __) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                        color: AppTheme.darkCard,
                        borderRadius: BorderRadius.circular(16))),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String msg) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline_rounded,
              size: 56, color: Colors.red),
          const SizedBox(height: 12),
          Text(msg,
              style: const TextStyle(color: AppTheme.darkTextMuted)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () =>
                context.read<QuranCubit>().loadSurahDetail(widget.nomor),
            child: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetail(BuildContext context, SurahDetailLoaded state) {
    final surah = state.detail.surah;
    final ayatList = state.detail.ayat;

    return CustomScrollView(
      slivers: [
        // ── App Bar ──
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: AppTheme.darkSurface,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D3B14), Color(0xFF1B5E20), Color(0xFF2E7D32)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),
                  Text(
                    surah.nama,
                    style: AppTheme.arabicStyle(
                        fontSize: 36, color: Colors.white),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    surah.namaLatin,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${surah.arti} • ${surah.tempatTurun} • ${surah.jumlahAyat} Ayat',
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ── Basmallah ── (except Al-Fatihah #1 and At-Taubah #9)
        if (surah.nomor != 9)
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: AppTheme.darkCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.darkDivider),
              ),
              child: Center(
                child: Text(
                  'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                  style: GoogleFonts.amiri(
                    fontSize: 22,
                    color: AppTheme.accentGold,
                    height: 2,
                  ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),

        // ── Ayat list ──
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final ayat = ayatList[index];
              return _AyatCard(ayat: ayat);
            },
            childCount: ayatList.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}

// ── Ayat Card ──────────────────────────────────────────────────
class _AyatCard extends StatelessWidget {
  final dynamic ayat;
  const _AyatCard({required this.ayat});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.darkDivider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Nomor header
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF111F14),
              borderRadius:
                  BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${ayat.nomorAyat}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          // Arab text
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              ayat.teksArab,
              style: AppTheme.arabicStyle(fontSize: 22),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
            ),
          ),
          // Latin
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              ayat.teksLatin,
              style: AppTheme.latinStyle(fontSize: 13),
            ),
          ),
          // Terjemahan
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Text(
              ayat.teksIndonesia,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.darkText,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
