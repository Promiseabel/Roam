# Build, Deploy & Testing Reference

Load when: build configuration, code signing, app store submission, CI/CD, testing strategy, crash reporting, analytics, A/B testing, feature flags, or release management.

---

## BUILD CONFIGURATION

### iOS Code Signing
```
Certificate types:
  Development  → local testing on physical devices
  Distribution → App Store / TestFlight

Provisioning Profiles:
  Development   → team devices (up to 100)
  Ad Hoc        → named device distribution (beta)
  App Store     → production distribution
  Enterprise    → internal distribution only

Required setup:
  1. Apple Developer account (individual $99/yr, org $99/yr)
  2. Xcode → Signing & Capabilities → Automatic signing (recommended)
  3. Bundle Identifier: com.yourcompany.appname
  4. Entitlements file for capabilities (push, iCloud, etc.)
```

### Android Keystore
```bash
# Generate release keystore (do this ONCE — losing it = unable to update app)
keytool -genkey -v \
  -keystore ~/keystores/app-release.keystore \
  -alias app-key-alias \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000

# Store securely — never commit to git
# Add to .gitignore: *.keystore, *.jks, key.properties
```

```gradle
// android/app/build.gradle
android {
  signingConfigs {
    release {
      storeFile file(System.getenv('KEYSTORE_PATH') ?: 'release.keystore')
      storePassword System.getenv('KEYSTORE_PASSWORD')
      keyAlias System.getenv('KEY_ALIAS')
      keyPassword System.getenv('KEY_PASSWORD')
    }
  }
  buildTypes {
    release {
      signingConfig signingConfigs.release
      minifyEnabled true
      shrinkResources true
      proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
    }
  }
}
```

### Build Flavors (Environment Config)
```dart
// Flutter: flavor-based config
enum AppFlavor { dev, staging, prod }

class AppConfig {
  static late AppFlavor flavor;
  static late String apiBaseUrl;
  static late String sentryDsn;
  
  static void initialize(AppFlavor f) {
    flavor = f;
    apiBaseUrl = switch (f) {
      AppFlavor.dev     => 'https://dev-api.yourapp.com',
      AppFlavor.staging => 'https://staging-api.yourapp.com',
      AppFlavor.prod    => 'https://api.yourapp.com',
    };
  }
}

// launch with: flutter run --flavor prod --dart-define=FLAVOR=prod
```

### App Size Optimization
```yaml
# Flutter: android/app/build.gradle
android {
  bundle {
    language { enableSplit = true }
    density { enableSplit = true }
    abi { enableSplit = true }
  }
}
```

```bash
# Check Flutter app size breakdown
flutter build apk --analyze-size
flutter build ios --analyze-size
# Target: < 50MB initial download (after app thinning)

# Android App Bundle (AAB) for Play Store — Play does the splitting
flutter build appbundle --release
```

---

## CI/CD WITH FASTLANE

### Fastfile Structure
```ruby
# fastlane/Fastfile

platform :ios do
  desc "Run tests"
  lane :test do
    run_tests(scheme: "YourApp")
  end

  desc "Build and upload to TestFlight"
  lane :beta do
    increment_build_number
    build_app(
      scheme: "YourApp",
      export_method: "app-store",
      configuration: "Release"
    )
    upload_to_testflight(skip_waiting_for_build_processing: true)
  end

  desc "Submit to App Store"
  lane :release do
    capture_screenshots
    build_app(scheme: "YourApp")
    upload_to_app_store(
      submit_for_review: true,
      automatic_release: false,
      force: true
    )
  end
end

platform :android do
  desc "Build and upload to Play Store (internal track)"
  lane :beta do
    gradle(task: "bundle", build_type: "Release")
    upload_to_play_store(track: "internal")
  end
end
```

### GitHub Actions — Flutter
```yaml
# .github/workflows/build.yml
name: Build & Test

on:
  push:
    branches: [main, develop]
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.16.0'
          channel: 'stable'
      - run: flutter pub get
      - run: flutter test --coverage
      - run: flutter analyze

  build-ios:
    runs-on: macos-latest
    needs: test
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - uses: apple-actions/import-codesign-certs@v1
        with:
          p12-file-base64: ${{ secrets.CERTIFICATES_P12 }}
          p12-password: ${{ secrets.CERTIFICATES_P12_PASSWORD }}
      - run: flutter build ios --release --no-codesign
      - run: bundle exec fastlane beta
        env:
          MATCH_PASSWORD: ${{ secrets.MATCH_PASSWORD }}
          APP_STORE_CONNECT_API_KEY: ${{ secrets.ASC_API_KEY }}

  build-android:
    runs-on: ubuntu-latest
    needs: test
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: |
          echo ${{ secrets.KEYSTORE_BASE64 }} | base64 --decode > android/app/release.keystore
          flutter build appbundle --release
        env:
          KEYSTORE_PASSWORD: ${{ secrets.KEYSTORE_PASSWORD }}
          KEY_ALIAS: ${{ secrets.KEY_ALIAS }}
          KEY_PASSWORD: ${{ secrets.KEY_PASSWORD }}
      - run: bundle exec fastlane android beta
```

