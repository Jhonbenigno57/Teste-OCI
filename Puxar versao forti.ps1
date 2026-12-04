$PC = hostname

$Caminho64 = "\\$PC\C$\Program Files\Fortinet\FortiClient\FortiClient.exe"
$Caminho32 = "\\$PC\C$\Program Files (x86)\Fortinet\FortiClient\FortiClient.exe"


 $ExeEncontrado = $null
        if (Test-Path $Caminho64 -ErrorAction SilentlyContinue) { $ExeEncontrado = $Caminho64 }
        elseif (Test-Path $Caminho32 -ErrorAction SilentlyContinue) { $ExeEncontrado = $Caminho32 }

        if ($ExeEncontrado) {
            $Info = (Get-Item $ExeEncontrado).VersionInfo
            Write-Host " [OK - v$($Info.ProductVersion)]" -ForegroundColor Green

            $Resultado = [PSCustomObject]@{
                Computador = $PC
                Software   = $Info.ProductName
                Versao     = $Info.ProductVersion
                Status     = "Online - Instalado"	

            }
        } else {
            Write-Host " [Online - Sem FortiClient ou sem permissão de acesso]" -ForegroundColor Yellow
            $Resultado = $[PSCustomObject]@{
                Computador = $PC
                Software   = "N/A"
                Versao     = "N/A"
                Status     = "Online - Não encontrado"    
        }
    }

if (-not (Test-Path "C:\VERSAO_FORTI")) { New-Item -Path "C:\VERSAO_FORTI" -ItemType Directory | Out-Null }
$ArquivoFinal = "C:\VERSAO_FORTI\Versoes_VPN_Completo.csv"

$Resultado | Export-Csv -Path $ArquivoFinal -NoTypeInformation -Delimiter ";" -Encoding Default