$ErrorActionPreference = 'Stop'

$installDir = Join-Path $env:LOCALAPPDATA 'Programs\Apikit'
$target = Join-Path $installDir 'apikit.exe'
$normalizedInstallDir = $installDir.TrimEnd('\', '/')

function Remove-ApikitPathEntry([string]$pathValue) {
    $entries = @($pathValue -split ';' | Where-Object {
        $entry = $_.Trim().TrimEnd('\', '/')
        $entry -and -not [StringComparer]::OrdinalIgnoreCase.Equals($entry, $normalizedInstallDir)
    })
    return $entries -join ';'
}

if (Test-Path -LiteralPath $target -PathType Leaf) {
    Remove-Item -LiteralPath $target -Force
}

if (Test-Path -LiteralPath $installDir -PathType Container) {
    if (-not (Get-ChildItem -LiteralPath $installDir -Force | Select-Object -First 1)) {
        Remove-Item -LiteralPath $installDir
    }
}

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$updatedUserPath = Remove-ApikitPathEntry $userPath
if ($updatedUserPath -cne $userPath) {
    [Environment]::SetEnvironmentVariable('Path', $updatedUserPath, 'User')
}

$env:Path = Remove-ApikitPathEntry $env:Path
Write-Host 'Apikit 独立版已从当前用户卸载。'

