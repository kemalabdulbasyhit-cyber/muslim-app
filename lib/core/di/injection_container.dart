import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/dio_client.dart';

// Features
import '../../features/sholat/data/datasources/sholat_remote_datasource.dart';
import '../../features/sholat/data/repositories/sholat_repository_impl.dart';
import '../../features/sholat/domain/repositories/sholat_repository.dart';
import '../../features/sholat/domain/usecases/get_jadwal_sholat.dart';
import '../../features/sholat/presentation/cubit/sholat_cubit.dart';

import '../../features/quran/data/datasources/quran_remote_datasource.dart';
import '../../features/quran/data/repositories/quran_repository_impl.dart';
import '../../features/quran/domain/repositories/quran_repository.dart';
import '../../features/quran/domain/usecases/get_surah.dart';
import '../../features/quran/presentation/cubit/quran_cubit.dart';

import '../../features/doa/data/datasources/doa_remote_datasource.dart';
import '../../features/doa/data/repositories/doa_repository_impl.dart';
import '../../features/doa/domain/repositories/doa_repository.dart';
import '../../features/doa/domain/usecases/get_doa_list.dart';
import '../../features/doa/presentation/cubit/doa_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ── External ──────────────────────────────────────────────
  DioClient.instance.init();

  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  // ── Sholat ────────────────────────────────────────────────
  sl.registerLazySingleton<SholatRemoteDataSource>(
    () => SholatRemoteDataSourceImpl(dio: DioClient.instance.sholat),
  );
  sl.registerLazySingleton<SholatRepository>(
    () => SholatRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetJadwalSholat(sl()));
  sl.registerFactory(
    () => SholatCubit(getJadwalSholat: sl(), prefs: sl()),
  );

  // ── Quran ─────────────────────────────────────────────────
  sl.registerLazySingleton<QuranRemoteDataSource>(
    () => QuranRemoteDataSourceImpl(dio: DioClient.instance.quran),
  );
  sl.registerLazySingleton<QuranRepository>(
    () => QuranRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetSurahList(sl()));
  sl.registerLazySingleton(() => GetSurahDetail(sl()));
  sl.registerFactory(
    () => QuranCubit(getSurahList: sl(), getSurahDetail: sl()),
  );

  // ── Doa ───────────────────────────────────────────────────
  sl.registerLazySingleton<DoaRemoteDataSource>(
    () => DoaRemoteDataSourceImpl(dio: DioClient.instance.doa),
  );
  sl.registerLazySingleton<DoaRepository>(
    () => DoaRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetDoaList(sl()));
  sl.registerFactory(
    () => DoaCubit(getDoaList: sl()),
  );
}
