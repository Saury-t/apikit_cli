# Eolink Apikit CLI Windows 安装

在 PowerShell 中运行：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/install.ps1 | iex
apikit -h
```

安装脚本从最新版 Release 下载 `apikit-win-x64.exe`，校验 SHA-256，然后安装为当前用户的 `apikit.exe` 并更新用户 `PATH`。重新运行同一安装命令可更新。

如使用 CMD，请安装后打开新的终端窗口，再运行 `apikit -h`。

## 安装 CLI Skill

安装 CLI 后，[下载 apikit_cli_skill](https://github.com/Saury-t/apikit_cli_skill/archive/refs/heads/main.zip)，将 ZIP 解压到所用 AI 助手的 skills 目录，并将目录命名为 `apikit-cli-skill`。该目录下应直接包含 `SKILL.md` 和 `references/`。以 Codex 为例，目录是 `%USERPROFILE%\.codex\skills\apikit-cli-skill`。

这个 Skill 配合 Eolink Apikit CLI 与 Eolink Apikit 交互，帮助开发者更高效地管理接口文档、环境配置及执行自动化测试。[查看 Skill 仓库](https://github.com/Saury-t/apikit_cli_skill)。

卸载时在 PowerShell 中运行：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/uninstall.ps1 | iex
```

卸载脚本只删除上述安装目录中的 `apikit.exe`，并从当前用户的 `PATH` 中移除该安装目录。

