# DTempleSu · Aweme Mobile 安全适配说明

目标宿主：`com.ss.iphone.ugc.aweme.mobile`。

## 功能

- 在抖音设置页展示 DTempleSu 设置入口。
- 读取当前账号登录标识（若宿主服务对象可用）。
- 只读检查客户端中团购与支付相关能力类是否已加载。
- 不调用或改写登录、订单、支付请求。

## Bundle ID 匹配

匹配前缀 `com.ss.iphone.ugc.aweme`，忽略大小写；前缀之后必须是字符串结束或点号，因而支持 `.mobile` 等合法后缀。

## 安全边界

此适配版移除了原始包中的回执路径改写、Bundle 身份伪装、请求头身份改写、mobileprovision 隐藏、dyld 注入项隐藏及 cryptid 内存修改。上述行为不属于只读状态检测，故不参与构建。

## 构建

使用 GitHub Actions 工作流 `.github/workflows/build.yml` 在 macOS runner 上安装 Theos 并构建 Rootless `.deb`。
