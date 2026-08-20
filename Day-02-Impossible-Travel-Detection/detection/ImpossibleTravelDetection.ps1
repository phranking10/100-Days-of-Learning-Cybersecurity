# Day 2 - Impossible Travel Detection
# Controlled cybersecurity lab

$Logins = Import-Csv "..\logins.csv"
$ThresholdHours = 2

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "       IMPOSSIBLE TRAVEL DETECTION" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$GroupedUsers = $Logins | Group-Object Username

foreach ($UserGroup in $GroupedUsers) {
    $UserLogins = $UserGroup.Group | Sort-Object { [datetime]$_.Timestamp }

    for ($i = 0; $i -lt ($UserLogins.Count - 1); $i++) {
        $Current = $UserLogins[$i]
        $Next = $UserLogins[$i + 1]

        $CurrentTime = [datetime]$Current.Timestamp
        $NextTime = [datetime]$Next.Timestamp
        $TimeDifference = $NextTime - $CurrentTime

        if ($Current.City -ne $Next.City -and $TimeDifference.TotalHours -lt $ThresholdHours) {
            if ($Next.ConnectionType -eq "VPN") {
                Write-Host "POSSIBLE VPN FALSE POSITIVE" -ForegroundColor Yellow
                Write-Host "User: $($Current.Username)"
                Write-Host "From: $($Current.City), $($Current.Country)"
                Write-Host "To:   $($Next.City), $($Next.Country)"
                Write-Host "First Login: $($Current.Timestamp)"
                Write-Host "Second Login: $($Next.Timestamp)"
                Write-Host "Time Difference: $($TimeDifference.TotalMinutes) minutes"
                Write-Host "Source IP 1: $($Current.SourceIP)"
                Write-Host "Source IP 2: $($Next.SourceIP)"
                Write-Host "Connection Type: $($Next.ConnectionType)"
                Write-Host "Action: Investigate VPN/proxy context before escalating."
                Write-Host ""
            } else {
                Write-Host "IMPOSSIBLE TRAVEL ALERT" -ForegroundColor Red
                Write-Host "User: $($Current.Username)"
                Write-Host "From: $($Current.City), $($Current.Country)"
                Write-Host "To:   $($Next.City), $($Next.Country)"
                Write-Host "First Login: $($Current.Timestamp)"
                Write-Host "Second Login: $($Next.Timestamp)"
                Write-Host "Time Difference: $($TimeDifference.TotalMinutes) minutes"
                Write-Host "Source IP 1: $($Current.SourceIP)"
                Write-Host "Source IP 2: $($Next.SourceIP)"
                Write-Host "Connection Type: $($Next.ConnectionType)"
                Write-Host "Reason: Different geographic locations within the detection threshold."
                Write-Host ""
            }
        }
    }
}

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Detection scan complete." -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