---

## TESTING STRATEGY

### Testing Pyramid
```
                    ┌─────┐
                    │ E2E │  UI tests on real devices (few, expensive)
                   ┌───────┐
                   │  Int  │  Integration tests (native module + API)
                 ┌───────────┐
                 │   Unit    │  Business logic, models, utils (many, fast)
                 └───────────┘
```

### Flutter Unit Tests
```dart
// test/features/auth/auth_service_test.dart
void main() {
  group('AuthService', () {
    late AuthService sut;
    late MockUserRepository mockRepo;
    
    setUp(() {
      mockRepo = MockUserRepository();
      sut = AuthService(repository: mockRepo);
    });

    test('login with valid credentials returns user', () async {
      when(mockRepo.login(any, any))
        .thenAnswer((_) async => User(id: '123', name: 'Test'));
      
      final result = await sut.login('test@test.com', 'password');
      
      expect(result, isA<User>());
      expect(result.id, '123');
    });

    test('login with invalid credentials throws AuthException', () async {
      when(mockRepo.login(any, any)).thenThrow(AuthException('invalid'));
      
      expect(
        () => sut.login('bad@test.com', 'wrong'),
        throwsA(isA<AuthException>()),
      );
    });
  });
}
```

### Flutter Widget Tests
```dart
testWidgets('UserCard shows name and avatar', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: UserCard(user: User(id: '1', name: 'Alice', avatarUrl: null)),
    ),
  );
  
  expect(find.text('Alice'), findsOneWidget);
  expect(find.byType(CircleAvatar), findsOneWidget);
});
```

### Flutter Integration Tests
```dart
// integration_test/app_test.dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  testWidgets('Full login flow', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    
    await tester.tap(find.byKey(Key('email-field')));
    await tester.enterText(find.byKey(Key('email-field')), 'test@test.com');
    await tester.tap(find.byKey(Key('password-field')));
    await tester.enterText(find.byKey(Key('password-field')), 'password');
    await tester.tap(find.byKey(Key('login-button')));
    await tester.pumpAndSettle();
    
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
```

### Performance Profiling
```bash
# Flutter performance profiling
flutter run --profile  # Profile mode (no debug overhead)
# Then use Flutter DevTools → Performance tab

# Check for jank (frame drops)
flutter run --trace-skia
# Look for frames > 16ms (60fps budget)

# Memory profiling
# Flutter DevTools → Memory tab
# Look for: leaks, retained objects, unusual growth

# React Native
# Flipper → Performance monitor → JS FPS + UI FPS
# Must maintain 60 FPS during scroll
```

### Device Testing Matrix
```
iOS minimum: iOS 16+ (covers 95%+ of active devices as of 2025)
Android minimum: API 26 / Android 8.0 (covers 95%+)

Physical devices to test:
  iPhone SE 3rd gen (smallest supported: 375pt × 667pt)
  iPhone 15 Pro (Dynamic Island)
  iPhone 15 Pro Max (largest phone: 430pt × 932pt)
  iPad (if supporting iPad)
  
  Android: mid-range (Pixel 6a), flagship (Pixel 8 Pro), Samsung Galaxy

Simulators/Emulators:
  Always test at iPhone SE size (375pt) — minimum supported width
  Test Android at 360dp — common mid-range width
```

---

## CRASH REPORTING

### Firebase Crashlytics Setup (Flutter)
```yaml
# pubspec.yaml
dependencies:
  firebase_crashlytics: ^3.0.0
```

```dart
// main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  
  // Catch Flutter framework errors
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  
  // Catch Dart async errors
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  
  runApp(MyApp());
}

// Custom crash reporting
try {
  await riskyOperation();
} catch (e, stack) {
  FirebaseCrashlytics.instance.recordError(e, stack);
}

// Non-fatal logging
FirebaseCrashlytics.instance.log('User reached checkout step 2');
```

### Crash Rate Monitoring
```
Target: < 0.1% crash-free sessions (Firebase dashboard)
Alert threshold: > 0.5% → immediate investigation
Monitor: crash-free users %, crash counts by OS version, device model
```

---

## ANALYTICS

### Firebase Analytics (Flutter)
```dart
final analytics = FirebaseAnalytics.instance

// Screen tracking
analytics.logScreenView(
  screenName: 'UserProfile',
  screenClass: 'ProfileScreen',
)

// Custom events
analytics.logEvent(
  name: 'orbit_connection_created',
  parameters: {
    'connection_type': 'inner_orbit',
    'source': 'nearby_discovery',
  },
)

// User properties
analytics.setUserProperty(name: 'subscription_tier', value: 'free')
```

---

## FEATURE FLAGS

