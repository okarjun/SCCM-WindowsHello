# Enable Biometrics
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics" -Name "Enabled" -Type DWord -Value 1

# Enable Facial Recognition
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures" -Name "Enabled" -Type DWord -Value 1

# Enable Fingerprint
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FingerprintFeatures" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FingerprintFeatures" -Name "Enabled" -Type DWord -Value 1

# Enable Sign-in options (Hello)
New-Item -Path "HKLM:\SOFTWARE\Microsoft\PolicyManager\default\Settings\AllowSignInOptions" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\PolicyManager\default\Settings\AllowSignInOptions" -Name "value" -Value 1 -Type DWord

# Restart biometric service
Restart-Service -Name "WbioSrvc" -Force
