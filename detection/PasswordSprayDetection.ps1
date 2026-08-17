# ============================================
# Day 1 - Password Spray Detection
# ============================================

$WindowMinutes = 30
$MinimumAccounts = 3
$StartTime = (Get-Date).AddMinutes(-$WindowMinutes)

$Events = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    Id        = 4625
    StartTime = $StartTime
} -ErrorAction SilentlyContinue

$Attempts = foreach ($Event in $Events) {
    $Xml = [xml]$Event.ToXml()
    $Data = @{}

    foreach ($Item in $Xml.Event.EventData.Data) {
        $Data[$Item.Name] = $Item.'#text'
    }

    if ($Data['IpAddress'] -and $Data['IpAddress'] -ne '-' -and $Data['IpAddress'] -ne '::1') {
        [PSCustomObject]@{
            Time        = $Event.TimeCreated
            Username    = $Data['TargetUserName']
            SourceIP    = $Data['IpAddress']
            LogonType   = $Data['LogonType']
            Workstation = $Data['WorkstationName']
        }
    }
}

$Results = $Attempts |
    Group-Object SourceIP |
    ForEach-Object {
        $UniqueUsers = $_.Group | Select-Object -ExpandProperty Username -Unique

        if ($UniqueUsers.Count -ge $MinimumAccounts) {
            [PSCustomObject]@{
                SourceIP       = $_.Name
                UniqueAccounts = $UniqueUsers.Count
                Accounts       = ($UniqueUsers -join ', ')
                FailedAttempts = $_.Count
                FirstAttempt   = ($_.Group | Sort-Object Time | Select-Object -First 1).Time
                LastAttempt    = ($_.Group | Sort-Object Time | Select-Object -Last 1).Time
            }
        }
    }

if ($Results) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "     POSSIBLE PASSWORD SPRAY DETECTED" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host ""
    $Results | Format-Table -AutoSize
} else {
    Write-Host ""
    Write-Host "No password spraying pattern detected." -ForegroundColor Green
}
