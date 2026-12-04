# Eolink Apikit CLI Windows 安装

在 PowerShell 中运行：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/install.ps1 | iex
apikit -h
```

安装脚本从最新版 Release 下载 `apikit-win-x64.exe`，校验 SHA-256，然后安装为当前用户的 `apikit.exe` 并更新用户 `PATH`。重新运行同一安装命令可更新。

如使用 CMD，请安装后打开新的终端窗口，再运行 `apikit -h`。

卸载时在 PowerShell 中运行：

```powershell
irm https://raw.githubusercontent.com/Saury-t/apikit_cli/main/uninstall.ps1 | iex
```

卸载脚本只删除上述安装目录中的 `apikit.exe`，并从当前用户的 `PATH` 中移除该安装目录。

