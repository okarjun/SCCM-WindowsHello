# CI_DiscoveryScript.ps1
# ------------------------
# This script checks whether the required registry keys for enabling
# Windows Hello PIN and Biometrics are correctly set on the client.
# It returns "Compliant" or "Non-Compliant" for SCCM evaluation.

$bio = Get-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics" -Name Enabled -ErrorAction SilentlyContinue
$face = Get-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures" -Name Enabled -ErrorAction SilentlyContinue
$pin = Get-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" -Name AllowDomainPINLogon -ErrorAction SilentlyContinue
$whfb = Get-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\PassportForWork" -Name Enabled -ErrorAction SilentlyContinue

if ($bio.Enabled -eq 1 -and $face.Enabled -eq 1 -and $pin.AllowDomainPINLogon -eq 1 -and $whfb.Enabled -eq 1) {
    return "Compliant"
} else {
    return "Non-Compliant"
}
