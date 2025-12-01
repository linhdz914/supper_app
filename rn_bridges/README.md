# React Native Module Bridges

Thư mục này chứa các bridge để tích hợp React Native modules vào Flutter Super App.

## Cấu trúc

```
rn_bridges/
├── native_modules/        # React Native native modules
├── bridge_config/         # Bridge configuration
├── package.json          # React Native dependencies
└── README.md
```

## Tích hợp React Native Module

### Cách 1: Sử dụng Flutter React Native Embedder

#### Bước 1: Cài đặt dependencies

```bash
cd rn_bridges
npm install
```

#### Bước 2: Tạo React Native Module

1. Tạo React Native component trong `native_modules/`
2. Export component để Flutter có thể sử dụng

#### Bước 3: Tích hợp vào Flutter

Sử dụng `flutter_rn` hoặc `react_native_flutter` package để embed RN views.

### Cách 2: Sử dụng Platform View

#### iOS

Tạo UIView từ React Native và embed vào Flutter Platform View.

#### Android

Tạo View từ React Native và embed vào Flutter Platform View.

## Ví dụ sử dụng

```dart
import 'package:flutter_rn/flutter_rn.dart';

class RNModuleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RNView(
      moduleName: 'MyRNModule',
      initialProps: {'key': 'value'},
    );
  }
}
```

## Giao tiếp giữa Flutter và React Native

### Flutter -> React Native

```dart
RNBridge.sendMessage('moduleName', 'eventName', {'data': 'value'});
```

### React Native -> Flutter

```javascript
RNBridge.emit('eventName', { data: 'value' });
```

```dart
RNBridge.listen('eventName', (data) {
  // Handle event
});
```

