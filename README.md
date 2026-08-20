# Codex Launchers

Launchers independentes para usar o Visual Studio Code com perfis pessoais e profissionais separados.

Cada atalho mantém seus próprios dados, extensões e configurações:

- **Codex WORK** usa o perfil profissional em `%USERPROFILE%\.codex-empresa`.
- **Codex FUN** usa o perfil pessoal em `%USERPROFILE%\.codex-pessoal`.

## Instalacao

Abra o PowerShell e execute:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/CassioCirino/CodexLaunchers/main/install.ps1 | iex"
```

O comando baixa os arquivos para `C:\CodexLaunchers` e cria os atalhos **Codex WORK** e **Codex FUN** na Area de Trabalho, cada um com seu proprio icone.

Executar o comando novamente atualiza os launchers e recria os atalhos sem apagar os dados dos perfis.

## Requisito

- Windows 10 ou 11 com o [Visual Studio Code](https://code.visualstudio.com/) instalado.

## Estrutura criada

```text
C:\CodexLaunchers
|-- WORK.cmd
|-- WORK.ico
|-- FUN.cmd
`-- FUN.ico
```

O instalador localiza automaticamente instalacoes do VS Code feitas para o usuario, para todos os usuarios ou disponiveis pelo `PATH`.

## Licenca

Distribuido sob a licenca MIT. Consulte [LICENSE](LICENSE).
