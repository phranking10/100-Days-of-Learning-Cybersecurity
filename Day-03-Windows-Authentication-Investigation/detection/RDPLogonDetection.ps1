# Day 3 - Windows RDP Authentication Detection
# Controlled cybersecurity lab

$Events = Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id      = 4624
} -MaxEvents 100

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "       WINDOWS RDP AUTHENTICATION" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

$Found = $false

foreach ($Event in $Events) {

    [xml]$Xml = $Event.ToXml()
    $Data = @{}

    $Xml.Event.EventData.Data | ForEach-Object {
        $Data[$_.Name] = $_.'#text'
    }

    # Event 4624 + Logon Type 10 = successful RDP/RemoteInteractive logon
    if ($Data["LogonType"] -eq "10") {

        $Found = $true

        Write-Host "============================================" -ForegroundColor Green
        Write-Host "          SUCCESSFUL RDP LOGON" -ForegroundColor Green
        Write-Host "============================================" -ForegroundColor Green

        Write-Host "Time:           $($Event.TimeCreated)"
        Write-Host "User:           $($Data["TargetUserName"])"
        Write-Host "Domain:         $($Data["TargetDomainName"])"
        Write-Host "Logon Type:     $($Data["LogonType"])"
        Write-Host "Authentication: $($Data["AuthenticationPackageName"])"
        Write-Host "Source IP:      $($Data["IpAddress"])"
        Write-Host "Workstation:    $($Data["WorkstationName"])"
        Write-Host ""
    }
}

if (-not $Found) {
    Write-Host "No successful RDP logons detected in the latest 100 Event 4624 records." -ForegroundColor Yellow
}

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "Detection scan complete." -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
