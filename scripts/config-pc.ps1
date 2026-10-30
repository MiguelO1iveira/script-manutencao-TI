# SCRIPT PARA CONFIGURAÇÕES INICIAIS DO PC

Install-Module PSWindowsUpdate -Force -Confirm:$false
Import-Module PSWindowsUpdate 
Get-WindowsUpdate -Install -AceptAll -AutoReboot