# Alias
New-Alias -name wh -value Write-Host
New-Alias -name rh -value Read-Host

# Variáveis de Ambiente
$env:pasta_temp_windows = "C:\Windows\Temp"
$env:pasta_prefetch = "C:\Windows\Prefetch"
$env:fila_impressao = "$env:SystemRoot\System32\Spool\Printers"


function LimpezaArquivosTemp {
    wh "Este comando ira apagar os arquivos temporarios do usuario!"
    $confirma = rh "Deseja continuar? (S/N)"
    if ($confirma -ceq "S" -or $confirma -ceq "s") {
        del "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue 
        del "$env:pasta_temp_windows\*" -Recurse -Force -ErrorAction SilentlyContinue 
        del "$env:pasta_prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue
        wh ""
        wh "Arquivos temporarios removidos" -ForegroundColor Green
    }
}


function MenuBaixo {
    wh "+==========================================+"
    wh "| Projeto Desenvolvido por Miguel Oliveira |"
    wh "+==========================================+"
    
}
function Menu {
    cls
    wh "+==========================================+"
    wh "|                    MENU                  |"
    wh "+==========================================+"
    wh "| [1] Informacoes do Sistema               |"
    wh "| [2] Disco e Armazenamento                |"
    wh "| [3] Rede                                 |"
    wh "| [4] Gerenciador de Tarefas               |"
    wh "| [5] Impressoras                          |"
    wh "| [6] Energia                              |"
    wh "| [7] Windows                              |"
    wh "| [8] Instalar Programas                   |"
    wh "|                                          |"
    wh "| [0] - Sair                               |"
    MenuBaixo
}

function Disco {
    do {
        cls
        wh "+==========================================+"
        wh "|          DISCOS E ARMAZENAMENTO          |"
        wh "+==========================================+"
        wh "| [1] Volumes do Sistema                   |"
        wh "| [2] Mostrar saude dos discos             |"
        wh "| [3] Esvaziar lixeira                     |"
        wh "| [4] Remover arquivos temporarios         |"
        wh "| [5] Executar chkdsk                      |"
        wh "| [6] Executar otimizacao automatica       | <- Use com cuidado!"
        wh "|                                          |"
        wh "| [0] Retornar                             |"
        MenuBaixo


        [int]$opcao = rh "Digite uma opcao"
        
        wh ""

        switch ($opcao) {
            0 {
                wh "Retornando ao Menu Principal..."
                sleep -Seconds 1.5
            }

            1 { 
                # Consulta os volumes montados e exibe informações do sistema de arquivos.
                Get-Volume | Format-Table -AutoSize | Out-Host
            }
            
            2 {
                # Obtém dados SMART e estado operacional do armazenamento.
                wh ""

                Get-PhysicalDisk | Select-Object Number, FriendlyName, SerialNumber, MediaType, OperationalStatus, HealthStatus 
            }

            3 {
                Clear-RecycleBin -ErrorAction SilentlyContinue
                wh "Lixeira vazia!" -ForegroundColor Green
            }

            4 {
                LimpezaArquivosTemp
            }

            5 {
                # Verifica inconsistências do sistema de arquivos NTFS/FAT.
                chkdsk /f
            }

            6 {
                # Executa otimização automática adequada para HDD ou SSD.
                defrag C: /o
            }
            
            
            Default {
                wh "[ERRO] Digite uma opcao correta!" -ForegroundColor Red
            }
        }

        wh ""
        if ($opcao -ne 0) {
            pause
        }
    
    
    } while ($opcao -ne 0)
    
}

