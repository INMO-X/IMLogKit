# IMLogKit 使用说明

App 通用日志：按大小滚动写入本地文件（3 个 × 10 MB），需要反馈时一键把日志目录和额外目录打成 zip。底层用 CocoaLumberjack 写文件、SSZipArchive 压缩，两者由宿主链接，不打进包。

## 安装

```ruby
platform :ios, '15.0'
use_frameworks! :linkage => :static   # dynamic 也可以

target 'YourApp' do
  pod 'IMLogKit', :git => 'https://github.com/INMO-X/IMLogKit.git', :tag => '0.1.2'
end
```

依赖：`CocoaLumberjack/Swift`（打包版本 3.9.1）、`SSZipArchive ~> 2.4`（打包版本 2.4.3）。

```swift
import IMLogKit
import CocoaLumberjack   // 需要传 DDLogLevel 时
```

## 1. 写日志

```swift
IMAppLogger.shared.log("connect start")
IMAppLogger.shared.log("upload failed: \(error)", level: .error)
```

- 线程安全，异步落盘。
- 每行格式：`yyyy-MM-dd HH:mm:ss.SSS [I] [File.swift:42 func()] message`。
- 第一次访问 `IMAppLogger.shared` 时把文件 logger 加进全局 `DDLog`，建议在 `application(_:didFinishLaunchingWithOptions:)` 里先访问一次。

`IMAppLogger` 的日志用独立 context（`IMAppLogger.logContext = 100`）。宿主或其它库往 `DDLog` 写的日志不会进 IMLogKit 的滚动文件。

## 2. 日志目录

| 构建 | 目录 |
|------|------|
| Release（XCFramework 即 Release 构建） | `Library/Caches/IMAppLog` |
| Debug（主工程源码 pod） | `Documents/IMAppLog` |

`IMAppLogger.shared.logsDirectory` 返回绝对路径。Caches 可能被系统清理，不进 iCloud 备份。

## 3. 打包导出

```swift
// 异步，回调在主队列
IMAppLogger.shared.archiveLogs(includingFolderAtPath: deviceLogDir) { zipPath in
    guard let zipPath else { return }   // 失败返回 nil
    // 上传或分享 zipPath，用完自行删除
}

// 同步，请放后台队列
let zipPath = IMAppLogger.shared.archiveLogs(includingFolderAtPath: nil)
```

zip 生成在 `NSTemporaryDirectory()`，结构为：

```
IMAppLog/<滚动日志>
<额外目录名>/<文件>
```

额外目录传 `nil`、空串或不存在的路径时只打包日志目录。

## 4. 常量

| 常量 | 值 |
|------|----|
| `IMAppLogger.maxFileSize` | 10 MB |
| `IMAppLogger.maxFileCount` | 3 |
| `IMAppLogger.logContext` | 100 |

## 注意

- 源码 pod 在 `#if DEBUG` 下提供一个全局 `print(_:function:file:line:)`，给日志加时间和文件名前缀。XCFramework 是 Release 构建，**不含这个函数**，`print` 走 Swift 标准库。
- 日志内容由调用方决定。不要写入 token、密码、手机号等敏感信息；上传 zip 前需在 App 隐私政策中说明。
