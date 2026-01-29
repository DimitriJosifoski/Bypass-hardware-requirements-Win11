# Must run this script as an administrator

# Bypass hardware requirements
New-Item -Path "HKLM:\SYSTEM\Setup\LabConfig" -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\LabConfig" -Name "BypassTPMCheck" -PropertyType DWORD -Value 1 -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\LabConfig" -Name "BypassSecureBootCheck" -PropertyType DWORD -Value 1 -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\LabConfig" -Name "BypassCPUCheck" -PropertyType DWORD -Value 1 -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\LabConfig" -Name "BypassRAMCheck" -PropertyType DWORD -Value 1 -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\LabConfig" -Name "BypassStorageCheck" -PropertyType DWORD -Value 1 -Force | Out-Null
# More hardware bypasses
New-Item -Path "HKLM:\SYSTEM\Setup\MoSetup" -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\MoSetup" -Name "AllowUpgradesWithUnsupportedTPMOrCPU"   -PropertyType DWORD -Value 1 -Force | Out-Null
New-ItemProperty -Path "HKLM:\SYSTEM\Setup\MoSetup" -Name "AllowUpgradesWithUnsupportedRAMOrStorage" -PropertyType DWORD -Value 1 -Force | Out-Null