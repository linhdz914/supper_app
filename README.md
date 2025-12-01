# Super App Flutter - Modular Architecture

Dự án Flutter được xây dựng theo kiến trúc Super App với Modular Architecture, cho phép:

- **Modular Architecture**: Tách biệt các feature thành các module độc lập
- **Package Registry**: Quản lý các module Flutter dưới dạng package
- **Native Integration**: Tích hợp linh hoạt các dự án native (iOS/Android) thành sub-module
- **React Native Integration**: Tích hợp các dự án React Native thành module trong host app

## Cấu trúc dự án

```
supper_app/
├── host_app/                 # Main Flutter application
│   ├── lib/
│   ├── android/
│   ├── ios/
│   └── pubspec.yaml
├── modules/                  # Feature modules
│   ├── core/                # Core shared module (routing, DI, utilities)
│   ├── home/                # Home feature module
│   └── profile/             # Profile feature module
├── native_bridges/          # Native module bridges
│   ├── ios/
│   └── android/
├── rn_bridges/              # React Native bridges
│   ├── native_modules/
│   └── bridge_config/
└── pubspec_registry/        # Local package registry configuration
```

## Cài đặt và chạy

### 1. Cài đặt dependencies

```bash
cd host_app
flutter pub get
```

### 2. Chạy ứng dụng

```bash
cd host_app
flutter run
```

## Module Development

### Tạo module mới

1. Tạo thư mục module trong `modules/`
2. Cấu hình `pubspec.yaml` cho module
3. Export module interface trong `lib/module.dart`
4. Thêm module vào `host_app/pubspec.yaml`

### Tích hợp Native Module

Xem hướng dẫn trong `native_bridges/README.md`

### Tích hợp React Native Module

Xem hướng dẫn trong `rn_bridges/README.md`

## Kiến trúc

- **Host App**: Ứng dụng chính, quản lý routing và lifecycle của các module
- **Core Module**: Cung cấp các service chung (routing, dependency injection, theme, etc.)
- **Feature Modules**: Các module độc lập, có thể được load động
- **Native Bridges**: Cầu nối để tích hợp native code
- **RN Bridges**: Cầu nối để tích hợp React Native modules

