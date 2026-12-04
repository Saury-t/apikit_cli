# Eolink Apikit CLI Windows 安装

源码保存在私有 Gitee 仓库。此仓库只提供 Windows 安装脚本和 GitHub Release 可执行文件。

在 PowerShell 中运行：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/install.ps1 | iex
apikit -h
```

安装脚本从最新版 Release 下载 `apikit-win-x64.exe`，校验 SHA-256，然后安装为当前用户的 `apikit.exe` 并更新用户 `PATH`。重新运行同一安装命令可更新。

如使用 CMD，请安装后打开新的终端窗口，再运行 `apikit -h`。

