$ErrorActionPreference = 'Stop'

$repo = 'Saury-t/apikit_cli'
$asset = 'apikit-win-x64.exe'
$baseUrl = "https://github.com/$repo/releases/latest/download"
$installDir = Join-Path $env:LOCALAPPDATA 'Programs\Apikit'
$target = Join-Path $installDir 'apikit.exe'
$tempFile = Join-Path $env:TEMP ("apikit-" + [guid]::NewGuid().ToString('N') + '.exe')

try {
    Invoke-WebRequest -Uri "$baseUrl/$asset" -OutFile $tempFile
    $expected = (Invoke-RestMethod -Uri "$baseUrl/$asset.sha256").Trim().Split(' ')[0]
    $actual = (Get-FileHash -LiteralPath $tempFile -Algorithm SHA256).Hash
    if ($actual -ine $expected) {
        throw '下载文件的 SHA-256 校验失败，安装已停止。'
    }

    New-Item -ItemType Directory -Path $installDir -Force | Out-Null
    Copy-Item -LiteralPath $tempFile -Destination $target -Force

    $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    $userEntries = @($userPath -split ';' | Where-Object { $_ })
    if ($userEntries -inotcontains $installDir) {
        [Environment]::SetEnvironmentVariable('Path', (($userEntries + $installDir) -join ';'), 'User')
    }
    $processEntries = @($env:Path -split ';' | Where-Object { $_ })
    if ($processEntries -inotcontains $installDir) {
        $env:Path = ($processEntries + $installDir) -join ';'
    }

    Write-Host "Apikit 已安装到 $target"
    & $target -V
    Write-Host '现在可以运行 apikit -h'
} finally {
    Remove-Item -LiteralPath $tempFile -ErrorAction SilentlyContinue
}

