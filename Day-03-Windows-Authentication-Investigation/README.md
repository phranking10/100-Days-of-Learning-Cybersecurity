# Day 3 — Windows RDP Authentication Investigation

## Objective

Investigate successful Windows Remote Desktop Protocol (RDP)
authentication using Windows Security Event ID 4624.

The lab demonstrates how a SOC analyst can identify successful
remote logons and extract important authentication details.

## Lab Environment

- Windows Server: CYBER-DC01
- Domain: CYBERSECURITY
- Test Account: cyberuser02
- RDP source: Main Windows workstation
- Source IP recorded by Windows: 192.168.232.1

## Detection Logic

The detection searches Windows Security logs for:

- Event ID 4624
- Logon Type 10

Event ID 4624 indicates a successful logon.

Logon Type 10 indicates a RemoteInteractive logon, commonly
associated with Remote Desktop Protocol (RDP).

## Detection Result

Observed successful RDP authentication:

    Time:           08/25/2026 15:11:04
    User:           cyberuser02
    Domain:         CYBERSECURITY
    Logon Type:     10
    Authentication: Negotiate
    Source IP:      192.168.232.1
    Workstation:    CYBER-DC01

## Investigation

The authentication was generated intentionally inside a controlled
cybersecurity lab. The main Windows workstation established an RDP
connection to CYBER-DC01 using the cyberuser02 test account.

Windows recorded the successful authentication as Event ID 4624
with Logon Type 10.

The PowerShell detection script successfully identified the event
and extracted the relevant investigation fields.

## Security Relevance

Successful RDP logons are important authentication events for
security monitoring. A legitimate RDP login may be normal
administrative activity, while an unexpected RDP login can indicate
unauthorized remote access or compromised credentials.

Important fields include:

- Username
- Timestamp
- Source IP
- Logon Type
- Authentication Package
- Workstation

A 4624 event by itself does not prove compromise; additional
context and correlation are required.

## Limitations

This is a controlled lab detector, not a production SIEM rule.
Production monitoring should correlate authentication events with
asset ownership, approved administrative activity, VPN usage,
source reputation, account privilege, and other telemetry.

## Status

**Day 3/100 — COMPLETE**

Skills demonstrated:

- Windows Security Event Logs
- Event ID 4624
- RDP authentication
- Logon Type 10
- Authentication investigation
- PowerShell log analysis
- Basic SOC detection development
