# Day 2 — Impossible Travel Detection

## Status: Day 2 / 100 — COMPLETE

A controlled cybersecurity detection lab focused on identifying suspicious authentication activity that appears to occur from geographically distant locations within an unrealistic time window.

## Objective

Build and test a small PowerShell detector that reads authentication events, groups them by user, compares consecutive logins, checks the time between different locations, and uses connection context to distinguish direct-login alerts from a possible VPN false positive.

## Detection Logic

Initial lab rule:

```text
Same user + different city + less than 2 hours = suspicious travel pattern
```

Tuned rule:

```text
Suspicious travel pattern + next connection marked VPN
= possible VPN false positive; investigate before escalation
```

## Lab Results

| User | Pattern | Time | Result |
|---|---|---:|---|
| cyberuser01 | Lagos → London | 30 min | 🚨 Impossible travel |
| cyberuser02 | Lagos → Abuja | 2 hr | 🟢 No alert |
| cyberuser03 | Lagos → New York | 15 min | 🚨 Impossible travel |
| cyberuser04 | Lagos → London | 5 hr | 🟢 No alert |
| cyberuser05 | Lagos → London via VPN | 20 min | ⚠️ Possible VPN false positive |

## Important Limitation

This is a training detector, not a production SIEM rule. It does not perform real IP geolocation or calculate actual geographic distance. City and country are controlled test values. Real implementations should enrich source IPs with a trusted geolocation source and consider VPNs, proxies, NAT, MFA, device information, user baselines, successful/failed logons, and other authentication context.

An impossible-travel alert is an investigation signal, not proof of account compromise.

## How to Run

From the `detection` directory:

```cmd
powershell -ExecutionPolicy Bypass -File ".\ImpossibleTravelDetection.ps1"
```

## Skills Demonstrated

- Authentication-log analysis
- Source IP awareness
- Timestamp analysis
- PowerShell automation
- Detection engineering
- False-positive identification
- Alert tuning
- SOC-style investigation
- Evidence collection and documentation

## Status

**Day 2/100 — COMPLETE**
