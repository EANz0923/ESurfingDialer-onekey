# ESurfingDialer-Onekey

天翼校园网（广东电信天翼校园 / ZSM 验证）一键拨号器 —— 基于 [Rsplwe/ESurfingDialer](https://github.com/Rsplwe/ESurfingDialer) 封装的一键启动脚本。

打包了完整的 `ESurfingDialer-1.5.0-all.jar`，配合启动脚本双击即可使用，无需命令行操作。

## 快速开始（新人请看这里）

### 第 1 步：准备 Java 运行环境（只需一次）

本项目需要 **Java 21 及以上**。二选一：

- **方式 A（推荐，最简单）**：下载免安装的 JRE，解压后把文件夹放到本项目的 `jre\` 目录下，保证存在 `jre\bin\java.exe` 即可。
  - Temurin 21 官方下载页（选 Windows x64 的 `.zip`）：https://adoptium.net/temurin/releases/?version=21
  - 解压后将文件夹重命名为 `jre`，放入本项目目录。
- **方式 B**：直接安装 Java 21（JDK 或 JRE 均可），并确保 `java` 命令可用。

### 第 2 步：配置账号密码（只需一次）

双击运行 **`首次配置.bat`**，按提示输入你的账号和密码。配置会保存到本地的 `config.txt`（该文件已在 `.gitignore` 中，不会被上传到 GitHub）。

### 第 3 步：启动拨号

双击运行 **`启动天翼脚本.bat`**，脚本会读取配置并自动开始拨号。

> 之后每次联网只需双击 `启动天翼脚本.bat` 即可。

## 目录结构

```
ESurfingDialer-onekey/
├── ESurfingDialer-1.5.0-all.jar   # 拨号核心程序（上游封装）
├── 首次配置.bat                   # 第一次使用时配置账号密码
├── 启动天翼脚本.bat                # 一键启动拨号
├── config.txt                     # 本地账号密码（首次配置后生成，不入库）
├── jre/                           # Java 运行环境（需自行下载放入，不入库）
└── target/                        # 运行时数据（不入库）
```

## 手动运行

```bash
java -jar ESurfingDialer-1.5.0-all.jar -u <账号> -p <密码>
```

## 上游致谢

- 拨号核心来自 [Rsplwe/ESurfingDialer](https://github.com/Rsplwe/ESurfingDialer)（广东电信天翼校园 ZSM 验证登入认证客户端）。
- 本项目仅提供一键启动脚本封装，方便不懂命令行的同学使用。

## 许可证与说明

- 本项目中的启动脚本为简单的批处理封装，可直接使用。
- 使用前请确认你所在学校的网络允许该认证方式，并遵守校园网使用规定。
- 请勿将你的账号密码提交到公开仓库（`config.txt` 已在 `.gitignore` 中）。
