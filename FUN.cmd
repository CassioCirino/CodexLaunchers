@echo off
setlocal

set "CODEX_HOME=%USERPROFILE%\.codex-pessoal"
set "VSCODE_DATA=%USERPROFILE%\vscode-data-pessoal"
set "VSCODE_EXTENSIONS=%USERPROFILE%\vscode-extensions-pessoal"

if not exist "%CODEX_HOME%" mkdir "%CODEX_HOME%"
if not exist "%VSCODE_DATA%" mkdir "%VSCODE_DATA%"
if not exist "%VSCODE_EXTENSIONS%" mkdir "%VSCODE_EXTENSIONS%"

set "CODE_EXE="
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe" set "CODE_EXE=%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe"
if not defined CODE_EXE if exist "%ProgramFiles%\Microsoft VS Code\Code.exe" set "CODE_EXE=%ProgramFiles%\Microsoft VS Code\Code.exe"
if not defined CODE_EXE if exist "%ProgramFiles(x86)%\Microsoft VS Code\Code.exe" set "CODE_EXE=%ProgramFiles(x86)%\Microsoft VS Code\Code.exe"
if not defined CODE_EXE for /f "delims=" %%I in ('where code 2^>nul') do if not defined CODE_EXE set "CODE_EXE=%%I"

if not defined CODE_EXE (
    echo Visual Studio Code nao encontrado. Instale-o em https://code.visualstudio.com/
    pause
    exit /b 1
)

start "" "%CODE_EXE%" ^
    --new-window ^
    --user-data-dir "%VSCODE_DATA%" ^
    --extensions-dir "%VSCODE_EXTENSIONS%"

endlocal
