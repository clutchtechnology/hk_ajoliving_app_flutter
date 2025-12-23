# Flutter 项目结构说明

## 项目信息
- **项目名称**: hk_ajoliving_app
- **组织ID**: com.ajoliving
- **创建日期**: 2025年12月22日

## 目录结构概览

```
hk_ajoliving_app_flutter/
├── android/              # Android平台特定代码
├── ios/                  # iOS平台特定代码
├── linux/                # Linux平台特定代码
├── macos/                # macOS平台特定代码
├── web/                  # Web平台特定代码
├── windows/              # Windows平台特定代码
├── lib/                  # Dart源代码目录（主要开发目录）
├── test/                 # 测试文件目录
├── .idea/                # IntelliJ IDEA配置文件
├── pubspec.yaml          # 项目依赖配置文件
├── analysis_options.yaml # Dart代码分析配置
└── README.md             # 项目说明文档
```

## 详细目录说明

### 1. **android/** - Android平台代码
Android应用的原生代码和配置文件。

```
android/
├── app/
│   ├── src/
│   │   ├── main/
│   │   │   ├── kotlin/com/ajoliving/hk_ajoliving_app/
│   │   │   │   └── MainActivity.kt          # Android主活动类
│   │   │   ├── res/                         # Android资源文件
│   │   │   │   ├── mipmap-*/                # 应用图标（各种分辨率）
│   │   │   │   ├── drawable/                # 启动画面背景
│   │   │   │   └── values/                  # 样式和主题配置
│   │   │   └── AndroidManifest.xml          # Android应用清单文件
│   │   ├── debug/
│   │   │   └── AndroidManifest.xml          # Debug版本配置
│   │   └── profile/
│   │       └── AndroidManifest.xml          # Profile版本配置
│   └── build.gradle.kts                     # 应用级Gradle配置
├── gradle/
│   └── wrapper/
│       └── gradle-wrapper.properties        # Gradle包装器配置
├── build.gradle.kts                         # 项目级Gradle配置
├── settings.gradle.kts                      # Gradle设置文件
└── gradle.properties                        # Gradle属性配置
```

