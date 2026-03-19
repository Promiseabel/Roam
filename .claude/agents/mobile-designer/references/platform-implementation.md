# Platform Implementation Reference

Load when: writing Flutter/Dart, React Native, SwiftUI, or Jetpack Compose code; implementing platform-specific features; native module integration; offline sync; push notifications; deep linking; biometric auth; or any cross-platform architecture decision.

---

## CROSS-PLATFORM ARCHITECTURE TARGETS

| Metric | Target |
|---|---|
| Shared code | > 80% across platforms |
| Cold start | < 2 seconds |
| Memory baseline | < 150MB |
| Battery consumption | < 5% per hour |
| Scroll performance | 60 FPS — never drop frames |
| App size | < 50MB initial download |
| Crash rate | < 0.1% |

---

## FLUTTER / DART

### Project Structure (Feature-First BLoC)
```
lib/
  core/           # Global constants, enums, errors, utils, API clients
  shared/         # Design System (Shadcn wrappers), global widgets, theme (FlexColorScheme)
  features/
    [feature_name]/
      data/       # Models (.freezed), Repositories, data sources
      logic/      # HydratedCubits, BLoCs, events, states
      presentation/ # Screens, widgets, components
```

### Navigation
```dart
// Bottom Navigation Bar (NOT CupertinoTabBar at top on phone)
NavigationBar(
  selectedIndex: _selectedIndex,
  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
    NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
  ],
)

// Page navigation with proper iOS feel
Navigator.push(context, CupertinoPageRoute(builder: (_) => DetailScreen()));
```

### Safe Areas
```dart
// Always wrap top-level screens
Scaffold(
  body: SafeArea(
    child: YourContent(),
  ),
)

// Manual safe area insets
final padding = MediaQuery.of(context).padding;
// padding.top = status bar + notch
// padding.bottom = home indicator (34pt on Face ID devices)
```

### Platform-Adaptive Styling
```dart
// Detect platform and adapt
import 'dart:io';

Widget buildButton() {
  if (Platform.isIOS) {
    return CupertinoButton.filled(
      child: Text('Continue'),
      onPressed: () {},
    );
  }
  return FilledButton(
    onPressed: () {},
    child: Text('Continue'),
  );
}

// Or use platform-aware widgets
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// PlatformWidget pattern
class PlatformSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
      ? CupertinoSwitch(value: value, onChanged: onChanged)
      : Switch(value: value, onChanged: onChanged);
  }
}
```

### State Management (BLoC / HydratedCubit — NEVER Riverpod)
```dart
// State definition using Freezed sealed classes
@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.loaded({required User user}) = _Loaded;
  const factory ProfileState.error(String message) = _Error;
}

// HydratedCubit for persistent state
class ProfileCubit extends HydratedCubit<ProfileState> {
  final UserRepository _userRepository;
  ProfileCubit(this._userRepository) : super(const ProfileState.initial());

  Future<void> loadProfile(String userId) async {
    emit(const ProfileState.loading());
    try {
      final user = await _userRepository.getUser(userId);
      emit(ProfileState.loaded(user: user));
    } catch (e) {
      emit(ProfileState.error(e.toString()));
    }
  }

  @override
  ProfileState? fromJson(Map<String, dynamic> json) => ProfileState.fromJson(json);
  @override
  Map<String, dynamic>? toJson(ProfileState state) => state.toJson();
}

// In widget — StatelessWidget + BlocBuilder
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        state.maybeWhen(
          error: (msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg))),
          orElse: () {},
        );
      },
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const ProfileSkeleton(), // Skeletonizer, NOT CircularProgressIndicator
          loaded: (user) => UserProfile(user: user).animate().fadeIn().slideY(),
          error: (_) => const ErrorIllustration(),
        );
      },
    );
  }
}
```

### Image Caching (MANDATORY for all network images)
```dart
// cached_network_image package — ALWAYS use this, never bare Image.network()
CachedNetworkImage(
  imageUrl: user.avatarUrl,
  placeholder: (context, url) => Skeletonizer(child: Container(width: 200, height: 200)), // Skeleton placeholder
  errorWidget: (context, url, error) => const Icon(LucideIcons.user, size: 48), // Lucide icon fallback
  memCacheWidth: 200,  // Constrain memory cache size
  memCacheHeight: 200,
)
```

### Performance Patterns
```dart
// Use const constructors everywhere possible
const Text('Static label')
const SizedBox(height: 16)
const EdgeInsets.all(16)

// RepaintBoundary for complex, frequently-animated widgets
RepaintBoundary(
  child: ComplexAnimatedWidget(),
)

// ListView.builder for long lists (never ListView with children: [...])
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemTile(item: items[index]),
)
```

---

## REACT NATIVE

