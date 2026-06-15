import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/sholat_cubit.dart';

// Popular cities list with IDs from api.myquran.com
const List<Map<String, String>> _kotaList = [
  {'id': '1206', 'name': 'Depok'},
  {'id': '1301', 'name': 'Jakarta'},
  {'id': '1309', 'name': 'Bandung'},
  {'id': '1321', 'name': 'Surabaya'},
  {'id': '1401', 'name': 'Medan'},
  {'id': '1501', 'name': 'Makassar'},
  {'id': '1601', 'name': 'Palembang'},
  {'id': '1701', 'name': 'Semarang'},
  {'id': '1801', 'name': 'Yogyakarta'},
  {'id': '1901', 'name': 'Malang'},
  {'id': '2001', 'name': 'Bekasi'},
  {'id': '2101', 'name': 'Tangerang'},
  {'id': '2201', 'name': 'Bogor'},
];

class KotaPickerSheet extends StatefulWidget {
  final SholatCubit cubit;
  const KotaPickerSheet({super.key, required this.cubit});

  @override
  State<KotaPickerSheet> createState() => _KotaPickerSheetState();
}

class _KotaPickerSheetState extends State<KotaPickerSheet> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _kotaList
        .where((k) =>
            k['name']!.toLowerCase().contains(_search.toLowerCase()))
        .toList();

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.darkDivider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Pilih Kota',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Cari kota...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          const SizedBox(height: 8),
          // List
          SizedBox(
            height: 280,
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final kota = filtered[i];
                final isSelected =
                    kota['id'] == widget.cubit.savedKotaId;
                return ListTile(
                  title: Text(
                    kota['name']!,
                    style: TextStyle(
                      color: isSelected
                          ? AppTheme.primaryGreenLight
                          : AppTheme.darkText,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.normal,
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle_rounded,
                          color: AppTheme.primaryGreenLight)
                      : null,
                  onTap: () {
                    Navigator.pop(context);
                    widget.cubit.changeKota(kota['id']!, kota['name']!);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
