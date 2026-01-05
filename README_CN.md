# CircularProgress

[English](README.md) | [中文](README_CN.md)

一个可定制的 iOS 圆形进度指示器，支持平滑动画和中心图标。

## 功能特性

- **CoreGraphics 渲染**：使用 CoreGraphics 实现平滑高效的绘制
- **自定义颜色**：可配置轨道色和进度环颜色
- **可调线宽**：灵活调整环形粗细
- **中心图标**：支持在圆环中心显示可选图标
- **动画进度**：平滑的进度更新，带有缓出三次方动画效果
- **工厂方法**：快速创建，提供合理的默认值

## 系统要求

- iOS 13.0+
- Swift 5.0+
- SnapKit 5.6+

## 安装

### Swift Package Manager

在 `Package.swift` 中添加：

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/CircularProgress.git", from: "1.0.0")
]
```

或在 Xcode 中：File → Add Package Dependencies → 输入仓库 URL。

### CocoaPods

在 `Podfile` 中添加：

```ruby
pod 'CircularProgress', '~> 1.0'
```

然后执行：

```bash
pod install
```

## 使用方法

### 基本用法

```swift
import CircularProgress

// 创建进度视图
let progressView = CircularProgressView()
view.addSubview(progressView)

// 设置约束（使用 SnapKit）
progressView.snp.makeConstraints { make in
    make.center.equalToSuperview()
    make.size.equalTo(CGSize(width: 60, height: 60))
}

// 设置进度（0.0 - 1.0）
progressView.setProgress(0.75)
```

### 自定义颜色

```swift
// 设置轨道色、进度色和线宽
progressView.setColors(
    track: UIColor(white: 0.2, alpha: 1.0),
    progress: .systemGreen,
    width: 3.0
)

// 或单独设置各属性
progressView.setProgressColor(.systemBlue)
progressView.setTrackColor(.lightGray)
progressView.setLineWidth(4.0)
```

### 动画进度

```swift
// 使用默认时长（0.3秒）的动画
progressView.setProgress(0.8, animated: true)

// 自定义动画时长
progressView.setProgress(1.0, animated: true, duration: 0.5)
```

### 中心图标

```swift
// 设置中心图标
progressView.setCenterIcon(UIImage(systemName: "bolt.fill"))

// 指定图标尺寸
progressView.setCenterIcon(
    UIImage(systemName: "checkmark"),
    size: CGSize(width: 20, height: 20)
)

// 设置图标着色
progressView.setCenterIconTintColor(.white)

// 移除图标
progressView.setCenterIcon(nil)
```

### 工厂方法

```swift
// 快速创建并配置所有选项
let indicator = CircularProgressView.create(
    progress: 0.5,
    trackColor: .darkGray,
    progressColor: .systemGreen,
    lineWidth: 4.0,
    centerIcon: UIImage(systemName: "battery.100"),
    centerIconSize: CGSize(width: 16, height: 16)
)
```

### 便捷初始化

```swift
let progressView = CircularProgressView(
    progress: 0.75,
    trackColor: .darkGray,
    progressColor: .systemBlue,
    lineWidth: 5.0
)
```

## API 参考

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `currentProgress` | `CGFloat` | 当前进度值（0.0 - 1.0），只读 |

### 方法

| 方法 | 说明 |
|------|------|
| `setProgress(_:)` | 设置进度值（自动限制在 0.0-1.0 范围） |
| `setProgress(_:animated:duration:)` | 设置进度，可选动画效果 |
| `setColors(track:progress:width:)` | 配置颜色和线宽 |
| `setProgressColor(_:)` | 仅设置进度环颜色 |
| `setTrackColor(_:)` | 仅设置轨道（背景）颜色 |
| `setLineWidth(_:)` | 设置环形线宽 |
| `setCenterIcon(_:size:)` | 设置或移除中心图标 |
| `setCenterIconTintColor(_:)` | 设置中心图标着色 |
| `create(...)` | 快速创建的工厂方法 |

## 使用场景示例

### 电池指示器

```swift
let batteryIndicator = CircularProgressView.create(
    progress: 0.85,
    trackColor: UIColor(white: 0.15, alpha: 1.0),
    progressColor: .systemGreen,
    lineWidth: 3.0,
    centerIcon: UIImage(systemName: "bolt.fill"),
    centerIconSize: CGSize(width: 12, height: 16)
)
batteryIndicator.setCenterIconTintColor(.systemGreen)
```

### 下载进度

```swift
let downloadProgress = CircularProgressView(
    progress: 0,
    progressColor: .systemBlue,
    lineWidth: 4.0
)

// 随下载进度更新
func updateDownloadProgress(_ progress: Double) {
    downloadProgress.setProgress(CGFloat(progress), animated: true)
}
```

### 计时器环

```swift
let timerRing = CircularProgressView()
timerRing.setColors(track: .systemGray5, progress: .systemOrange, width: 6.0)
timerRing.setProgress(1.0)

// 倒计时动画
timerRing.setProgress(0, animated: true, duration: 60.0)
```

## 许可证

MIT License - 详见 [LICENSE](LICENSE)

## 作者

tie-xue (hotbloodre@gmail.com)
