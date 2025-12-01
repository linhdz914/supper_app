# Navigation & Coordinator Implementation Guide

Tài liệu chi tiết về cách triển khai Navigation và Coordinator trong Super App Flutter với Modular Architecture.

## 📋 Mục lục

1. [Tổng quan kiến trúc](#tổng-quan-kiến-trúc)
2. [Cấu trúc Components](#cấu-trúc-components)
3. [Setup và Initialization](#setup-và-initialization)
4. [Route Definitions](#route-definitions)
5. [Navigation Methods](#navigation-methods)
6. [Module Integration](#module-integration)
7. [Best Practices](#best-practices)
8. [Troubleshooting](#troubleshooting)

---

## Tổng quan kiến trúc

Super App sử dụng **Coordinator Pattern** kết hợp với **GoRouter** để quản lý navigation một cách tập trung và linh hoạt.

### Kiến trúc Navigation

```
┌─────────────────────────────────────────────┐
│           AppCoordinator                     │
│  - Quản lý GoRouter instance                │
│  - Tổng hợp routes từ tất cả modules        │
│  - Xử lý error và redirect logic            │
└──────────────┬──────────────────────────────┘
               │
       ┌───────┴────────┐
       │                │
┌──────▼──────────┐ ┌───▼────────────────────┐
│ Navigation      │ │ NavigationService      │
│ Coordinator     │ │ - Basic navigation     │
│ - Cross-module  │ │ - Route management     │
│   navigation    │ │ - History tracking     │
│ - History track │ └────────────────────────┘
└─────────────────┘
```

### Components chính

1. **AppCoordinator**: Singleton quản lý router và lifecycle
2. **NavigationCoordinator**: Quản lý navigation giữa modules
3. **NavigationService**: Service layer cho navigation cơ bản
4. **AppRoutes**: Định nghĩa tất cả routes tập trung

---

## Cấu trúc Components

### 1. AppCoordinator

**Location**: `host_app/lib/coordinator/app_coordinator.dart`

**Chức năng**:
- Quản lý GoRouter instance
- Tổng hợp routes từ tất cả modules
- Initialize NavigationService và NavigationCoordinator
- Xử lý error và redirect logic

**Implementation**:

```dart
class AppCoordinator {
  static final AppCoordinator _instance = AppCoordinator._internal();
  factory AppCoordinator() => _instance;
  
  late final GoRouter _router;
  late final GlobalKey<NavigatorState> _navigatorKey;
  late final NavigationCoordinator _navigationCoordinator;

  Future<void> initialize() async {
    _navigatorKey = GlobalKey<NavigatorState>();
    _navigationCoordinator = NavigationCoordinator();
    
    _router = GoRouter(
      navigatorKey: _navigatorKey,
      initialLocation: AppRoutes.home,
      routes: _buildRoutes(),
      errorBuilder: (context, state) => _buildErrorPage(state.error),
      redirect: _handleRedirect,
    );

    NavigationService().initialize(
      navigatorKey: _navigatorKey,
      router: _router,
    );

    await _navigationCoordinator.initialize(_router);
  }
}
```

### 2. NavigationCoordinator

**Location**: `host_app/lib/coordinator/navigation/navigation_coordinator.dart`

**Chức năng**:
- Quản lý cross-module navigation
- Track navigation history
- Cung cấp methods để navigate tới từng module
- Hỗ trợ push, pop, replace, clear stack

**Key Methods**:

```dart
class NavigationCoordinator {
  // Navigate to specific modules
  void navigateToHome({Object? extra});
  void navigateToProfile({Object? extra});
  void navigateToProfileRN({Object? extra});
  void navigateToChat({Object? extra});
  
  // Generic navigation
  void navigateTo(String location, {bool replace, bool clearStack});
  Future<T?> push<T>(String location, {Object? extra});
  void pop<T>([T? result]);
  void popUntil(String route);
  void popToRoot();
  
  // Navigation history
  List<String> get navigationHistory;
  String? get currentRoute;
}
```

### 3. NavigationService

**Location**: `modules/core/lib/src/services/navigation_service.dart`

**Chức năng**:
- Service layer cho navigation cơ bản
- Cung cấp access tới GoRouter từ bất kỳ đâu
- Helper methods cho navigation operations

**Key Methods**:

```dart
class NavigationService {
  void go(String location, {Object? extra});
  Future<T?> push<T>(String location, {Object? extra});
  void pop<T>([T? result]);
  bool canPop();
  String? get currentLocation;
}
```

### 4. AppRoutes

**Location**: `host_app/lib/coordinator/routes/app_routes.dart`

**Chức năng**:
- Định nghĩa tất cả route paths tập trung
- Type-safe route constants
- Helper methods để build routes với parameters

**Routes**:

```dart
class AppRoutes {
  static const String root = '/';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String profileRN = '/profile-rn';
  static const String chat = '/chat';
  static const String settings = '/settings';
  static const String notFound = '/404';
  
  // Helper methods
  static String moduleRoute(String moduleName, String screenName);
  static String routeWithParams(String baseRoute, Map<String, String> params);
}
```

---

## Setup và Initialization

### 1. Initialize trong main.dart

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize core services
  await CoreModule.initialize();
  
  // Initialize app coordinator
  final coordinator = AppCoordinator();
  await coordinator.initialize();
  
  runApp(SuperApp(coordinator: coordinator));
}
```

### 2. Setup MaterialApp.router

```dart
class SuperApp extends StatelessWidget {
  final AppCoordinator coordinator;
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: coordinator.router,
      // ... other config
    );
  }
}
```

### 3. Build Routes

Routes được tổng hợp từ tất cả modules:

```dart
List<RouteBase> _buildRoutes() {
  return [
    // Root redirect
    GoRoute(
      path: AppRoutes.root,
      redirect: (context, state) => AppRoutes.home,
    ),
    
    // Core module routes
    ...CoreModule.routes,
    
    // Flutter module routes
    ...HomeModule.routes,
    ...ProfileModule.routes,
    
    // React Native module route
    GoRoute(
      path: AppRoutes.profileRN,
      builder: (context, state) => const RNProfilePage(),
    ),
    
    // Native module route
    GoRoute(
      path: AppRoutes.chat,
      builder: (context, state) => const NativeChatPage(),
    ),
    
    // Error routes
    GoRoute(
      path: AppRoutes.notFound,
      builder: (context, state) => const NotFoundPage(),
    ),
  ];
}
```

---

## Navigation Methods

### 1. Sử dụng Context Extension (Recommended)

Cách đơn giản nhất - sử dụng extension methods trên BuildContext:

```dart
// Navigate to modules
context.goToHome();
context.goToProfile();
context.goToProfileRN();
context.goToChat();

// Generic navigation
context.navigateTo('/custom/route');
await context.pushTo('/custom/route');
context.popRoute();

// Navigate to module with params
context.goToModule(
  moduleName: 'custom',
  screenName: 'detail',
  params: {'id': '123'},
);
```

### 2. Sử dụng NavigationCoordinator

Cho cross-module navigation và advanced features:

```dart
final coordinator = NavigationCoordinator();

// Navigate to modules
coordinator.navigateToHome();
coordinator.navigateToProfile();
coordinator.navigateToProfileRN();
coordinator.navigateToChat();

// Advanced navigation
coordinator.navigateTo(
  '/custom/route',
  replace: true,        // Replace current route
  clearStack: false,    // Clear navigation stack
);

// Push to stack
await coordinator.push('/custom/route');

// Pop with result
coordinator.pop<String>('result data');

// Navigation history
final history = coordinator.navigationHistory;
coordinator.popUntil('/home');
coordinator.popToRoot();
```

### 3. Sử dụng NavigationService

Cho basic navigation operations:

```dart
final service = NavigationService();

// Navigate
service.go('/home');
await service.push('/profile');

// Pop
if (service.canPop()) {
  service.pop();
}

// Get current location
final currentRoute = service.currentLocation;
```

### 4. Sử dụng GoRouter trực tiếp

Chỉ khi cần fine-grained control:

```dart
// Via context
context.go('/home');
context.push('/profile');
if (context.canPop()) {
  context.pop();
}

// Via router instance
final router = AppCoordinator().router;
router.go('/home');
```

---

## Module Integration

### Flutter Modules

Modules Flutter tự định nghĩa routes và export:

```dart
// modules/home/lib/home_module.dart
class HomeModule {
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ];
}
```

Routes được thêm vào AppCoordinator:

```dart
...HomeModule.routes,
...ProfileModule.routes,
```

### React Native Module

RN module được wrap trong Flutter widget:

```dart
// host_app/lib/modules/rn_profile_page.dart
class RNProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RNProfileView(), // RN view wrapper
    );
  }
}
```

Route được thêm trực tiếp:

```dart
GoRoute(
  path: AppRoutes.profileRN,
  builder: (context, state) => const RNProfilePage(),
),
```

### Native Module

Native module cũng được wrap:

```dart
// host_app/lib/modules/native_chat_page.dart
class NativeChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Platform.isIOS 
        ? IOSChatView() 
        : AndroidChatView(),
    );
  }
}
```

---

## Best Practices

### 1. ✅ Luôn sử dụng GoRouter methods

❌ **KHÔNG**:
```dart
Navigator.of(context).pop();
Navigator.of(context).pushNamed('/route');
```

✅ **NÊN**:
```dart
if (context.canPop()) {
  context.pop();
} else {
  context.go('/home');
}