**主要文件说明**：
- **MainActivity.kt**: Android应用的入口点
- **AndroidManifest.xml**: 定义应用权限、活动、服务等
- **build.gradle.kts**: 配置依赖、SDK版本、签名等
- **res/**: 存放图标、字符串、样式等资源

### 2. **ios/** - iOS平台代码
iOS应用的原生代码和配置文件。

```
ios/
├── Runner/
│   ├── Assets.xcassets/                     # iOS资源目录
│   │   ├── AppIcon.appiconset/              # 应用图标
│   │   └── LaunchImage.imageset/            # 启动图片
│   ├── Base.lproj/                          # 本地化资源
│   │   ├── LaunchScreen.storyboard          # 启动屏幕
│   │   └── Main.storyboard                  # 主界面故事板
│   ├── AppDelegate.swift                    # iOS应用代理
│   ├── Info.plist                           # iOS应用配置文件
│   └── Runner-Bridging-Header.h             # Objective-C桥接头文件
├── Runner.xcodeproj/                        # Xcode项目文件
├── Runner.xcworkspace/                      # Xcode工作空间
├── RunnerTests/                             # iOS单元测试
├── Flutter/
│   ├── Debug.xcconfig                       # Debug配置
│   ├── Release.xcconfig                     # Release配置
│   └── AppFrameworkInfo.plist               # 框架信息
└── .gitignore                               # Git忽略文件
```

**主要文件说明**：
- **AppDelegate.swift**: iOS应用生命周期管理
- **Info.plist**: 配置应用权限、版本、显示名称等
- **Runner.xcodeproj**: Xcode项目配置

### 3. **lib/** - Dart源代码目录（核心开发目录）
这是Flutter应用的主要开发目录，所有的Dart代码都在这里。

```
lib/
└── main.dart                                # 应用入口文件
```

**推荐的项目结构扩展**：
```
lib/
├── main.dart                                # 应用入口
├── app.dart                                 # 应用根组件
├── core/                                    # 核心功能
│   ├── constants/                           # 常量定义
│   ├── utils/                               # 工具类
│   ├── theme/                               # 主题配置
│   └── routes/                              # 路由配置
├── models/                                  # 数据模型
├── services/                                # 业务逻辑服务
│   ├── api/                                 # API服务
│   └── storage/                             # 本地存储
├── widgets/                                 # 公共组件
├── screens/                                 # 页面/屏幕
│   ├── home/
│   ├── profile/
│   └── settings/
└── providers/                               # 状态管理（如使用Provider）
```

### 4. **test/** - 测试目录
存放单元测试和Widget测试代码。

```
test/
└── widget_test.dart                         # Widget测试示例
```

### 5. **web/** - Web平台代码
Web应用的资源和配置文件。

```
web/
├── icons/                                   # Web应用图标
│   ├── Icon-192.png
│   ├── Icon-512.png
│   ├── Icon-maskable-192.png
│   └── Icon-maskable-512.png
├── favicon.png                              # 网站图标
├── index.html                               # HTML入口文件
└── manifest.json                            # PWA清单文件
```

### 6. **linux/** / **macos/** / **windows/** - 桌面平台代码
各桌面平台的原生代码和配置。结构类似，包含：
- 平台特定的入口代码
- CMake或Xcode项目配置
- 资源文件（图标等）

### 7. **配置文件**

#### **pubspec.yaml** - 项目配置文件
Flutter项目的核心配置文件，定义：
- 项目名称、描述、版本
- Dart SDK版本
- 依赖包（dependencies）
- 开发依赖包（dev_dependencies）
- 资源文件（assets）
- 字体配置

```yaml
name: hk_ajoliving_app
description: "A new Flutter project."
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: ^3.5.4

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0

flutter:
  uses-material-design: true
```

#### **analysis_options.yaml** - 代码分析配置
配置Dart代码的静态分析规则。

#### **.gitignore** - Git忽略文件
定义不需要提交到版本控制的文件和目录。

## 开发流程

### 1. 添加依赖包
在`pubspec.yaml`中添加依赖，然后运行：
```bash
flutter pub get
```

### 2. 运行应用
```bash
# 运行在连接的设备上
flutter run

# 运行在特定平台
flutter run -d chrome          # Web
flutter run -d android         # Android
flutter run -d ios             # iOS
```

### 3. 构建应用
```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS
flutter build ios

# Web
flutter build web
```

### 4. 测试
```bash
# 运行所有测试
flutter test

# 运行特定测试文件
flutter test test/widget_test.dart
```

## Android特定配置

### 应用ID配置
应用ID定义在：`android/app/build.gradle.kts`
```kotlin
namespace = "com.ajoliving.hk_ajoliving_app"
```

### 权限配置
在`android/app/src/main/AndroidManifest.xml`中添加所需权限：
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### 最低SDK版本
在`android/app/build.gradle.kts`中配置：
```kotlin
minSdk = 21  // Android 5.0
targetSdk = 34
```

## 常用资源

- [Flutter官方文档](https://docs.flutter.dev/)
- [Flutter API文档](https://api.flutter.dev/)
- [Dart语言指南](https://dart.dev/guides)
- [Flutter包管理](https://pub.dev/)

## 项目初始化检查清单

- [ ] 配置应用名称和版本号（`pubspec.yaml`）
- [ ] 设置应用图标（各平台的icon文件）
- [ ] 配置启动画面（`android/app/src/main/res/drawable/launch_background.xml`）
- [ ] 添加必要的权限（AndroidManifest.xml / Info.plist）
- [ ] 配置应用签名（Android发布）
- [ ] 设置应用主题和颜色方案
- [ ] 配置路由和导航结构
- [ ] 设置状态管理方案（Provider、Riverpod、Bloc等）
- [ ] 配置API服务和网络请求
- [ ] 添加必要的第三方依赖包

## 注意事项

1. **不要修改以下文件**（除非你知道自己在做什么）：
   - `.dart_tool/`
   - `.flutter-plugins`
   - `.flutter-plugins-dependencies`
   - `build/`目录下的文件

2. **版本控制建议**：
   - 提交`pubspec.yaml`和`pubspec.lock`
   - 忽略`build/`、`.dart_tool/`等生成目录

3. **跨平台开发**：
   - 主要代码在`lib/`目录
   - 平台特定功能使用Platform Channels
   - 尽量使用Flutter提供的跨平台组件

4. **性能优化**：
   - 使用`const`构造函数
   - 合理使用`setState()`
   - 避免不必要的Widget重建
   - 图片资源优化

---

**开始开发**: 编辑`lib/main.dart`文件开始你的Flutter应用开发之旅！
