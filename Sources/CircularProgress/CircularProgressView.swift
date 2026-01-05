//
//  CircularProgressView.swift
//  CircularProgress
//
//  A customizable circular progress indicator for iOS.
//  Uses CoreGraphics for smooth, efficient rendering.
//

import UIKit
import SnapKit

/// A circular progress indicator view that displays a ring-style progress.
///
/// CircularProgressView uses CoreGraphics to draw a circular progress ring
/// with customizable track and progress colors. It also supports an optional
/// center icon.
///
/// Example usage:
/// ```swift
/// let progressView = CircularProgressView()
/// progressView.setProgress(0.75)
/// progressView.setColors(track: .lightGray, progress: .systemGreen)
/// ```
public class CircularProgressView: UIView {

    // MARK: - Public Properties

    /// The current progress value (0.0 to 1.0)
    public var currentProgress: CGFloat {
        return progress
    }

    // MARK: - Private Properties

    /// Progress value (0.0 - 1.0)
    private var progress: CGFloat = 1.0 {
        didSet {
            setNeedsDisplay()
        }
    }

    /// Track (background) ring color
    private var trackColor: UIColor = UIColor(white: 0.2, alpha: 1.0)

    /// Progress ring color
    private var progressColor: UIColor = .systemGreen

    /// Ring line width
    private var lineWidth: CGFloat = 3.0

