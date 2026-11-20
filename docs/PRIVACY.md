# Privacy（IMLogKit）

框架自带的隐私清单，以及宿主 App 仍需自己配置的部分。

## 隐私清单（`PrivacyInfo.xcprivacy`）

源码路径：`IMLogKit/Resources/PrivacyInfo.xcprivacy`。

| Key | 取值 |
|-----|------|
| `NSPrivacyTracking` | `false`。框架不做跨 App / 网站追踪。 |
| `NSPrivacyTrackingDomains` | 空。框架本身不联网。 |
| `NSPrivacyCollectedDataTypes` | `NSPrivacyCollectedDataTypeOtherDiagnosticData`：日志 zip 由宿主上传（例如问题反馈）时属于诊断数据；按关联用户声明（反馈通常带账号）、不用于追踪，目的是 App 功能。 |
| `NSPrivacyAccessedAPITypes` | 见下表。 |

| API | 原因码 | 用途 |
|-----|--------|------|
| File timestamp | `C617.1` | CocoaLumberjack 的 `DDLogFileManagerDefault` 按创建时间排序、淘汰 `IMAppLog` 目录里的滚动文件。只访问 App 容器内的文件。 |

框架不读 UserDefaults、不读磁盘空间、不读系统启动时间。

## 二进制消费者拿到清单的两个位置

1. **每个 XCFramework 切片内**：`IMLogKit.framework/PrivacyInfo.xcprivacy`。
2. **CocoaPods resource bundle** `IMLogKit.bundle`：静态链接不会把 framework 目录嵌进 App，清单还放在资源包根目录，随 `[CP] Copy Pods Resources` 进包。

## 宿主仍需自己声明的部分

- IMLogKit 只在本地写文件、打 zip，不上传。宿主若把 zip 发到服务端，需在 App Store 隐私标签和隐私政策中说明。
- 日志内容由宿主控制。不要把个人信息写进日志；如果写了，需要额外声明对应的数据类型。
- CocoaLumberjack、SSZipArchive 的隐私清单随它们自己的 pod 进包。
