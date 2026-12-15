# IMLogKit Example

可运行 Demo，依赖公开仓 tag `0.1.5` 的 IMLogKit 静态库。

```bash
cd Example
pod install
open IMLogKit.xcworkspace
```

选择 scheme **IMLogKit_Example**。首页可以写日志、打包 zip，并显示日志目录、文件数和 zip 路径。

本地未推送 tag 时，把 Podfile 里的 `:git` 行换成注释中的 `:path`。