### Project Structure
```
src/
  api/          # API client, endpoints
  components/   # Shared components
  hooks/        # Custom hooks
  navigation/   # Navigation configuration
  screens/      # Screen components
  store/        # State management (Redux/Zustand)
  utils/        # Utilities, helpers
  platform/     # Platform-specific implementations
    ios/
    android/
```

### Platform-Specific Code
```tsx
// StyleSheet with platform values
const styles = StyleSheet.create({
  container: {
    paddingTop: Platform.select({ ios: 44, android: 0 }),
    backgroundColor: Platform.select({
      ios: '#FFFFFF',
      android: '#FAFAFA',
    }),
  },
})

// Platform-specific file extensions
// Component.ios.tsx   → loaded on iOS
// Component.android.tsx → loaded on Android
// Component.tsx       → fallback for both
```

### Navigation (React Navigation 6+)
```tsx
// Stack + Bottom Tabs
const Tab = createBottomTabNavigator()
const Stack = createNativeStackNavigator()

function AppNavigator() {
  return (
    <NavigationContainer>
      <Tab.Navigator
        screenOptions={{ headerShown: false }}
      >
        <Tab.Screen name="Home" component={HomeStack} />
        <Tab.Screen name="Search" component={SearchStack} />
        <Tab.Screen name="Profile" component={ProfileStack} />
      </Tab.Navigator>
    </NavigationContainer>
  )
}
```

### Safe Areas
```tsx
import { useSafeAreaInsets } from 'react-native-safe-area-context'

function Screen() {
  const insets = useSafeAreaInsets()
  return (
    <View style={{ flex: 1, paddingTop: insets.top, paddingBottom: insets.bottom }}>
      {/* content */}
    </View>
  )
}
```

### Performance — Critical Rules
```tsx
// 1. Memoize components that don't need frequent re-renders
const UserCard = React.memo(({ user }) => <View>...</View>)

// 2. useCallback for stable function references
const handlePress = useCallback(() => {
  navigation.navigate('Detail', { id: item.id })
}, [item.id])

// 3. FlatList for all lists (never ScrollView + map)
<FlatList
  data={items}
  keyExtractor={item => item.id}
  renderItem={({ item }) => <ItemCard item={item} />}
  removeClippedSubviews={true}
  maxToRenderPerBatch={10}
  windowSize={5}
/>

// 4. Images: use FastImage for performance
import FastImage from 'react-native-fast-image'
<FastImage
  source={{ uri: url, priority: FastImage.priority.normal }}
  style={{ width: 80, height: 80 }}
  resizeMode={FastImage.resizeMode.cover}
/>
```

---

## SWIFTUI (iOS NATIVE)

### App Structure
```swift
@main
struct OrbitApp: App {
  @StateObject private var appState = AppState()
  
  var body: some Scene {
    WindowGroup {
      ContentView()
        .environmentObject(appState)
    }
  }
}
```

### Navigation (iOS 16+)
```swift
// NavigationStack (modern, replaces NavigationView)
NavigationStack(path: $navigationPath) {
  HomeView()
    .navigationDestination(for: User.self) { user in
      UserDetailView(user: user)
    }
}

// Tab View
TabView(selection: $selectedTab) {
  HomeView()
    .tabItem { Label("Home", systemImage: "house.fill") }
    .tag(Tab.home)
  
  SearchView()
    .tabItem { Label("Search", systemImage: "magnifyingglass") }
    .tag(Tab.search)
}
```

### Async Data Loading
```swift
// Use task modifier (auto-cancels on disappear)
.task {
  await viewModel.loadUsers()
}

// AsyncImage for network images
AsyncImage(url: URL(string: user.avatarURL)) { phase in
  switch phase {
  case .empty: ProgressView()
  case .success(let image): image.resizable().aspectRatio(contentMode: .fill)
  case .failure: Image(systemName: "person.fill")
  @unknown default: EmptyView()
  }
}
```

---

## JETPACK COMPOSE (ANDROID NATIVE)

### Composable Architecture
```kotlin
// State hoisting pattern
@Composable
fun HomeScreen(
  viewModel: HomeViewModel = hiltViewModel()
) {
  val uiState by viewModel.uiState.collectAsStateWithLifecycle()
  
  HomeContent(
    state = uiState,
    onAction = viewModel::handleAction
  )
}

@Composable
private fun HomeContent(
  state: HomeUiState,
  onAction: (HomeAction) -> Unit
) {
  // Pure UI, no ViewModel dependency — easier to preview/test
}
```

### LazyColumn (equivalent to RecyclerView)
```kotlin
LazyColumn(
  contentPadding = PaddingValues(16.dp),
  verticalArrangement = Arrangement.spacedBy(8.dp)
) {
  items(
    items = users,
    key = { it.id }  // Stable keys for efficient recomposition
  ) { user ->
    UserCard(user = user)
  }
}
```

---

## NATIVE MODULE INTEGRATION

