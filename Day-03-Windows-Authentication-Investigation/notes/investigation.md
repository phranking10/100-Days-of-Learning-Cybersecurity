# Day 3 - Windows RDP Authentication Investigation

## Objective

Investigate successful Windows RDP authentication using Event ID
4624 and Logon Type 10.

## Observed Evidence

A controlled RDP connection was made from the main Windows
workstation to CYBER-DC01 using the `cyberuser02` test account.

Observed event:

- Event ID: 4624
- Time: 08/25/2026 15:11:04
- User: cyberuser02
- Domain: CYBERSECURITY
- Logon Type: 10
- Authentication: Negotiate
- Source IP: 192.168.232.1
- Workstation: CYBER-DC01

## Analyst Interpretation

Event ID 4624 indicates successful authentication. Logon Type 10
indicates a RemoteInteractive logon, commonly associated with RDP.

The event was generated intentionally in a controlled lab and
therefore represents expected activity for this exercise.

The source IP recorded by Windows provides useful context for
determining where the authentication originated.

## Detection

The PowerShell detector parses the XML EventData from recent
Security 4624 events and reports records where LogonType equals 10.

## Note on Duplicate Records

The lab output displayed two matching records with the same
timestamp and user. The detector reports matching Windows events
individually; duplicate-looking records should not automatically be
treated as two separate incidents without further event correlation.

## Security Relevance

Unexpected successful RDP authentication should be investigated,
especially when associated with unfamiliar source addresses,
privileged accounts, unusual times, or preceding failed logons.

A successful 4624 event alone is not proof of compromise.
