# Kiến trúc Super App

## Tổng quan

Super App được xây dựng theo kiến trúc Modular Architecture, cho phép:

- **Tách biệt modules**: Mỗi feature là một module độc lập
- **Dynamic loading**: Có thể load/unload modules động
- **Cross-platform integration**: Tích hợp native và React Native modules
- **Scalability**: Dễ dàng mở rộng và bảo trì

## Kiến trúc Layers

```
┌─────────────────────────────────────────┐
│           Host App (Flutter)            │
│  - Routing                              │
│  - App Lifecycle                        │
│  - Module Registry                      │
└──────────────┬──────────────────────────┘
               │
       ┌───────┴────────┐
       │                │
┌──────▼──────┐  ┌──────▼──────────┐
│  Core       │  │  Feature        │
│  Module     │  │  Modules        │
│             │  │  - Home         │
│  - DI       │  │  - Profile      │
│  - Routing  │  │  - Settings     │
│  - Utils    │  │  - ...          │
└──────┬──────┘  └──────┬──────────┘
       │                │
       └───────┬────────┘
               │
       ┌───────▼──────────┐
       │   Bridges        │
       │                  │
       │  - Native Bridge │
       │  - RN Bridge     │
       └──────────────────┘
```

## Core Components

### 1. Host App

Ứng dụng chính Flutter, chịu trách nhiệm:

- Initialize và quản lý app lifecycle
- Tổng hợp routes từ các modules
- Quản lý module registry
- Xử lý navigation giữa modules

### 2. Core Module

Module cốt lõi cung cấp:

- **Dependency Injection**: Service container
- **Routing**: Unified routing configuration
- **Module Registry**: Quản lý modules
- **Shared Utilities**: Constants, helpers

### 3. Feature Modules

Các module độc lập, mỗi module:

- Có routes riêng
- Có providers/services riêng
- Độc lập với các module khác
- Có thể được load/unload động

### 4. Bridges

#### Native Bridge

- MethodChannel communication
- Native module registry
- Event handling

#### React Native Bridge

- PlatformView embedding
- Message passing
- Event system

## Module Communication

### 1. Through Core Services

```dart
// Module A
final userService = DependencyInjection().get<UserService>();
userService.setUser(user);

// Module B
final userService = DependencyInjection().get<UserService>();
final user = userService.getUser();
```

### 2. Through Events

```dart
// Emit event
EventBus.instance.emit('user_updated', user);

// Listen event
EventBus.instance.on('user_updated', (user) {
  // Handle event
});
```

### 3. Through Navigation

```dart
// Navigate to other module
context.go('/profile', extra: {'userId': 123});
```

## Module Lifecycle

1. **Registration**: Module được đăng ký trong registry
2. **Initialization**: Module initialize services
3. **Activation**: Module routes được thêm vào router
4. **Deactivation**: Module routes được remove
5. **Unregistration**: Module được unregister

## Dependency Management

### Local Development

Sử dụng path dependencies:

```yaml
dependencies:
  my_module:
    path: ../modules/my_module
```

### Production

Sử dụng package registry:

```yaml
dependencies:
  my_module:
    hosted:
      url: https://your-registry.com
    version: ^1.0.0
```

## Performance Considerations

### 1. Lazy Loading

Load modules khi cần:

```dart
final module = await ModuleLoader.load('my_module');
```

### 2. Code Splitting

Mỗi module là một bundle riêng, giảm initial bundle size.

### 3. Caching

Cache module instances để tránh reload.

## Security

### 1. Module Isolation

Modules không thể truy cập trực tiếp vào code của nhau.

### 2. Permission System

Modules cần permission để:
- Access native APIs
- Access other modules
- Access sensitive data

### 3. Code Signing

Modules nên được ký để đảm bảo integrity.

## Testing Strategy

### 1. Unit Tests

Test từng module độc lập.

### 2. Integration Tests

Test interaction giữa modules.

### 3. E2E Tests

Test toàn bộ flow qua các modules.

## Migration Path

### From Monolithic

1. Extract features thành modules
2. Setup core module
3. Migrate routing
4. Migrate state management

### From Multi-app

1. Consolidate vào host app
2. Convert apps thành modules
3. Setup bridges nếu cần
4. Unified navigation