function Rede {
    do {
        cls
        wh "+==========================================+"
        wh "|                   REDE                   |"
        wh "+==========================================+"
        wh "| [1] Exibir configuracoes IP              |"
        wh "| [2] Exibir informacoes completas da rede |"
        wh "| [3] Remover entradas DNS armazenadas     |"
        wh "| [4] Ping                                 |"
        wh "| [5] Tracert                              |"
        wh "| [6] Nslookup                             |"
        wh "| [7] Verificar se porta esta acessivel    |"
        wh "| [8] Estatisticas detalhadas da rede      |"
        wh "| [9] Programas que estao usando a internet|"
        wh "| [10] Renovar Endereco IP                 |"
        wh "| [11] Listar IPs dispositivos conectados  |"
        wh "| [12] Descobrir o nome do equipamento     |"
        wh "|                                          |"
        wh "| [0] Retornar                             |"
        MenuBaixo


        [int]$opcao = rh "Digite uma opcao"
        
        wh ""

        switch ($opcao) {
            0 {
                wh "Retornando ao Menu Principal..."
                sleep -Seconds 1.5
            }
            1 {
                # Exibe configuração IP das interfaces.
                ipconfig
            }
            2 {
                # Mostra informações completas da rede
                ipconfig /all
            }
            3 {
                # Remove entradas DNS armazenadas
                ipconfig /flushdns
            }
            4 {
                # Envia pacotes ICMP para verificar conectividade.
                [String]$endereco = rh "Digite o nome de dominio ou ip"
                ping $endereco
            }
            5 {
                # Mapeia todos os roteadores entre origem e destino
                [String]$endereco = rh "Digite o nome de dominio ou ip"
                tracert $endereco
            }
            6 {
                # Consulta diretamente servidores DNS
                [String]$endereco = rh "Digite o nome de dominio ou ip"
                nslookup $endereco
            }
            7 {
                # Realiza teste TCP para validação de conectividade.
                [String]$endereco = rh "Digite o nome de dominio ou ip"
                $porta = rh "Digite a porta que deseja verificar"
                
                Test-NetConnection $endereco -Port $porta
            }
            8 {
                # é um utilitário de linha de comando usado para monitorar e exibir estatísticas detalhadas de rede. Ele serve para identificar conexões TCP/IP ativas (entrada e saída), visualizar portas abertas/escutando, verificar a tabela de roteamento e analisar o tráfego do sistema.
                netstat -ano
            } 
            9 {
                netstat -b
            }

            10 {
                wh "Renovando Endereco IP..." -BackgroundColor Blue -ForegroundColor White

                ipconfig /renew
            }
            11 {
                wh "Listando dispositivos conectados..." -BackgroundColor Blue -ForegroundColor White

                arp -a
            }
            12 {
                wh "Listando dispositivos conectados..." -BackgroundColor Blue -ForegroundColor White

                arp -a

                wh ""
                [String]$ip = rh "Digite o IP da maquina"

                Resolve-DnsName -Name $ip

                wh ""
            }

           
                   
            Default {
                wh "[ERRO] Digite uma opcao correta!" -ForegroundColor Red
            }
        }

        wh ""
        if ($opcao -ne 0) {
            pause
        }
    
    
    } while ($opcao -ne 0)
    
}

function Impressoras {
    do {
        cls
        wh "+==========================================+"
        wh "|                IMPRESSORA                |"
        wh "+==========================================+"
        wh "| [1] Exibir Impressoras                   |"
        wh "| [2] Reiniciar Spooler de impressao       |"
        wh "| [3] Apagar Docs da Fila de Impressao     |"
        wh "|                                          |"
        wh "| [0] Retornar                             |"
        MenuBaixo


        [int]$opcao = rh "Digite uma opcao"
        
        wh ""

        switch ($opcao) {
            0 {
                wh "Retornando ao Menu Principal..."
                sleep -Seconds 1.5
            }
            1 { 
                # Exibir Impressoras
                Get-Printer | Format-Table -AutoSize 
            }
            2 {
                # Reiniciar Serviço de Spooler de Impressão
                Restart-service spooler
                wh "Servico de Spooler de Impressao Reiniciado Com Sucesso!" -ForegroundColor Green
            }
            3 {
                # Apagar documentos da fila de impressao
                del "$env:fila_impressao\*" -Recurse -Force -ErrorAction SilentlyContinue
                wh "Documentos Apagados" -ForegroundColor Green
            }
            
            
            Default {
                wh "[ERRO] Digite uma opcao correta!" -ForegroundColor Red
            }
        }

        wh ""
        if ($opcao -ne 0) {
            pause
        }
    
    
    } while ($opcao -ne 0)
    
}

