# CircularProgress

[English](README.md) | [中文](README_CN.md)

A customizable circular progress indicator for iOS with smooth animations and center icon support.

## Features

- **CoreGraphics Rendering**: Smooth, efficient drawing using CoreGraphics
- **Customizable Colors**: Configure track and progress ring colors
- **Configurable Line Width**: Adjust the ring thickness
- **Center Icon Support**: Optional icon in the center of the ring
- **Animated Progress**: Smooth progress updates with ease-out cubic animation
- **Factory Method**: Quick creation with sensible defaults

## Requirements

- iOS 13.0+
- Swift 5.0+
- SnapKit 5.6+

## Installation

### Swift Package Manager

Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/CircularProgress.git", from: "1.0.0")
]
```

Or in Xcode: File → Add Package Dependencies → Enter the repository URL.

### CocoaPods

Add to your `Podfile`:

```ruby
pod 'CircularProgress', '~> 1.0'
```

Then run:

```bash
pod install
```

## Usage

### Basic Usage

```swift
import CircularProgress

// Create a progress view
let progressView = CircularProgressView()
view.addSubview(progressView)

// Set constraints (using SnapKit)
progressView.snp.makeConstraints { make in
    make.center.equalToSuperview()
    make.size.equalTo(CGSize(width: 60, height: 60))
}

// Set progress (0.0 - 1.0)
progressView.setProgress(0.75)
```

### Customizing Colors

```swift
// Set track and progress colors with line width
progressView.setColors(
    track: UIColor(white: 0.2, alpha: 1.0),
    progress: .systemGreen,
    width: 3.0
)

// Or set individual properties
progressView.setProgressColor(.systemBlue)
progressView.setTrackColor(.lightGray)
progressView.setLineWidth(4.0)
```

### Animated Progress

```swift
// Animate progress change with default duration (0.3s)
progressView.setProgress(0.8, animated: true)

// Custom animation duration
progressView.setProgress(1.0, animated: true, duration: 0.5)
```

### Center Icon

```swift
// Set a center icon
progressView.setCenterIcon(UIImage(systemName: "bolt.fill"))

// With custom size
progressView.setCenterIcon(
    UIImage(systemName: "checkmark"),
    size: CGSize(width: 20, height: 20)
)

// Set icon tint color
progressView.setCenterIconTintColor(.white)

// Remove icon
progressView.setCenterIcon(nil)
```

### Factory Method

```swift
// Quick creation with all options
let indicator = CircularProgressView.create(
    progress: 0.5,
    trackColor: .darkGray,
    progressColor: .systemGreen,
    lineWidth: 4.0,
    centerIcon: UIImage(systemName: "battery.100"),
    centerIconSize: CGSize(width: 16, height: 16)
)
```

### Convenience Initializer

```swift
let progressView = CircularProgressView(
    progress: 0.75,
    trackColor: .darkGray,
    progressColor: .systemBlue,
    lineWidth: 5.0
)
```

## API Reference

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `currentProgress` | `CGFloat` | Current progress value (0.0 - 1.0), read-only |

### Methods

| Method | Description |
|--------|-------------|
| `setProgress(_:)` | Set progress value (clamped to 0.0-1.0) |
| `setProgress(_:animated:duration:)` | Set progress with optional animation |
| `setColors(track:progress:width:)` | Configure colors and line width |
| `setProgressColor(_:)` | Set only the progress ring color |
| `setTrackColor(_:)` | Set only the track (background) color |
| `setLineWidth(_:)` | Set the ring line width |
| `setCenterIcon(_:size:)` | Set or remove center icon |
| `setCenterIconTintColor(_:)` | Set center icon tint color |
| `create(...)` | Factory method for quick creation |

## Example Use Cases

### Battery Indicator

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

### Download Progress

```swift
let downloadProgress = CircularProgressView(
    progress: 0,
    progressColor: .systemBlue,
    lineWidth: 4.0
)

// Update as download progresses
func updateDownloadProgress(_ progress: Double) {
    downloadProgress.setProgress(CGFloat(progress), animated: true)
}
```

### Timer Ring

```swift
let timerRing = CircularProgressView()
timerRing.setColors(track: .systemGray5, progress: .systemOrange, width: 6.0)
timerRing.setProgress(1.0)

// Animate countdown
timerRing.setProgress(0, animated: true, duration: 60.0)
```

## License

MIT License - see [LICENSE](LICENSE) for details.

## Author

tie-xue (hotbloodre@gmail.com)
