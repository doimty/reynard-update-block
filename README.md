# Reynard Update Block

仅针对 `com.minh-ton.Reynard` 的更新屏蔽 dylib。

## 行为

- 拦截 Reynard 的固定更新源 `https://github.com/minh-ton/reynard-browser/releases/download/0.0.1-a1/source.json`，使其返回空数据。
- 屏蔽 `Settings.AppUpdateAvailable` 通知。
- 不影响网页访问、插件更新、其他 URL 或其他通知。

## 构建

GitHub Actions 手动运行 `Build ReynardUpdateBlock`，下载 `ReynardUpdateBlock-deb` artifact。构建环境为 macOS + Theos，双架构 arm64/arm64e，RootHide 包布局。

## 安装

将 deb 复制到设备后执行：

```sh
dpkg -i com.doimty.reynardupdateblock_0.0.1_iphoneos-arm64e.deb
killall Reynard 2>/dev/null || true
```

## 卸载

```sh
dpkg -r com.doimty.reynardupdateblock
killall Reynard 2>/dev/null || true
```
