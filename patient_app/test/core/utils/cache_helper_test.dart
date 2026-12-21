import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/core/utils/cache_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CacheHelper', () {
    late CacheHelper cacheHelper;

    setUp(() {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      FlutterSecureStorage.setMockInitialValues(<String, String>{});
      cacheHelper = CacheHelper();
    });

    test(
      'persists, reads, removes, and clears SharedPreferences values',
      () async {
        expect(await cacheHelper.setData('locale', 'ar'), isTrue);
        expect(await cacheHelper.setData('onboardingDone', true), isTrue);
        expect(await cacheHelper.setData('retryCount', 3), isTrue);
        expect(await cacheHelper.setData('scaleFactor', 1.3), isTrue);
        expect(
          await cacheHelper.setData('recentCities', <String>['Cairo', 'Giza']),
          isTrue,
        );

        expect(await cacheHelper.getString('locale'), 'ar');
        expect(await cacheHelper.getBool('onboardingDone'), isTrue);
        expect(await cacheHelper.getInt('retryCount'), 3);
        expect(await cacheHelper.getDouble('scaleFactor'), 1.3);
        expect(await cacheHelper.getStringList('recentCities'), <String>[
          'Cairo',
          'Giza',
        ]);

        expect(await cacheHelper.setData('locale', null), isTrue);
        expect(await cacheHelper.getString('locale', defaultValue: 'en'), 'en');

        expect(await cacheHelper.removeData('retryCount'), isTrue);
        expect(await cacheHelper.getInt('retryCount'), 0);

        expect(await cacheHelper.clearAllData(), isTrue);
        expect(await cacheHelper.getBool('onboardingDone'), isFalse);
      },
    );

    test(
      'throws ArgumentError on unsupported SharedPreferences types',
      () async {
        expect(
          () => cacheHelper.setData('invalid', <String, Object>{'a': 1}),
          throwsArgumentError,
        );
      },
    );

    test(
      'persists, reads, removes, and clears FlutterSecureStorage values',
      () async {
        await cacheHelper.setSecuredString('access_token', 'jwt-token');
        expect(await cacheHelper.getSecuredString('access_token'), 'jwt-token');

        await cacheHelper.removeSecuredData('access_token');
        expect(
          await cacheHelper.getSecuredString(
            'access_token',
            defaultValue: 'none',
          ),
          'none',
        );

        await cacheHelper.setSecuredString('db_key', 'hex-key');
        await cacheHelper.clearAllSecuredData();
        expect(await cacheHelper.getSecuredString('db_key'), isEmpty);
      },
    );
  });
}
