# DTempleSu

iOS 抖音客户端增强插件，纯 Objective-C Runtime 实现，零 `CydiaSubstrate` 依赖。

当前版本 `1.0.0`，构建目标 `iOS 14.0+`、`arm64`，兼容有根越狱（Rootful）、无根越狱（Rootless）、隐根越狱（RootHide）以及巨魔 / 自签注入环境。设置入口位于 **抖音设置 → DTempleSu**。

> **说明**：本仓库仅托管项目源码与技术文档，不提供预编译安装包或第三方下载链接，如需使用请自行编译。

---

## 通行凭证

插件只做三件事，全部基于宿主运行时对象的真实读取，不做界面伪装。

### 账号通行

- 逐个询问宿主的用户服务单例（`AWEUserService` / `DYUserServiceImp` / `AWEAccountManager` 等），拿到 `userID` 才算真正登录。
- 命中时在设置页显示当前登录 UID；未命中显示「当前没有检测到登录账号」。
- 这是团购与付费两项的前提，账号不成立时后两项直接判为不可用。

### 团购通行

- 检测客户端内团购能力的宿主类是否装载、对应能力对象是否可达。
- 状态为「团购能力可用 / 不可用」，并给出命中的宿主类名，便于排查是版本差异还是能力缺失。
- 能力必须与登录态同时成立才判定为生效，避免出现「有类无账号」的假阳性。

### 付费通行

- 检测支付链路的宿主类与能力对象。
- 状态为「支付能力可用 / 不可用」，同样附带宿主类名。
- 与账号通行联动判定，未登录时一律不可用。

三项状态在设置页的「通行凭证」页集中展示，逐项可点开查看明细（UID、类名、判定依据）。

### 彩蛋

设置页内置一枚彩蛋入口，具体内容自行体验。

---

## 宿主范围

只支持 `com.ss.iphone.ugc.Aweme` 前缀的包体，后缀不限：

```
com.ss.iphone.ugc.Aweme
com.ss.iphone.ugc.Aweme1
com.ss.iphone.ugc.Aweme08
com.ss.iphone.ugc.AwemeLite
```

运行时判定：

```objc
static BOOL DTSSupportedHost(void) {
    NSString *bid = [NSBundle mainBundle].bundleIdentifier ?: @"";
    return [bid hasPrefix:@"com.ss.iphone.ugc.Aweme"];
}
```

不匹配的宿主在构造函数里直接返回，一条 hook 都不装。多开副本无需改 plist。

---

## 目录结构

```
DTempleSu/
├── Tweak.m                      入口：前缀判定 + 初始化
├── DTempleSu.plist              过滤规则
├── control                      Debian 包信息
├── Makefile                     Theos 构建（可选）
├── build_sushuo.sh              单文件编译脚本（实际使用）
├── embed_icon.py                图标嵌入
├── selfcheck.py                 发布前自检
├── inject_all.py                注入脚本：全量
├── inject_early.py              注入脚本：早加载
└── Sources/
    ├── DAIConfig.h/.m           配置
    ├── DAIStatusProbe.h/.m      三项通行状态检测
    ├── DAISettingsInjector.h/.m 设置页入口与通行凭证页
    ├── DAIEasterEgg.h/.m        彩蛋
    ├── DAIHostRowIcon.h/.m      宿主行图标
    ├── DAIEnvCheck.m            环境准备
    ├── DAIRuntimeLog.h/.m       运行时日志
    └── DTempleSuIconData.h      图标数据
```

---

## 从源码构建

### 无根越狱（Rootless · iphoneos-arm64）

```sh
export THEOS=~/theos
make clean && make package
```

### 隐根越狱（RootHide · iphoneos-arm64e）

使用 roothide/theos 或对应 scheme 模块后同样执行 `make package`。

### 直接编译单文件（不走 Theos）

```sh
sh build_sushuo.sh
```

产物写到 `/var/minis/attachments/DTempleSu.dylib`，随后用 `inject_all.py` 注入：

```
Payload/Aweme.app/Frameworks/DTempleSu.dylib
主二进制追加 LC_LOAD_WEAK_DYLIB @executable_path/Frameworks/DTempleSu.dylib
```

---

## 声明

- 全部实现为独立编写，运行时读取全部基于公开的 Objective-C Runtime API。
- 本插件仅用于本机客户端状态读取与研究，不修改服务端数据、不伪造权益。
- 使用者需自行确认所在环境与账号的使用条款，作者不对使用后果负责。
