# Module Development Guide

Hướng dẫn phát triển và tích hợp modules vào Super App Flutter.

## Tạo Module Mới

### Bước 1: Tạo cấu trúc thư mục

```bash
mkdir -p modules/my_module/lib/src/{pages,providers,services}
```

### Bước 2: Tạo pubspec.yaml

```yaml
name: my_module
description: My feature module
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  go_router: ^13.0.0
  core_module:
    path: ../core
  provider: ^6.1.1
```

### Bước 3: Tạo module entry point

```dart
// lib/my_module.dart
library my_module;

export 'src/pages/my_page.dart';

import 'package:go_router/go_router.dart';
import 'src/pages/my_page.dart';

class MyModule {
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/my-module',
      builder: (context, state) => const MyPage(),
    ),
  ];
}
```

### Bước 4: Thêm vào Host App

Trong `host_app/pubspec.yaml`:

```yaml
dependencies:
  my_module:
    path: ../modules/my_module
```

Trong `host_app/lib/main.dart`:

```dart
import 'package:my_module/my_module.dart';

// Thêm routes
...MyModule.routes,
```

## Package Registry Setup

### Local Path Dependencies (Development)

```yaml
dependencies:
  my_module:
    path: ../modules/my_module
```

### Git Dependencies

```yaml
dependencies:
  my_module:
    git:
      url: https://github.com/your-org/my_module.git
      ref: main
```

### Private Package Registry

1. Setup package registry server (pub.dev private hoặc custom)
2. Cấu hình trong `pubspec.yaml`:

```yaml
dependencies:
  my_module:
    hosted:
      name: my_module
      url: https://your-package-registry.com
    version: ^1.0.0
```

## Module Best Practices

### 1. Module Interface

Mỗi module nên export một interface rõ ràng:

```dart
class MyModule {
  static List<RouteBase> get routes => [...];
  static List<Provider> get providers => [...];
  static Future<void> initialize() async {...};
}
```

### 2. Độc lập Module

- Module không nên phụ thuộc vào các module khác (trừ core)
- Sử dụng dependency injection để inject services
- Communication giữa modules qua events hoặc core service

### 3. Lazy Loading

Modules có thể được load động:

```dart
// Lazy load module
final module = await loadModule('my_module');
router.configuration.addRoute(module.routes);
```

## Native Module Integration

### iOS Native Module

1. Tạo native code trong `ios/` folder
2. Tạo Flutter plugin hoặc sử dụng MethodChannel
3. Register trong `NativeBridgeService`

### Android Native Module

1. Tạo native code trong `android/` folder
2. Tạo Flutter plugin hoặc sử dụng MethodChannel
3. Register trong `NativeBridgeService`

## React Native Module Integration

1. Setup React Native project
2. Build bundle
3. Embed vào Flutter sử dụng PlatformView
4. Setup communication bridge

Xem chi tiết trong `rn_bridges/README.md`

## Testing Module

```dart
// test/my_module_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:my_module/my_module.dart';

void main() {
  test('module routes are registered', () {
    expect(MyModule.routes, isNotEmpty);
  });
}
```

## Module Versioning

- Sử dụng semantic versioning
- Major version: Breaking changes
- Minor version: New features (backward compatible)
- Patch version: Bug fixes

