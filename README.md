# MeetNote Community · Homebrew

Apple Silicon，macOS 14.2+，完整 Xcode。首次安装从固定的源码提交构建，需联网下载依赖，建议预留 20 GB 磁盘空间。源码构建仍使用本机临时签名。

```sh
brew tap decren/tap
brew install --build-from-source decren/tap/meetnote-community
brew test decren/tap/meetnote-community
meetnote-community
```

更新时运行 `brew update` 和 `brew upgrade decren/tap/meetnote-community`。退出应用后运行 `brew uninstall decren/tap/meetnote-community` 可移除程序，录音和配置保留。

Source build for Apple Silicon Macs with full Xcode. Run the commands above to install, verify and launch. No Apple notarization. [Project and setup guide](https://github.com/decren/MeetNoteCommunity/blob/main/README.en.md)

若 Homebrew 提示 untrusted tap，请先审阅 [Formula](Formula/meetnote-community.rb)，确认后单独运行 `brew trust --formula decren/tap/meetnote-community` 再重试。无需信任整个仓库。
