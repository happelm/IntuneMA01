# Lab 1.4 - detection script of the remediation etcX-Reg
# Exit 1 = issue found (key missing) -> Intune runs the remediation script.

$Key = 'HKLM:\SOFTWARE\IntuneLab'

if (Test-Path -Path $Key) {
    Write-Output "Key $Key exists"
    exit 0
}

Write-Output "Key $Key missing"
exit 1
