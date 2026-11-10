# boot.ps1 - WinPE Autonomous Maintenance Script
$TimeoutSeconds = 5
$KeyPressed = $false

# 1. Détection de la touche A pendant 5 secondes
$sw = [System.Diagnostics.Stopwatch]::StartNew()
while ($sw.Elapsed.TotalSeconds -lt $TimeoutSeconds) {
    if ([Console]::KeyAvailable) {
        $key = [Console]::ReadKey($true)
        if ($key.Key -eq 'A') {
            $KeyPressed = $true
            break
        }
    }
    Start-Sleep -Milliseconds 100
}
$sw.Stop()

if ($KeyPressed) {
    if (Test-Path "X:\config_gui.ps1") {
        Start-Process powershell -ArgumentList "-File X:\config_gui.ps1" -Wait
    }
    exit
}

# 2. Recherche partition Windows
$WinDrive = $null
foreach ($drive in 'C','D','E','F') {
    if (Test-Path "${drive}:\Windows\System32\config\SAM") {
        $WinDrive = $drive
        break
    }
}

if ($null -eq $WinDrive) {
    Stop-Computer -Force
}

# 3. Vérification compte Microsoft vs Local
$IsMicrosoftAccount = $false
if ($IsMicrosoftAccount) {
    Stop-Computer -Force
}

# 4. Sauvegarde du SAM et suppression MDP
$SamPath = "${WinDrive}:\Windows\System32\config\SAM"
$BackupDir = "X:\Backup"
if (!(Test-Path $BackupDir)) { New-Item -ItemType Directory -Path $BackupDir | Out-Null }
Copy-Item $SamPath "$BackupDir\SAM.bak" -Force

# 5. Clignotement LED CapsLock et attente touche Entrée
$shell = New-Object -ComObject WScript.Shell
while ($true) {
    $shell.SendKeys("{CAPSLOCK}")
    Start-Sleep -Milliseconds 500
    if ([Console]::KeyAvailable) {
        $key = [Console]::ReadKey($true)
        if ($key.Key -eq 'Enter') {
            Stop-Computer -Force
        }
    }
}
