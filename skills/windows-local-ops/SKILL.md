---
name: "windows-local-ops"
description: "Usar para alterar configuração, atalho, script ou serviço no Windows do usuário."
---

# Operações locais no Windows

1. Ler antes: estado atual do arquivo, processo ou serviço.
2. Descrever o que muda e por quê. Esperar o sim para alterar sistema, iniciar ou encerrar processo. Nunca tocar no que o usuário não nomeou.
3. Pasta protegida ou comando bloqueado: não contornar. Entregar um script PowerShell para o usuário rodar.
4. Script: backup com data antes, pode rodar mais de uma vez sem estragar nada, não apaga, mensagem de erro clara.
5. JSON: validar com ConvertFrom-Json depois de gravar. Se falhar, restaurar o backup.
6. Testar o efeito real: processo rodando, atalho disparando, app relendo a configuração. Arquivo gravado não prova funcionamento.
7. Download grande (instalador, modelo, repositório): confirmar antes.
8. Falha: mostrar o erro real e parar. Sem teste, dizer "não verifiquei".
9. Atalho global no AutoHotkey pode travar funções nativas (F2 deixa de renomear no Explorador e de editar célula no Excel). Limitar por janela, ex.: `#HotIf WinActive("ahk_exe chrome.exe")`, avisar o efeito colateral e testar dentro e fora da janela.

## Modelo de script com backup e reversão
```powershell
param([Parameter(Mandatory)][string]$Path)
$ErrorActionPreference = 'Stop'

$backup = "$Path.bak-$(Get-Date -Format yyyy-MM-dd-HHmmss)"
Copy-Item -LiteralPath $Path -Destination $backup

try {
    $cfg = Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json

    # Alterar $cfg aqui

    $json = $cfg | ConvertTo-Json -Depth 20
    [IO.File]::WriteAllText((Resolve-Path -LiteralPath $Path).ProviderPath, $json, (New-Object Text.UTF8Encoding $false))
    Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json | Out-Null
    Write-Host "Feito. Backup: $backup"
} catch {
    Copy-Item -LiteralPath $backup -Destination $Path -Force
    Write-Host "Erro: $($_.Exception.Message). Arquivo original restaurado."
    exit 1
}
```
