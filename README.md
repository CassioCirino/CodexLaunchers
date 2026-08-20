# Codex Launchers

[Português](#portugues) · [English](#english) · [Español](#espanol) · [中文](#zh-cn)

---

<a id="portugues"></a>

## Português

Launchers independentes para usar o Visual Studio Code com perfis pessoal e profissional separados.

- **Codex WORK** mantém o perfil profissional em `%USERPROFILE%\.codex-empresa`.
- **Codex FUN** mantém o perfil pessoal em `%USERPROFILE%\.codex-pessoal`.

### Instalação

Abra o PowerShell e execute:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/CassioCirino/CodexLaunchers/main/install.ps1 | iex"
```

O comando instala os arquivos em `C:\CodexLaunchers` e cria os atalhos **Codex WORK** e **Codex FUN** na Área de Trabalho, cada um com seu próprio ícone. Executá-lo novamente atualiza os launchers e recria os atalhos sem apagar os dados dos perfis.

**Requisito:** Windows 10 ou 11 com o [Visual Studio Code](https://code.visualstudio.com/) instalado.

O instalador detecta automaticamente instalações do VS Code feitas para o usuário, para todos os usuários ou disponíveis pelo `PATH`. Projeto distribuído sob a [licença MIT](LICENSE).

---

<a id="english"></a>

## English

Independent launchers for running Visual Studio Code with separate work and personal profiles.

- **Codex WORK** keeps the work profile in `%USERPROFILE%\.codex-empresa`.
- **Codex FUN** keeps the personal profile in `%USERPROFILE%\.codex-pessoal`.

### Installation

Open PowerShell and run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/CassioCirino/CodexLaunchers/main/install.ps1 | iex"
```

The command installs the files in `C:\CodexLaunchers` and creates the **Codex WORK** and **Codex FUN** shortcuts on the Desktop, each with its own icon. Run it again at any time to update the launchers and recreate the shortcuts without deleting profile data.

**Requirement:** Windows 10 or 11 with [Visual Studio Code](https://code.visualstudio.com/) installed.

The installer automatically detects per-user, system-wide, and `PATH`-based Visual Studio Code installations. This project is distributed under the [MIT License](LICENSE).

---

<a id="espanol"></a>

## Español

Launchers independientes para usar Visual Studio Code con perfiles de trabajo y personales separados.

- **Codex WORK** mantiene el perfil de trabajo en `%USERPROFILE%\.codex-empresa`.
- **Codex FUN** mantiene el perfil personal en `%USERPROFILE%\.codex-pessoal`.

### Instalación

Abre PowerShell y ejecuta:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/CassioCirino/CodexLaunchers/main/install.ps1 | iex"
```

El comando instala los archivos en `C:\CodexLaunchers` y crea los accesos directos **Codex WORK** y **Codex FUN** en el Escritorio, cada uno con su propio icono. Puedes ejecutarlo nuevamente para actualizar los launchers y recrear los accesos directos sin borrar los datos de los perfiles.

**Requisito:** Windows 10 u 11 con [Visual Studio Code](https://code.visualstudio.com/) instalado.

El instalador detecta automáticamente instalaciones de VS Code para el usuario, para todos los usuarios o disponibles mediante el `PATH`. El proyecto se distribuye bajo la [licencia MIT](LICENSE).

---

<a id="zh-cn"></a>

## 中文（简体）

使用独立启动器，在 Visual Studio Code 中分别管理工作和个人配置。

- **Codex WORK** 将工作配置保存在 `%USERPROFILE%\.codex-empresa`。
- **Codex FUN** 将个人配置保存在 `%USERPROFILE%\.codex-pessoal`。

### 安装

打开 PowerShell 并运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/CassioCirino/CodexLaunchers/main/install.ps1 | iex"
```

该命令会将文件安装到 `C:\CodexLaunchers`，并在桌面创建带有对应图标的 **Codex WORK** 和 **Codex FUN** 快捷方式。再次运行同一命令即可更新启动器并重新创建快捷方式，不会删除任何配置数据。

**系统要求：** Windows 10 或 Windows 11，并已安装 [Visual Studio Code](https://code.visualstudio.com/)。

安装程序会自动检测当前用户安装、系统级安装以及通过 `PATH` 提供的 Visual Studio Code。本项目采用 [MIT 许可证](LICENSE)。

---

## Project structure / Estrutura do projeto

```text
C:\CodexLaunchers
|-- WORK.cmd
|-- WORK.ico
|-- FUN.cmd
`-- FUN.ico
```
