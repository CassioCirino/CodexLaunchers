[CmdletBinding()]
param(
    [string]$InstallDirectory = 'C:\CodexLaunchers'
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$repositoryBaseUrl = 'https://raw.githubusercontent.com/CassioCirino/CodexLaunchers/main'
$files = @('WORK.cmd', 'WORK.ico', 'FUN.cmd', 'FUN.ico')
$downloadDirectory = Join-Path ([System.IO.Path]::GetTempPath()) ("CodexLaunchers-{0}" -f [guid]::NewGuid().ToString('N'))

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    New-Item -ItemType Directory -Path $downloadDirectory -Force | Out-Null

    foreach ($fileName in $files) {
        $downloadPath = Join-Path $downloadDirectory $fileName
        Invoke-WebRequest -Uri "$repositoryBaseUrl/$fileName" -OutFile $downloadPath -UseBasicParsing

        if ((Get-Item -LiteralPath $downloadPath).Length -eq 0) {
            throw "O arquivo $fileName foi recebido vazio."
        }
    }

    New-Item -ItemType Directory -Path $InstallDirectory -Force | Out-Null
    foreach ($fileName in $files) {
        Copy-Item -LiteralPath (Join-Path $downloadDirectory $fileName) -Destination (Join-Path $InstallDirectory $fileName) -Force
    }

    $desktopDirectory = [Environment]::GetFolderPath([Environment+SpecialFolder]::DesktopDirectory)
    $shell = New-Object -ComObject WScript.Shell
    $shortcuts = @(
        @{ Name = 'Codex WORK'; Command = 'WORK.cmd'; Icon = 'WORK.ico' },
        @{ Name = 'Codex FUN'; Command = 'FUN.cmd'; Icon = 'FUN.ico' }
    )

    foreach ($item in $shortcuts) {
        $shortcut = $shell.CreateShortcut((Join-Path $desktopDirectory ($item.Name + '.lnk')))
        $shortcut.TargetPath = Join-Path $InstallDirectory $item.Command
        $shortcut.WorkingDirectory = $InstallDirectory
        $shortcut.IconLocation = (Join-Path $InstallDirectory $item.Icon) + ',0'
        $shortcut.Description = $item.Name
        $shortcut.WindowStyle = 1
        $shortcut.Save()
    }

    Write-Host ''
    Write-Host 'Codex Launchers instalado com sucesso.' -ForegroundColor Green
    Write-Host "Atalhos criados em: $desktopDirectory"
}
finally {
    if (Test-Path -LiteralPath $downloadDirectory) {
        Remove-Item -LiteralPath $downloadDirectory -Recurse -Force
    }
}
