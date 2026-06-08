# 归序 (goodan)

一个简洁优雅的跨平台清单管理应用，帮助你整理生活中的各类事项。

## 功能特性

- ✅ **清单管理**：添加、编辑、删除清单项
- 🔄 **拖拽排序**：长按拖拽调整清单顺序
- ✔️ **勾选归档**：勾选后自动移至末尾，取消勾选自动恢复原位
- 💾 **本地存储**：数据保存在本地，无需联网
- 📱 **跨平台**：支持 Android、iOS、Web、Linux、macOS、Windows
- 🎨 **简洁界面**：Material Design 风格，操作直观

## 技术栈

- **框架**：Flutter 3.x
- **语言**：Dart
- **本地存储**：shared_preferences
- **唯一标识**：uuid

## 安装与运行

### 前置要求

- Flutter SDK >= 2.19.6
- Dart SDK

### 克隆项目

```bash
git clone https://github.com/FengX404/goodan.git
cd goodan
```

### 安装依赖

```bash
flutter pub get
```

### 运行应用

```bash
# 开发模式
flutter run

# 指定平台
flutter run -d android  # Android
flutter run -d ios      # iOS
flutter run -d chrome   # Web
```

### 构建发布版本

```bash
flutter build apk       # Android APK
flutter build ios       # iOS
flutter build web       # Web
```

## 使用说明

1. **添加清单项**：点击右下角 `+` 按钮，输入内容后确认
2. **编辑清单项**：从右向左滑动，在弹窗中编辑
3. **删除清单项**：从左向右滑动删除
4. **勾选完成**：点击复选框标记完成，已完成项自动移至列表末尾
5. **调整顺序**：长按清单项后拖拽排序
6. **重置清单**：点击右上角重置按钮，恢复所有项为未完成状态

## 项目结构

```
lib/
├── main.dart              # 应用入口
├── themes.dart            # 主题配置
├── models/
│   └── list_item.dart     # 清单项数据模型
├── widgets/
│   ├── input_bottom_widget.dart  # 底部输入组件
│   └── list_item_widget.dart     # 清单项组件
└── routes/
    └── pop_route.dart     # 弹出路由
```

## 开发

### 代码规范

项目使用 `flutter_lints` 进行代码规范检查：

```bash
flutter analyze
```

### 测试

```bash
flutter test
```

## 许可证

MIT License

## 关注作者

| 博客 | 小红书 | X | 公众号 |
|:---:|:---:|:---:|:---:|
| [![博客](./assets/blog-qr.png)](https://fengx404.com/blog/) | [![小红书](./assets/xiaohongshu-qr.png)](https://www.xiaohongshu.com/user/profile/5fa9ed6d000000000100a8be) | [![X](./assets/x-qr.png)](https://x.com/FengX404) | ![公众号](./assets/wechat-qr.jpg) |
| [fengx404.com/blog](https://fengx404.com/blog/) | [FengX](https://www.xiaohongshu.com/user/profile/5fa9ed6d000000000100a8be) | [@FengX404](https://x.com/FengX404) | FengX |
