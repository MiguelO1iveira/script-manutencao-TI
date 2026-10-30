# 1. Limpeza de Arquivos Temporários
#Write-Host "Executando a limpeza de Arquivos Temporarios"
#Remove-Item -Path "C:\Windows\Temp\*"
#Remove-Item -ErrorAction SilentlyContinue -Path "C:\Users\miguel.oliveira\AppData\Local\Temp\*"

# 2. Execução do SFC (Comando do CMD)
#Write-Host "Iniciando a verificacao do sistema (SFC)..."
#sfc /scannow

# 3. Pausa para ver o resultado na tela
#Read-Host "Processo concluido. Pressione Enter para fechar"
#do {
#    Clear-Host
#    $opcao = Read-Host "Deseja executar o script de manutencao? (1-Sim / 2-Nao)"
 #   switch ($opcao) {
#        "1" { 
            Write-Host "Executando..."
            $script = Join-Path $PSScriptRoot "script.ps1"
            Start-Process powershell.exe -Verb RunAs -ArgumentList @(
                "-NoProfile"
                "-ExecutionPolicy"
                "Bypass"
                "-File"
                "`"$script`""
            )
 
 
            #       }
        
 #       "2" {
 #           Write-Host "Finalizando..."
 #           Start-Sleep -Seconds 3
  #      }

 #       Default {
 #           Write-Host "[ERRO] Digite 1 ou 2!"
 #           Start-Sleep -Seconds 1.5
 #       }
#    }
#} while ($opcao -ne "1" -and $opcao -ne "2")
    



