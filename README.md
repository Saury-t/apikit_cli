# Eolink Apikit CLI 安装

Eolink Apikit CLI 用于与 Eolink Apikit 交互，支持接口文档、环境配置和自动化测试管理。Windows 和 macOS 独立版均无需预装 Node.js。

## Windows x64

在 PowerShell 中安装：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/install.ps1 | iex
apikit -h
```

安装脚本从最新版 Release 下载 `apikit-win-x64.exe`，校验 SHA-256，安装到当前用户目录并更新用户 `PATH`。重新运行安装命令可更新。使用 CMD 时，请安装后打开新的终端窗口。

在 PowerShell 中卸载：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/uninstall.ps1 | iex
```

## macOS（Apple Silicon / Intel）

在终端中安装：

```bash
curl -fsSL https://raw.githubusercontent.com/Saury-t/apikit_cli/main/install-macos.sh | bash
```

安装脚本会根据 Mac 的处理器架构下载对应的最新版 Release 压缩包，校验 SHA-256，并将 `apikit` 安装到 `~/.local/share/apikit-cli/`。它会在 `~/.local/bin/` 创建命令链接，并为 zsh、bash 添加 PATH 配置。安装后打开新的终端窗口，再运行：

```bash
apikit -h
```

在终端中卸载：

```bash
curl -fsSL https://raw.githubusercontent.com/Saury-t/apikit_cli/main/uninstall-macos.sh | bash
```

## 安装 CLI Skill

安装 CLI 后，[下载 apikit_cli_skill](https://github.com/Saury-t/apikit_cli_skill/archive/refs/heads/main.zip)，将 ZIP 解压到所用 AI 助手的 skills 目录，并将目录命名为 `apikit-cli-skill`。该目录下应直接包含 `SKILL.md` 和 `references/`。

以 Codex 为例，Windows 目录是 `%USERPROFILE%\.codex\skills\apikit-cli-skill`，macOS 目录是 `~/.codex/skills/apikit-cli-skill`。

这个 Skill 配合 Eolink Apikit CLI 与 Eolink Apikit 交互，帮助开发者更高效地管理接口文档、环境配置及执行自动化测试。[查看 Skill 仓库](https://github.com/Saury-t/apikit_cli_skill)。
