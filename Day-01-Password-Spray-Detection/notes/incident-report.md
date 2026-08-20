# Mini Incident Report — Password Spray Simulation

**Date:** 2026-08-17  
**Severity:** Medium (lab simulation)  
**Status:** Closed / Lab Exercise  
**Detection Source:** Windows Security Event Log  
**Primary Event:** 4625 — An account failed to log on

## Summary

A controlled password-spray simulation was performed from the Kali Linux VM
against five dedicated lab accounts: `cyberuser01` through `cyberuser05`.

Five failed network authentication events were observed on the Windows Server/DC
within approximately 58 seconds. All five events originated from the same Kali
source IP, `192.168.232.146`.

## Evidence

| Indicator | Observed value |
|---|---|
| Source IP | `192.168.232.146` |
| Target | `CYBER-DC01` / `192.168.232.144` |
| Event ID | `4625` |
| Logon Type | `3` (network) |
| Authentication | `NTLM` |
| Workstation | `KALI` |
| Accounts targeted | 5 |
| Failed attempts | 5 |
| Time span | ~58 seconds |

## Analyst Assessment

A single failed logon can have many benign explanations. The stronger indicator
here is the correlation of multiple 4625 events from one source IP against
multiple accounts in a short period. That behavior is consistent with password
spraying.

## Detection Logic

The PowerShell detector reviews Event ID 4625 events from the previous 30 minutes,
groups them by source IP, counts unique target accounts, and raises an alert when
one source has failed authentication against at least three unique accounts.

## Recommended Defensive Actions

- Confirm whether the source host is authorized.
- Review the targeted accounts and authentication timestamps.
- Check for successful logons from the same source after the failures.
- Review endpoint and network telemetry for the source host.
- Consider MFA, strong password policy, lockout/risk controls, and centralized
authentication monitoring.

## Lab Limitation

This was an intentionally controlled simulation using isolated lab VMs and
non-production test accounts. The detection threshold is a demonstration value,
not a universal production rule.
