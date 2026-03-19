# Flutter Traps Reference

Load when: debugging unexpected behavior, reviewing widget code, working with async operations, implementing navigation, or optimizing performance.

---

## CRITICAL RULES — CHECK THESE FIRST

| Trap | Impact | Fix |
|---|---|---|
| `setState` after dispose | Crash | Check `if (mounted)` before every `setState` |
| Missing key on list items | State mismatch on reorder | Always use `ValueKey(item.id)` |
| FutureBuilder on every rebuild | Re-triggers async on parent rebuild | Cache Future in `initState` field |
| `BuildContext` after async gap | Context invalid crash | Check `if (mounted)` before using context post-await |
| Incomplete `dispose()` | Memory leak / timer firing on dead widget | Cancel ALL: timers, subscriptions, controllers |
| `print()` in code | Analyzer warning + log pollution | Use `AppLogger` always |

---

## STATE TRAPS

```dart
// ❌ setState after dispose — CRASH
void _onDataLoaded(Data data) {
  setState(() => _data = data); // widget may be disposed
}

// ✅ Always check mounted
void _onDataLoaded(Data data) {
  if (mounted) setState(() => _data = data);
}

// ❌ async in initState
@override
void initState() {
  super.initState();
  await loadData(); // can't await in initState
}

// ✅ Schedule after frame
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await loadData();
  });
}

// ❌ State in build method — recreated every build
@override
Widget build(BuildContext context) {
  final controller = TextEditingController(); // new instance every build
  return TextField(controller: controller);
}

// ✅ State in field
late final TextEditingController _controller;

@override
void initState() {
  super.initState();
  _controller = TextEditingController();
}

@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

### Key Types
- `ValueKey(item.id)` — equality by value, use for list items with stable IDs
- `ObjectKey(item)` — equality by object identity
- `UniqueKey()` — forces new state every build (use to reset a widget intentionally)

---

## WIDGET TRAPS

```dart
// ❌ Context in initState — not fully available
@override
void initState() {
  super.initState();
  final theme = Theme.of(context); // unreliable here
}

// ✅ Use didChangeDependencies
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  final theme = Theme.of(context); // safe
}

// ❌ Scaffold.of() at same level as Scaffold — throws
Widget build(BuildContext context) {
  return Scaffold(
    body: Builder(builder: (context) {
      // ✅ Builder provides a context below Scaffold
      return ElevatedButton(
        onPressed: () => Scaffold.of(context).showBottomSheet(...),
        child: const Text('Open'),
      );
    }),
  );
}

// ❌ GlobalKey just to call methods on child state
// ✅ Pass callbacks as parameters instead
class ParentWidget extends StatelessWidget {
  const ParentWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return ChildWidget(onRefresh: () => /* handle in parent */);
  }
}
```

### Widget Identity Rule
Flutter considers two widgets the same if they have the same **runtime type** AND **key**. If a widget disappears from the tree and reappears in the same position, its state is preserved. Add a `Key` when you need to force a fresh state.

---

## ASYNC TRAPS

```dart
// ❌ FutureBuilder — re-fires on every parent rebuild
Widget build(BuildContext context) {
  return FutureBuilder(
    future: fetchData(), // new Future created every build
    builder: ...
  );
}

// ✅ Cache the Future
late final Future<Data> _dataFuture;

@override
void initState() {
  super.initState();
  _dataFuture = fetchData(); // created once
}

Widget build(BuildContext context) {
  return FutureBuilder(future: _dataFuture, builder: ...);
}

// ❌ Using context after await without mounted check
Future<void> _handleTap() async {
  final data = await fetchData();
  Navigator.of(context).push(...); // context may be invalid
}

// ✅ Check mounted after every await that uses context
Future<void> _handleTap() async {
  final data = await fetchData();
  if (!mounted) return;
  Navigator.of(context).push(...);
}
```

### Dispose Checklist
```dart
@override
void dispose() {
  _textController.dispose();
  _scrollController.dispose();
  _animationController.dispose();
  _timer?.cancel();
  _subscription?.cancel();
  super.dispose(); // always last
}
```

---

## NAVIGATION TRAPS

```dart
// ❌ Using context after Navigator.pop
onPressed: () {
  Navigator.of(context).pop();
  doSomethingWith(context); // context invalid after pop
}

// ✅ Nothing after pop, or check mounted
onPressed: () {
  Navigator.of(context).pop();
  // done — don't use context after this
}

// ❌ Back button — WillPopScope deprecated in Flutter 3.16+
WillPopScope(onWillPop: () async => false, child: ...)

// ✅ Use PopScope
PopScope(
  canPop: false,
  onPopInvokedWithResult: (didPop, result) {
    if (!didPop) handleBackAttempt();
  },
  child: ...,
)

// Route arguments — type-safe pattern with GoRouter
// Pass via extra parameter, not queryParams, for complex objects
GoRouter(
  routes: [
    GoRoute(
      path: '/user/:id',
      builder: (context, state) {
        final user = state.extra as UserEntity; // cast explicitly
        return UserDetailPage(user: user);
      },
    ),
  ],
)
```

---

## PERFORMANCE TRAPS

```dart
// ❌ Missing const — rebuilds children unnecessarily
Text('Hello World') // new instance every build

// ✅ const prevents rebuild
const Text('Hello World')

// ❌ ListView with all items in memory
ListView(
  children: items.map((e) => ItemTile(item: e)).toList(),
)

// ✅ ListView.builder — only builds visible items
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemTile(
    key: ValueKey(items[index].id),
    item: items[index],
  ),
)

// ❌ Opacity widget — expensive, triggers repaint
Opacity(opacity: 0.5, child: widget)

// ✅ AnimatedOpacity or FadeTransition for animations
AnimatedOpacity(opacity: _visible ? 1.0 : 0.0, duration: Durations.short4, child: widget)

// ❌ setState rebuilds entire widget tree
void _onTap() => setState(() => _selected = id);

// ✅ Extract to child widget or use ValueNotifier for isolated rebuilds
final _selected = ValueNotifier<String?>(null);
// ...
ValueListenableBuilder<String?>(
  valueListenable: _selected,
  builder: (context, value, _) => SelectedIndicator(id: value),
)
```

### SizedBox vs Container
Prefer `SizedBox` for fixed dimensions — it's `const`-friendly:
```dart
const SizedBox(height: 16)  // ✅ const, cheap
Container(height: 16)       // ❌ never const, slightly more expensive
```

### RepaintBoundary
Wrap complex animated widgets to isolate their repaint region:
```dart
RepaintBoundary(
  child: OrbVisualization(), // complex canvas animation — isolated
)
```

---

## PLATFORM TRAPS

```dart
// ❌ Platform channel without try-catch — CRASH
final result = await platform.invokeMethod('someMethod');

// ✅ Always catch PlatformException
try {
  final result = await platform.invokeMethod<String>('someMethod');
  return result ?? ''; // platform can return null even for non-nullable
} on PlatformException catch (e) {
  AppLogger.error('Platform error: ${e.code} — ${e.message}');
  throw AppException(e.message ?? 'Platform error');
}

// ❌ Background platform channel calls — silent failure or crash
// Platform channels only work when app is in foreground
// ✅ Use WorkManager / background_fetch for background tasks instead
```
