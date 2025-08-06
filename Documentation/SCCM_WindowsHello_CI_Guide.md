# SCCM CI + Baseline Deployment for Windows Hello (SCCM Only – No GPO)

## Objective
Enable Windows Hello (PIN) + Biometrics on Windows 10/11 using SCCM CI + Baseline. No GPO required.

## Scripts Used
- `CI_DiscoveryScript.ps1`: Checks if registry keys are set
- `CI_RemediationScript.ps1`: Sets the required registry keys

## Steps in SCCM
1. Create Configuration Item with both scripts and a rule that returns `"Compliant"`
2. Create Configuration Baseline, add the CI
3. Create Device Collection (manual direct rule for testing)
4. Deploy Baseline to test collection
5. Monitor `CIAgent.log` and `DCMReporting.log`