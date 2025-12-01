# Vị trí Coordinator trong Super App

## 📍 Vị trí

Coordinator được đặt trong **Host App**, cụ thể:

```
supper_app/
└── host_app/                    ← Main Flutter App
    └── lib/
        └── coordinator/         ← Coordinator nằm ở đây
            ├── app_coordinator.dart
            ├── navigation/
            │   └── navigation_coordinator.dart
            └── routes/
                └── app_routes.dart
```

## 🎯 Tại sao Coordinator nằm trong Host App?

### 1. **Quản lý tập trung (Centralized Management)**

Coordinator quản lý navigation cho **toàn bộ Super App**, không phải cho từng module riêng lẻ:

- ✅ Tổng hợp routes từ tất cả modules
- ✅ Quản lý navigation giữa các modules
- ✅ Xử lý cross-module navigation
- ✅ Quản lý app-level lifecycle

### 2. **Host App là trung tâm điều phối**

```
Host App (Coordinator)
    ├── Home Module (Flutter)
    ├── Profile Module (Flutter)
    ├── Profile Module (React Native)
    └── Chat Module (Native)
```

Host App là nơi:
- Khởi tạo và quản lý tất cả modules
- Điều phối navigation giữa modules
- Xử lý app-level logic

### 3. **Modules độc lập**

Các modules **không cần biết về Coordinator**:

```dart
// Module chỉ cần định nghĩa routes của mình
class HomeModule {
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ];
}

// Coordinator trong Host App sẽ tổng hợp
...HomeModule.routes,
```

## 📂 Cấu trúc chi tiết

### Host App Structure

```
host_app/
├── lib/
│   ├── coordinator/              ← Coordinator Package
│   │   ├── app_coordinator.dart  ← Main Coordinator
│   │   ├── navigation/
│   │   │   └── navigation_coordinator.dart
│   │   └── routes/
│   │       └── app_routes.dart
│   ├── modules/                  ← Module Wrappers
│   │   ├── rn_profile_page.dart
│   │   └── native_chat_page.dart
│   └── main.dart                 ← Entry point, sử dụng Coordinator
```

### Module Structure

```
modules/
├── core/                         ← Core Module (không có Coordinator)
│   └── lib/
│       └── src/
│           └── services/
│               └── navigation_service.dart  ← Service layer
├── home/                         ← Feature Module (không có Coordinator)
│   └── lib/
│       └── home_module.dart      ← Chỉ export routes
└── profile/                      ← Feature Module (không có Coordinator)
    └── lib/
        └── profile_module.dart   ← Chỉ export routes
```

## 🔄 Luồng hoạt động

### 1. Initialization Flow

```
main.dart (Host App)
    ↓
AppCoordinator.initialize()
    ↓
    ├── Tạo GoRouter
    ├── Tổng hợp routes từ modules
    │   ├── CoreModule.routes
    │   ├── HomeModule.routes
    │   └── ProfileModule.routes
    ├── Initialize NavigationService
    └── Initialize NavigationCoordinator
    ↓
MaterialApp.router(routerConfig: coordinator.router)
```

### 2. Module Routes Integration

```
Module (modules/home/)
    ↓ Export routes
HomeModule.routes
    ↓
AppCoordinator._buildRoutes()
    ↓
...HomeModule.routes  ← Spread routes vào GoRouter
    ↓
GoRouter configures routes
```

## 📝 Code Examples

### Host App - main.dart

```dart
// host_app/lib/main.dart
import 'coordinator/app_coordinator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize coordinator trong Host App
  final coordinator = AppCoordinator();
  await coordinator.initialize();
  
  runApp(SuperApp(coordinator: coordinator));
}
```

### Host App - AppCoordinator

```dart
// host_app/lib/coordinator/app_coordinator.dart
class AppCoordinator {
  // Coordinator quản lý routes từ tất cả modules
  List<RouteBase> _buildRoutes() {
    return [
      ...CoreModule.routes,      // Từ core module
      ...HomeModule.routes,      // Từ home module
      ...ProfileModule.routes,   // Từ profile module
      // ... routes từ RN và Native modules
    ];
  }
}
```

### Module - Chỉ export routes

```dart
// modules/home/lib/home_module.dart
class HomeModule {
  // Module chỉ định nghĩa routes của mình
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ];
}
```

## ✅ Ưu điểm của cách tổ chức này

### 1. **Separation of Concerns**

- ✅ Host App: Quản lý app-level logic (navigation, lifecycle)
- ✅ Modules: Chỉ quan tâm đến business logic của mình

### 2. **Flexibility**

- ✅ Dễ dàng thêm/xóa modules
- ✅ Modules không phụ thuộc vào Coordinator
- ✅ Có thể thay đổi Coordinator mà không ảnh hưởng modules

### 3. **Maintainability**

- ✅ Coordinator tập trung ở một nơi, dễ maintain
- ✅ Modules độc lập, dễ test và develop
- ✅ Clear ownership và responsibility

### 4. **Scalability**

- ✅ Dễ dàng scale thêm modules mới
- ✅ Coordinator có thể mở rộng cho các features mới
- ✅ Support cho module lazy loading

## 🎯 Kết luận

**Coordinator nằm trong Host App** vì:

1. ✅ Host App là trung tâm điều phối toàn bộ Super App
2. ✅ Coordinator quản lý app-level concerns (navigation, routing)
3. ✅ Modules độc lập, không cần biết về Coordinator
4. ✅ Dễ maintain, scale và test

## 📍 Tóm tắt vị trí

| Component | Vị trí | Lý do |
|-----------|--------|-------|
| **AppCoordinator** | `host_app/lib/coordinator/` | Quản lý app-level navigation |
| **NavigationCoordinator** | `host_app/lib/coordinator/navigation/` | Cross-module navigation |
| **AppRoutes** | `host_app/lib/coordinator/routes/` | Centralized route definitions |
| **NavigationService** | `modules/core/lib/src/services/` | Core service, shared cho modules |
| **Module Routes** | `modules/{module_name}/lib/` | Module tự định nghĩa routes |

---

**Kết luận**: Coordinator là phần của **Host App**, không phải của các modules riêng lẻ. Đây là design đúng đắn cho Super App architecture.

