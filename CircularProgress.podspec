Pod::Spec.new do |s|
  s.name             = 'CircularProgress'
  s.version          = '1.0.0'
  s.summary          = 'A customizable circular progress indicator for iOS'
  s.description      = <<-DESC
    CircularProgress is a lightweight, customizable circular progress indicator for iOS.
    Features:
    - CoreGraphics-based smooth rendering
    - Customizable track and progress colors
    - Configurable line width
    - Optional center icon support
    - Animated progress updates with easing
    - Simple factory method for quick creation
  DESC
  s.homepage         = 'https://github.com/tie-xue/CircularProgress'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'tie-xue' => 'hotbloodre@gmail.com' }
  s.source           = { :git => 'https://github.com/tie-xue/CircularProgress.git', :tag => s.version.to_s }
  s.ios.deployment_target = '13.0'
  s.swift_version    = '5.0'
  s.source_files     = 'Sources/CircularProgress/**/*'
  s.frameworks       = 'UIKit'
  s.dependency 'SnapKit', '~> 5.6'
end