context.go('/route');
```

### 2. ✅ Kiểm tra canPop() trước khi pop

```dart
// Safe pop
if (context.canPop()) {
  context.pop();
} else {
  // Fallback navigation
  context.go(AppRoutes.home);
}
```

### 3. ✅ Sử dụng AppRoutes constants

❌ **KHÔNG**:
```dart
context.go('/profile');
context.go('/chat');
```

✅ **NÊN**:
```dart
context.go(AppRoutes.profile);
context.go(AppRoutes.chat);
```

### 4. ✅ Sử dụng NavigationCoordinator cho cross-module navigation

```dart
// Instead of direct routes
NavigationCoordinator().navigateToProfile();
NavigationCoordinator().navigateToChat();
```

### 5. ✅ Handle navigation errors

```dart
try {
  context.go('/route');
} catch (e) {
  // Handle error
  debugPrint('Navigation error: $e');
}
```

### 6. ✅ Sử dụng route parameters

```dart
// Define route with params
GoRoute(
  path: '/profile/:userId',
  builder: (context, state) {
    final userId = state.pathParameters['userId'];
    return ProfilePage(userId: userId);
  },
);

// Navigate with params
context.go('/profile/123');
```

---

## Troubleshooting

### Lỗi: "You have popped the last page off of the stack"

**Nguyên nhân**: Sử dụng `Navigator.pop()` với GoRouter

**Giải pháp**: Sử dụng `context.pop()` với `canPop()` check:

```dart
if (context.canPop()) {
  context.pop();
} else {
  context.go('/home');
}
```

### Routes không hoạt động

**Kiểm tra**:
1. Route đã được thêm vào `_buildRoutes()`?
2. Route path đúng với AppRoutes?
3. Coordinator đã được initialize?

### Module không hiển thị

**Kiểm tra**:
1. Module routes đã được export?
2. Route builder đúng?
3. Module đã được import trong AppCoordinator?

### Navigation history không track

**Kiểm tra**:
1. NavigationCoordinator đã initialize với router?
2. `_addToHistory()` được gọi khi navigate?

---

## Examples

### Example 1: Navigate từ Home

```dart
// modules/home/lib/src/pages/home_page.dart
ElevatedButton.icon(
  onPressed: () => context.go('/profile'),
  icon: const Icon(Icons.person),
  label: const Text('Flutter Profile'),
),
ElevatedButton.icon(
  onPressed: () => context.go('/profile-rn'),
  icon: const Icon(Icons.person_outline),
  label: const Text('RN Profile'),
),
ElevatedButton.icon(
  onPressed: () => context.go('/chat'),
  icon: const Icon(Icons.chat),
  label: const Text('Native Chat'),
),
```

### Example 2: Safe Back Navigation

```dart
// Trong bất kỳ page nào
ElevatedButton(
  onPressed: () {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  },
  child: const Text('Back'),
),
```

### Example 3: Navigation với Parameters

```dart
// Navigate với query params
context.go('/profile?userId=123');

// Navigate với path params (cần define route)
GoRoute(
  path: '/profile/:userId',
  builder: (context, state) {
    final userId = state.pathParameters['userId'];
    return ProfilePage(userId: userId);
  },
);

// Navigate
context.go('/profile/123');
```

### Example 4: Deep Linking

```dart
// GoRouter tự động support deep linking
// URL: https://yourapp.com/profile/123
// Router sẽ tự động navigate tới route tương ứng
```

---

## Tóm tắt

✅ **AppCoordinator**: Quản lý router và routes tập trung  
✅ **NavigationCoordinator**: Cross-module navigation và history tracking  
✅ **NavigationService**: Service layer cho navigation cơ bản  
✅ **AppRoutes**: Type-safe route definitions  
✅ **Context Extensions**: Helper methods tiện lợi  

🎯 **Luôn sử dụng GoRouter methods, không dùng Navigator trực tiếp**  
🎯 **Kiểm tra canPop() trước khi pop**  
🎯 **Sử dụng AppRoutes constants thay vì hardcode strings**  

---

## Resources

- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Flutter Navigation Guide](https://docs.flutter.dev/development/ui/navigation)
- [Coordinator Pattern](https://khanlou.com/2015/01/the-coordinator/)