    /// Center icon image view (optional)
    private lazy var centerIconView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.isHidden = true
        return imageView
    }()

    /// Whether to show center icon
    private var showCenterIcon: Bool = false {
        didSet {
            centerIconView.isHidden = !showCenterIcon
        }
    }

    /// Default center icon size
    private var centerIconSize: CGSize = CGSize(width: 8, height: 11)

    // MARK: - Initialization

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    /// Create a circular progress view with initial configuration.
    ///
    /// - Parameters:
    ///   - progress: Initial progress value (0.0 - 1.0), defaults to 1.0
    ///   - trackColor: Track (background) ring color
    ///   - progressColor: Progress ring color
    ///   - lineWidth: Ring line width
    public convenience init(
        progress: CGFloat = 1.0,
        trackColor: UIColor = UIColor(white: 0.2, alpha: 1.0),
        progressColor: UIColor = .systemGreen,
        lineWidth: CGFloat = 3.0
    ) {
        self.init(frame: .zero)
        self.progress = min(max(progress, 0.0), 1.0)
        self.trackColor = trackColor
        self.progressColor = progressColor
        self.lineWidth = lineWidth
    }

    // MARK: - UI Setup

    private func setupUI() {
        backgroundColor = .clear

        // Add center icon
        addSubview(centerIconView)
        centerIconView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(centerIconSize.width)
            make.height.equalTo(centerIconSize.height)
        }
    }

    // MARK: - Public Methods

    /// Set the progress value.
    ///
    /// - Parameter value: Progress value (0.0 - 1.0). Values outside this range are clamped.
    public func setProgress(_ value: CGFloat) {
        progress = min(max(value, 0.0), 1.0)
    }

    /// Set the progress value with optional animation.
    ///
    /// - Parameters:
    ///   - value: Progress value (0.0 - 1.0)
    ///   - animated: Whether to animate the change
    ///   - duration: Animation duration (default: 0.3 seconds)
    public func setProgress(_ value: CGFloat, animated: Bool, duration: TimeInterval = 0.3) {
        let clampedValue = min(max(value, 0.0), 1.0)

        if animated {
            let startProgress = progress
            let endProgress = clampedValue

            let displayLink = CADisplayLink(target: self, selector: #selector(animateProgress))
            displayLink.preferredFramesPerSecond = 60

            let animationInfo: [String: Any] = [
                "startProgress": startProgress,
                "endProgress": endProgress,
                "startTime": CACurrentMediaTime(),
                "duration": duration,
                "displayLink": displayLink
            ]

            objc_setAssociatedObject(self, "animationInfo", animationInfo, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            displayLink.add(to: .main, forMode: .common)
        } else {
            progress = clampedValue
        }
    }

    @objc private func animateProgress() {
        guard let animationInfo = objc_getAssociatedObject(self, "animationInfo") as? [String: Any],
              let startProgress = animationInfo["startProgress"] as? CGFloat,
              let endProgress = animationInfo["endProgress"] as? CGFloat,
              let startTime = animationInfo["startTime"] as? CFTimeInterval,
              let duration = animationInfo["duration"] as? TimeInterval,
              let displayLink = animationInfo["displayLink"] as? CADisplayLink else {
            return
        }

        let elapsed = CACurrentMediaTime() - startTime
        let t = min(elapsed / duration, 1.0)

        // Ease out cubic
        let easeOut = 1.0 - pow(1.0 - t, 3.0)
        progress = startProgress + (endProgress - startProgress) * CGFloat(easeOut)

        if t >= 1.0 {
            displayLink.invalidate()
            objc_setAssociatedObject(self, "animationInfo", nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }

    /// Set the colors and line width.
    ///
    /// - Parameters:
    ///   - track: Track (background) ring color
    ///   - progress: Progress ring color
    ///   - width: Ring line width (default: 1.5)
    public func setColors(track: UIColor, progress: UIColor, width: CGFloat = 1.5) {
        trackColor = track
        progressColor = progress
        lineWidth = width
        setNeedsDisplay()
    }

    /// Set only the progress color.
    ///
    /// - Parameter color: The progress ring color
    public func setProgressColor(_ color: UIColor) {
        progressColor = color
        setNeedsDisplay()
    }

    /// Set only the track color.
    ///
    /// - Parameter color: The track (background) ring color
    public func setTrackColor(_ color: UIColor) {
        trackColor = color
        setNeedsDisplay()
    }

    /// Set the line width.
    ///
    /// - Parameter width: Ring line width
    public func setLineWidth(_ width: CGFloat) {
        lineWidth = width
        setNeedsDisplay()
    }

    /// Set the center icon.
    ///
    /// - Parameters:
    ///   - image: The icon image (pass nil to hide)
    ///   - size: Icon size (uses default size if nil)
    public func setCenterIcon(_ image: UIImage?, size: CGSize? = nil) {
        centerIconView.image = image
        showCenterIcon = image != nil

        if let size = size {
            centerIconSize = size
            centerIconView.snp.updateConstraints { make in
                make.width.equalTo(size.width)
                make.height.equalTo(size.height)
            }
        }
    }

    /// Set the center icon tint color.
    ///
    /// - Parameter color: The tint color for the center icon
    public func setCenterIconTintColor(_ color: UIColor) {
        centerIconView.tintColor = color
    }

    // MARK: - Factory Methods

    /// Create a progress indicator with default styling.
    ///
    /// - Parameters:
    ///   - progress: Initial progress value (0.0 - 1.0)
    ///   - trackColor: Track color (default: dark gray)
    ///   - progressColor: Progress color (default: system green)
    ///   - centerIcon: Optional center icon image
    ///   - centerIconSize: Size for the center icon
    /// - Returns: Configured CircularProgressView
    public static func create(
        progress: CGFloat = 1.0,
        trackColor: UIColor = UIColor(white: 0.2, alpha: 1.0),
        progressColor: UIColor = .systemGreen,
        lineWidth: CGFloat = 3.0,
        centerIcon: UIImage? = nil,
        centerIconSize: CGSize? = nil
    ) -> CircularProgressView {
        let indicator = CircularProgressView()
        indicator.setColors(track: trackColor, progress: progressColor, width: lineWidth)
        indicator.setProgress(progress)
        if let icon = centerIcon {
            indicator.setCenterIcon(icon, size: centerIconSize)
        }
        return indicator
    }

    // MARK: - Drawing

    public override func draw(_ rect: CGRect) {
        super.draw(rect)

        guard let context = UIGraphicsGetCurrentContext() else { return }

        let center = CGPoint(x: rect.width / 2, y: rect.height / 2)
        let radius = min(rect.width, rect.height) / 2 - lineWidth / 2

        // Draw track (background ring)
        context.setStrokeColor(trackColor.cgColor)
        context.setLineWidth(lineWidth)
        context.setLineCap(.round)
        context.addArc(center: center, radius: radius, startAngle: 0, endAngle: 2 * CGFloat.pi, clockwise: false)
        context.strokePath()

        // Draw progress ring
        guard progress > 0 else { return }
        context.setStrokeColor(progressColor.cgColor)
        context.setLineWidth(lineWidth)
        context.setLineCap(.round)
        context.addArc(
            center: center,
            radius: radius,
            startAngle: -CGFloat.pi / 2,
            endAngle: -CGFloat.pi / 2 + 2 * CGFloat.pi * progress,
            clockwise: false
        )
        context.strokePath()
    }
}
