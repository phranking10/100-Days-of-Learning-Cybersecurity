# Day 2 Investigation Report — Impossible Travel Detection

## Incident Type
Authentication anomaly / suspected impossible travel

## Environment
Controlled Windows + Kali cybersecurity lab.

## Detection Window
2 hours.

## Findings

### cyberuser01
Lagos → London in 30 minutes. Connection type: Direct.
Classification: **Suspicious / impossible-travel pattern.**

### cyberuser03
Lagos → New York in 15 minutes. Connection type: Direct.
Classification: **Suspicious / impossible-travel pattern.**

### cyberuser05
Lagos → London in 20 minutes. Connection type: VPN.
Classification: **Possible VPN false positive.**

Recommended action: investigate VPN/proxy context before escalating as account compromise.

## Detection Tuning

The initial detector treated every different-location login under two hours as the same alert. The tuned detector checks the `ConnectionType` field and changes the classification when the next event is marked as VPN.

## Analyst Lesson

Impossible travel is a detection signal, not proof of compromise. Analysts should correlate it with VPN/proxy usage, MFA results, device information, password changes, privilege changes, unusual application access, and other activity from the source IP.

## Conclusion

The lab demonstrated detection creation, testing, false-positive analysis, and alert tuning using a controlled authentication dataset.
