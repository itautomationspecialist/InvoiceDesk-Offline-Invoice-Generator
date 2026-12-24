@echo off
setlocal
set "INVOICEDESK_FILE=%~dp0InvoiceDesk.html"
if not exist "%INVOICEDESK_FILE%" (
  echo InvoiceDesk.html is missing. Extract the entire ZIP first.
  pause
  exit /b 1
)
powershell.exe -NoLogo -NoProfile -Command "$p=$env:INVOICEDESK_FILE; $u=([uri]$p).AbsoluteUri; $paths=@((Join-Path ${env:ProgramFiles(x86)} 'Microsoft\Edge\Application\msedge.exe'),(Join-Path $env:ProgramFiles 'Microsoft\Edge\Application\msedge.exe'),(Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\Application\msedge.exe')); $edge=$paths | Where-Object {Test-Path -LiteralPath $_} | Select-Object -First 1; if($edge){Start-Process -FilePath $edge -ArgumentList ('--app='+$u)} else {Start-Process -FilePath $p}"
if errorlevel 1 start "" "%INVOICEDESK_FILE%"
endlocal