### Camera & Photo Library
```dart
// Flutter: image_picker
final picker = ImagePicker()
final XFile? image = await picker.pickImage(
  source: ImageSource.camera,
  maxWidth: 1920,
  maxHeight: 1920,
  imageQuality: 85,
)
```

```swift
// SwiftUI: PhotosPicker (iOS 16+)
PhotosPicker(
  selection: $selectedItem,
  matching: .images
) {
  Label("Select Photo", systemImage: "photo.fill")
}
.onChange(of: selectedItem) { newItem in
  Task { await loadPhoto(from: newItem) }
}
```

### Biometric Authentication
```dart
// Flutter: local_auth
final auth = LocalAuthentication()
final bool canCheck = await auth.canCheckBiometrics

if (canCheck) {
  final bool authenticated = await auth.authenticate(
    localizedReason: 'Authenticate to access your account',
    options: const AuthenticationOptions(biometricOnly: true),
  )
}
```

```swift
// SwiftUI: LocalAuthentication
let context = LAContext()
var error: NSError?

if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
  context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,
    localizedReason: "Authenticate to access your account") { success, error in
    DispatchQueue.main.async {
      if success { unlock() }
    }
  }
}
```

### Location Services
```dart
// Flutter: geolocator
final permission = await Geolocator.requestPermission()
if (permission == LocationPermission.whileInUse) {
  final position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  )
}

// Continuous updates
final locationStream = Geolocator.getPositionStream(
  locationSettings: LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10, // Only emit when moved 10+ meters
  ),
)
```

### Push Notifications (FCM + APNS)
```dart
// Flutter: firebase_messaging
final messaging = FirebaseMessaging.instance

// Request permission (iOS)
final settings = await messaging.requestPermission(
  alert: true,
  badge: true,
  sound: true,
)

// Get token
final token = await messaging.getToken()

// Handle foreground messages
FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  showLocalNotification(message)
})

// Handle background tap
FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
  handleNotificationNavigation(message)
})
```

### Deep Linking
```dart
// Flutter: go_router with deep links
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/user/:id',
      builder: (context, state) => UserDetailScreen(
        userId: state.pathParameters['id']!,
      ),
    ),
  ],
)

// app_links package for handling incoming links
final appLinks = AppLinks()
appLinks.uriLinkStream.listen((Uri uri) {
  router.go(uri.path)
})
```

---

## OFFLINE-FIRST ARCHITECTURE

### Core Principles
1. **Always read from local cache first** — instant UI response
2. **Write to local queue, sync in background** — works offline
3. **Handle conflicts with "last-write-wins" or merge strategy**
4. **Show sync status to user** — they should know if data is pending

### Local Database
```dart
// Flutter: drift (SQLite wrapper)
@DriftDatabase(tables: [Users, Messages, SyncQueue])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  
  @override
  int get schemaVersion => 1;
  
  // Reactive query — auto-updates UI when DB changes
  Stream<List<User>> watchNearbyUsers() =>
    (select(users)..orderBy([(u) => OrderingTerm(expression: u.distance)])).watch();
}
```

### Sync Queue Pattern
```dart
class SyncQueue {
  // 1. User takes action → write to local DB + add to queue
  Future<void> queueAction(SyncAction action) async {
    await localDb.insertAction(action)
    scheduleSyncIfOnline()
  }
  
  // 2. Background sync processes queue
  Future<void> processQueue() async {
    final pending = await localDb.getPendingActions()
    for (final action in pending) {
      try {
        await apiClient.execute(action)
        await localDb.markSynced(action.id)
      } catch (e) {
        await scheduleRetry(action, e)
      }
    }
  }
  
  // 3. Exponential backoff on failures
  Duration retryDelay(int attemptCount) =>
    Duration(seconds: min(300, pow(2, attemptCount).toInt()))
}
```

### Conflict Resolution
```dart
enum ConflictStrategy {
  lastWriteWins,   // Most recent timestamp wins
  serverWins,      // Server is always authoritative
  clientWins,      // Local changes always apply
  merge,           // Field-level merge (complex but best UX)
}
```

---

## BACKGROUND TASKS

```dart
// Flutter: workmanager (background processing)
Workmanager().registerPeriodicTask(
  'sync-task',
  'syncData',
  frequency: Duration(hours: 1),
  constraints: Constraints(
    networkType: NetworkType.connected,
    requiresBatteryNotLow: true,  // Respect battery
  ),
)

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    await syncService.processQueue()
    return Future.value(true)
  })
}
```

---

## LOCAL STORAGE ENCRYPTION

```dart
// flutter_secure_storage for sensitive data (uses Keychain/Keystore)
final storage = FlutterSecureStorage(
  aOptions: AndroidOptions(encryptedSharedPreferences: true),
  iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
)

await storage.write(key: 'auth_token', value: token)
final token = await storage.read(key: 'auth_token')

// Never store sensitive data in SharedPreferences/NSUserDefaults
// Never store tokens in plain text
```
