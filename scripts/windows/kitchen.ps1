$ErrorActionPreference='Stop'
Write-Output 'Windows kitchen'
whoami; hostname; Get-Date
Get-Volume | Where-Object DriveLetter | Select-Object DriveLetter,Size,SizeRemaining
Get-Service | Where-Object Status -eq 'Running' | Select-Object -First 30 Name,Status
$temp=[IO.Path]::GetTempPath()
Get-ChildItem $temp -File -ErrorAction SilentlyContinue | Where-Object {$_.LastWriteTime -lt (Get-Date).AddDays(-7)} | Remove-Item -Force -ErrorAction SilentlyContinue
Write-Output 'Windows kitchen complete.'
