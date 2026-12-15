#
# Binary pod for the static XCFramework produced by Scripts/build_xcframeworks.sh.
# CocoaLumberjack and SSZipArchive stay dependencies of the host. They are not vendored.
#
Pod::Spec.new do |s|
  s.name             = 'IMLogKit'
  s.version          = '0.1.5'
  s.summary          = 'INMO X Project App Log Management Kit (static XCFramework)'
  s.description      = <<-DESC
  INMO X 项目独立日志管理库静态二进制：
    - 3 文件 × 10 MB 循环滚动写入；
    - 一键合并外部目录 + 当前日志目录打 zip 包，便于反馈 / 上传。
  CocoaLumberjack / SSZipArchive 由宿主工程链接同一份，不打进本 XCFramework。
                       DESC

  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'jiangqi' => 'jiangqi@inmo.com' }
  s.homepage         = 'https://github.com/INMO-X/IMLogKit'
  s.source           = { :git => 'https://github.com/INMO-X/IMLogKit.git', :tag => s.version.to_s }

  s.ios.deployment_target = '15.0'
  s.swift_version    = '5.0'
  s.static_framework = true

  s.vendored_frameworks = 'XCFrameworks/IMLogKit.xcframework'

  s.frameworks = 'Foundation'

  # 静态链接时随 App 拷贝的隐私清单。
  s.resource_bundles = {
    'IMLogKit' => ['IMLogKit/Resources/PrivacyInfo.xcprivacy']
  }

  # .swiftinterface 引用 CocoaLumberjack 的 DDLogLevel，版本与构建一致。
  s.dependency 'CocoaLumberjack/Swift', '3.9.1'
  s.dependency 'SSZipArchive', '~> 2.4'
end