function Windows {
    
    do {
        cls
        wh "+==========================================+"
        wh "|                  WINDOWS                 |"
        wh "+==========================================+"
        wh "| [1] Verificacao do Windows: SFC          |"
        wh "| [2] Verificar Imagem do Windows: DISM    |"
        wh "|                                          |"
        wh "| [0] Retornar                             |"
        MenuBaixo


        [int]$opcao = rh "Digite uma opcao"
        
        wh ""

        switch ($opcao) {
            0 {
                wh "Retornando ao Menu Principal..."
                sleep -Seconds 1.5
            }
            1 { 
                # Verificacao do Windows: SFC
                sfc /scannow
            }
            2 {
                # Verificar Imagem do Windows: DISM
                DISM /Online /Cleanup-Image /RestoreHealth
            }
            Default {
                wh "[ERRO] Digite uma opcao correta!" -ForegroundColor Red
            }
        }

        wh ""
        if ($opcao -ne 0) {
            pause
        }
    
    
    } while ($opcao -ne 0)
}

function Energia {
    do {
        cls
        wh "+==========================================+"
        wh "|                 ENERGIA                  |"
        wh "+==========================================+"
        wh "| [1] Mostrar Planos de Energia            |"
        wh "| [2] Liberar Desempenho Maximo            |"
        wh "| [3] Escolher plano de Energia            |"
        wh "| [4] Deletar um plano de Energia          |"
        wh "| [5] Restaurar padrao do Windows          |"
        wh "|                                          |"
        wh "| [0] Retornar                             |"
        MenuBaixo


        [int]$opcao = rh "Digite uma opcao"
        
        wh ""

        switch ($opcao) {
            0 {
                wh "Retornando ao Menu Principal..."
                sleep -Seconds 1.5
            }
            1 {
                # Mostra os Planos de Energia Disponiveis
                powercfg /list
            }
            2 {
                # Libera o plano de energia de desempenho máximo do computador
                $plano_energia = powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
                wh $plano_energia
                powercfg /setactive $plano_energia
                wh ""
                wh "Plano de Energia de Desempenho Maximo Criado com Sucesso!" -BackgroundColor Green -ForegroundColor White
            }
            3 {
                wh "Selecionando um Plano de Energia" -BackgroundColor White -ForegroundColor Blue
                powercfg /list
                wh ""
                [String]$plano_energia = rh "Digite o GUID do plano de energia"

                powercfg /setactive $plano_energia

                wh ""
                
                if ($LASTEXITCODE -eq 0) {
                    wh "Plano de Energia Selecionado!" -BackgroundColor Green -ForegroundColor White
                } else {
                    wh "[ERRO] Nao foi possivel selecionar o plano de energia!" -BackgroundColor Red -ForegroundColor White
                }
            }
            4 {
                wh "Deletando um Plano de Energia" -BackgroundColor White -ForegroundColor Blue
                powercfg /list
                wh ""
                [String]$plano_energia = rh "Digite o GUID do plano de energia"

                powercfg /delete $plano_energia

                wh ""

                if ($LASTEXITCODE -eq 0) {
                    wh "Plano de Energia Excluido com Sucesso!" -BackgroundColor Green -ForegroundColor White
                } else {
                    wh "[ERRO] Nao foi possivel selecionar o plano de energia!" -BackgroundColor Red -ForegroundColor White
                }
            }
            5 {
                wh "Voltando ao Padrao do Windows" -BackgroundColor White -ForegroundColor Blue
                powercfg /restoredefaultschemes
            }
            
            Default {
                wh "[ERRO] Digite uma opcao correta!" -ForegroundColor Red
            }
        }

        wh ""
        if ($opcao -ne 0) {
            pause
        }
    
    
    } while ($opcao -ne 0)
}