### Remote Config (Firebase)
```dart
final remoteConfig = FirebaseRemoteConfig.instance

await remoteConfig.setConfigSettings(RemoteConfigSettings(
  fetchTimeout: Duration(minutes: 1),
  minimumFetchInterval: Duration(hours: 1),  // 1hr in prod
))

await remoteConfig.setDefaults({
  'spaces_enabled': false,
  'max_orbit_connections': 50,
})

await remoteConfig.fetchAndActivate()

// Read flags
final spacesEnabled = remoteConfig.getBool('spaces_enabled')
final maxConnections = remoteConfig.getInt('max_orbit_connections')
```

### Rollback Procedure
```
1. Feature flag: disable in Firebase Remote Config → instant rollback
2. App update rollback:
   iOS: submit previous version, expedited review (hours not days)
   Android: Play Console → Release → Rollback (if < 1% rollout)
3. Backend: keep previous API version running during transition
4. Emergency: phased rollout → halt at 1% → investigate → rollback
```

---

## APP STORE SUBMISSION

### iOS App Store Checklist
```
Pre-submission:
  [ ] App tested on physical device (not just simulator)
  [ ] All required device orientations work
  [ ] Dark mode looks correct
  [ ] iPhone SE (smallest device) layout tested
  [ ] No placeholder content or test data visible
  [ ] Privacy Policy URL valid and accessible
  [ ] App Privacy Nutrition Label accurate
  [ ] Age rating set appropriately
  [ ] Export compliance: uses encryption? (HTTPS = yes, but standard)
  [ ] All crash logs reviewed and fixed
  [ ] TestFlight beta tested by 5+ users outside dev team

Metadata:
  [ ] App name (30 chars max)
  [ ] Subtitle (30 chars max)
  [ ] Description (4000 chars)
  [ ] Keywords (100 chars, comma-separated)
  [ ] Screenshots: 6.9" required, 6.7" recommended, 12.9" if iPad
  [ ] App Preview videos (optional but boost conversion 3×)
  [ ] Support URL
  [ ] Marketing URL (optional)

Review notes:
  [ ] Demo account credentials if login required
  [ ] Explanation for any sensitive permissions
  [ ] Notes on any non-obvious features
```

### Android Play Store Checklist
```
Pre-submission:
  [ ] Signed AAB (not APK) for Play Store
  [ ] Tested on Android 8.0 (API 26) minimum
  [ ] Tested on both small (360dp) and large (600dp+) screens
  [ ] All permissions justified in store listing
  [ ] Privacy Policy URL valid
  [ ] Data safety form completed accurately
  [ ] Target API level current (required within 1 year of latest Android)

Release tracks:
  Internal testing → Alpha → Beta → Production
  Use phased rollout: 10% → 20% → 50% → 100% (watch crash rate)
  Halt rollout if crash rate > 0.5%
```

### Release Notes (Both Platforms)
```
What to write:
  - User-facing features added: "Added Spaces — shared locations for groups"
  - Major bugs fixed: "Fixed crash when opening notifications on iOS 17"
  - Performance improvements if notable

What NOT to write:
  - "Bug fixes and performance improvements" (vague, users ignore)
  - Technical details users don't care about
  - Upcoming features not in this release
```

---

## DEPENDENCY MANAGEMENT

### Flutter — pubspec.yaml Best Practices
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Pin major version, allow patches
  firebase_core: ^2.24.0
  firebase_auth: ^4.16.0
  
  # State management (BLoC / HydratedCubit — NEVER Riverpod)
  flutter_bloc: ^8.1.0
  hydrated_bloc: ^9.1.0
  freezed_annotation: ^2.4.0
  json_annotation: ^4.8.0

  # UI toolkit
  shadcn_ui: ^0.10.0
  flex_color_scheme: ^7.3.0
  skeletonizer: ^1.0.0
  lucide_icons: ^0.3.0
  gap: ^3.0.0
  flutter_animate: ^4.3.0
  cached_network_image: ^3.3.0

  # Networking
  dio: ^5.4.0
  retrofit: ^4.1.0

  # Navigation
  go_router: ^13.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.4.0
  build_runner: ^2.4.0

# Run flutter pub upgrade --major-versions to review major updates
# Run flutter pub deps to audit dependency tree
# Run dart pub audit to check for security vulnerabilities
```

### iOS — Podfile
```ruby
platform :ios, '16.0'  # Match your minimum deployment target

target 'YourApp' do
  use_frameworks!
  
  # Flutter managed pods
  flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
  
  post_install do |installer|
    installer.pods_project.targets.each do |target|
      flutter_additional_ios_build_settings(target)
      target.build_configurations.each do |config|
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
      end
    end
  end
end
```

### Security Auditing
```bash
# Flutter
dart pub audit             # Check for known vulnerabilities
flutter pub outdated       # List outdated packages

# iOS
pod audit                  # Check CocoaPods for vulnerabilities

# Android
./gradlew dependencyCheckAnalyze  # OWASP dependency check
```
