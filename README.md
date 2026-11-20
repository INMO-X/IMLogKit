# IMLogKit

INMO X App 日志库的 **静态 XCFramework**：按大小滚动写本地日志（3 个文件 × 10 MB），需要反馈时一键把日志目录和额外目录打成 zip。

CocoaLumberjack、SSZipArchive **不打进包**，由宿主链接同一份。

---

## 环境要求

- iOS 15.0+
- Swift 5
- Xcode 15+
- CocoaPods，并开启 `use_frameworks!`

## 安装

```ruby
platform :ios, '15.0'
use_frameworks! :linkage => :static

target 'YourApp' do
  pod 'IMLogKit', :git => 'https://github.com/INMO-X/IMLogKit.git', :tag => '0.1.2'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'].to_f < 15.0
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      end
    end
  end
end
```

依赖版本：CocoaLumberjack/Swift 3.9.1（与打包一致）、SSZipArchive `~> 2.4`。

```swift
import IMLogKit

IMAppLogger.shared.log("hello")
IMAppLogger.shared.archiveLogs(includingFolderAtPath: nil) { zipPath in }
```

## 隐私

框架只在本地写文件、打 zip，不联网。宿主上传 zip 时属于诊断数据。详见 [docs/PRIVACY.md](docs/PRIVACY.md)。

## 示例

[Example/](Example/) 用 tag `0.1.2` 写日志、打包 zip，并显示日志目录和 zip 路径。

```bash
cd Example
pod install
open IMLogKit.xcworkspace
```

## 文档

| 文档 | 说明 |
|------|------|
| [docs/USAGE.md](docs/USAGE.md) | 场景用法 |
| [docs/PRIVACY.md](docs/PRIVACY.md) | 隐私清单与宿主配置 |

## License

MIT