function Instalar-Apps {
    # Instalar programas via winget
    do {
        cls
        wh "+==========================================+"
        wh "|           Instalar Programas             |"
        wh "+==========================================+"
        wh "| [1] Instalar Winget                      |"
        wh "| [2] Java                                 |"
        wh "| [3] Instalar Google Chrome               |"
        wh "| [4] Instalar Firefox                     |"
        wh "| [5] Instalar 7-Zip                       |"
        wh "| [6] Instalar Winrar                      |"
        wh "| [7] Libre Office                         |"
        wh "| [8] VLC Media Player                     |"
        wh "| [9] Intel Driver & Support               |"
        wh "| [10] Dell Command Update                 |"
        wh "| [11] HP Image Assistant                  |"
        wh "| [98] Instalar programas basicos          |"
        wh "| [99] Verificar atualizacoes do PC        |"
        wh "|                                          |"
        wh "| [0] Retornar                             |"
        MenuBaixo

        # Vai armazenar o valor digitado na variável
        [int]$opcao = rh "Digite uma opcao"
        wh ""

        # Verifica se a opção digitada é válida
        if (($opcao -ge 0) -and ($opcao -le 11) -or ($opcao -eq 99) -or ($opcao -eq 98)) {

            # Ele vai buscar o winget no computador se estiver instalado
            $wingetInstalado = Get-Command winget -ErrorAction SilentlyContinue

            # Vetor que vai armazenar os programas
            # Cada posição tem um vetor com dois elementos Nome e Id
            $programas = @{
                2 = @{
                    Nome = "Java"
                    id = "Oracle.JavaRuntimeEnvironment"
                }
                3 = @{
                    Nome = "Google Chrome"
                    id = "Google.chrome"
                }
                4 = @{
                    Nome = "Mozilla Firefox"
                    id = "Mozilla.Firefox.pt-BR"
                }
                5 = @{
                    Nome = "7-Zip"
                    id = "7zip.7zip"
                }
                6 = @{
                    Nome = "Winrar"
                    id = "RARLab.WinRAR"
                }
                7 = @{
                    Nome = "Libre Office"
                    id = "TheDocumentFoundation.LibreOffice"
                }
                8 = @{
                    Nome = "VLC media player"
                    id = "VLC media player"
                }
                9 = @{
                    Nome = "Intel® Driver & Support"
                    id = "Intel.IntelDriverAndSupportAssistant"
                }
                10 = @{
                    Nome = "Dell Command Update"
                    id = "Dell.CommandUpdate"
                }
                11 = @{
                    Nome = "HP Image Assistant"
                    id = "HP.ImageAssistant"
                }
                100 = @{
                    Nome = "TeamViewer"
                    id = "TeamViewer.TeamViewer"
                }
                101 = @{
                    Nome = "TeamViewer QuickSupport"
                    id = "TeamViewer.TeamViewer.QuickSupport"
                }
                102 = @{
                    Nome = "TeamViewer Remote"
                    id = "XPDM17HK323C4X"
                }
                103 = @{
                    Nome = "TeamViewer Host"
                    id = "TeamViewer.TeamViewer.Host"
                }
            }
            
            # Se o valor digitado for 0, ele vai finalizar o programa
            switch ($opcao) {
                0 {
                    wh "Finalizando..."
                }
                # Se o valor digitado for 1, ele vai ver se o winget está instalado no computador
                # Caso não esteja instalado, ele vai prosseguir com a instalação
                1 {
                    if ($wingetInstalado) {
                        wh "Foi encontrado o winget existente no computador!" -ForegroundColor Green
                    } else {
                        wh "Iniciando a instalacao do winget..." -ForegroundColor Green
                        
                        Install-PackageProvider -Name NuGet -Force
                        Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery
                        Repair-WinGetPackageManager -AllUsers

                        if ($LASTEXITCODE -eq 0) {
                            wh "Winget instalado com sucesso!" -BackgroundColor Green
                        } else {
                            wh "[ERRO] Nao foi possivel instalar o Winget" -BackgroundColor Red
                        }
                    }
                    
                }
                98 {
                    # Instalações de programas Básicos

                    if (-not $wingetInstalado) {
                        wh "Nao foi possível encontrar winget instalado no computador. Instale antes de continuar..." -ForegroundColor Red
                    } else {
                        # Loop para instalar todos os programas selecionados
                        
        

                        # 1, 5, 8, 9, 10, 100, 101, 102, 103 -> Posições que eu não quero
                        $posicoes = 2, 3, 6, 7, 8

                        foreach ($posicao in $posicoes) {

                            if (-not $wingetInstalado) {
                                # Verificar se tem o winget para prosseguir
                                wh "Nao foi possível encontrar winget instalado no computador. Instale antes de continuar..." -ForegroundColor Red
                            } else {
                                $programa = $programas[$posicao]
                                $nome_soft = $programa.Nome
                                $id_soft = $programa.id 

                                wh ""
                                winget install --id $id_soft --accept-source-agreements
                                if ($LASTEXITCODE -eq 0) {
                                    wh "O $nome_soft foi instalado com sucesso!" -BackgroundColor Green
                                } else {
                                    wh "[ERRO] Nao foi possivel instalar o $nome_soft!" -BackgroundColor Red
                                }
                                wh ""
                            }
                        }
                    }
                }
                99 {
                    wh "Verificando atualizacoes dos softwares no computador..." -ForegroundColor Yellow
                    wh ""
                    winget upgrade

                    wh ""
                    [String]$resp = rh "Deseja prosseguir com a atualizacao? (s/n)".ToLower() 
                    wh ""

                    if ($resp -eq "s") {
                        wh "Fixando o Team viewer para nao atualziar..." -BackgroundColor Yellow -ForegroundColor Blue

                        $posicoes = 100, 101, 102, 103

                        foreach ($posicao in $posicoes) {

                            $programa = $programas[$posicao]

                            
                            if ($programa.id) {
                               Write-Host "Fixando: $($programa.id)" -ForegroundColor Cyan

                                winget pin add --id "$($programa.id)" --exact
                            }
                        }
                        
                        wh ""
                        wh "Iniciando as atualizacoes..." -ForegroundColor Yellow
                        winget upgrade --all

                    } elseif ($resp -eq "n") {
                        wh ""
                        wh "Voltando ao menu anterior..." -ForegroundColor Red
                    } else {
                        wh "[ERRO] Digite uma opcao valida!" -BackgroundColor Red -ForegroundColor White
                    }

                }
            }

            

            if (($opcao -ne 1) -and ($opcao -ne 0) -and ($opcao -ne 99) -and ($opcao -ne 98)) {

                if (-not $wingetInstalado) {
                    # Verificar se tem o winget para prosseguir
                    wh "Nao foi possível encontrar winget instalado no computador. Instale antes de continuar..." -ForegroundColor Red
                } else {
                    # Ele vai pegar o valor digitado e na posição que a pessoa digitou vai instalar o software
                    $programa = $programas[$opcao]
                    $nome_soft = $programa.Nome
                    $id_soft = $programa.id 

                    winget install --id $id_soft --accept-source-agreements
                    if ($LASTEXITCODE -eq 0) {
                        wh "O $nome_soft foi instalado com sucesso!" -BackgroundColor Green
                    } else {
                        wh "[ERRO] Nao foi possivel instalar o $nome_soft!" -BackgroundColor Red
                    }
                }

                
            }
        } else {
            wh "Opcao invalida!" -BackgroundColor Red
        }

    wh ""
    pause

    } while ($opcao -ne 0)
}




# PARTE PRINCIPAL DO CÓDIGO
do {
    Menu

    [int]$opcao = rh "Digite uma opcao"

    wh ""

    switch ($opcao) {
        0 { 
            wh "Finalizando..."
            sleep -Seconds 2
        }

        1 {
            Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsDomain, CsModel, CsName, CsNumberOfLogicalProcessors, CsNumberOfProcessors, CsProcessors, CsTotalPhysicalMemory, CsPhysicallyInstalledMemory, CsUserName, OsName, OsArchitecture, LogonServer, BiosSeralNumber

            pause
        }
        2 {
            Disco
        }
        3 {
            Rede
        }
        4 {
            taskmgr
        }
        5 {
            Impressoras
        }
        6 {
            Energia
        }
        7 {
            Windows
        }
        8 {
            Instalar-Apps
        }
                
        Default {
            wh "[ERRO] Digite uma opcao correta!" -ForegroundColor Red
        }
    }
    
    if ($opcao -ne 0) {
        wh ""
        
    }


} while ($opcao -ne 0)
    