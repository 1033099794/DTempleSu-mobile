# DTempleSu · Aweme Mobile 安全适配版

此分支用于适配抖音 Bundle ID `com.ss.iphone.ugc.aweme.mobile`，保留插件设置入口及账号、团购、支付能力的**只读状态检测**。

## 保留内容

- 抖音设置页入口与原有设置界面。
- 通过宿主运行时对象读取账号登录状态、团购相关类和支付相关类是否存在。
- Bundle ID 前缀匹配不区分大小写，并要求前缀后为字符串结束或 `.`。
- Theos Rootless 构建，目标 iOS 14.0+ / arm64。

## 明确不包含

本适配版不修改登录凭证、请求身份、支付回执或应用 Bundle 身份；不隐藏注入痕迹、不修改 dyld 镜像列表、不篡改加密标记或环境检测结果。登录和支付流程仍由抖音官方客户端执行。

## GitHub Actions 云端构建

在仓库的 **Actions** 页面运行 `Build DTempleSu`，成功后从该次运行的 Artifacts 下载 `DTempleSu-rootless`，其中包含 Theos 生成的 `.deb` 安装包。

## 本地构建（可选）

```sh
make clean package
```

需要预先安装 Theos 及 iOS SDK。
