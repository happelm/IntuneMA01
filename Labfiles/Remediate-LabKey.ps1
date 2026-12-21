# Lab 1.4 - remediation script of the remediation etcX-Reg

$Key = 'HKLM:\SOFTWARE\IntuneLab'

try {
    New-Item -Path $Key -Force -ErrorAction Stop | Out-Null
    Write-Output "Key $Key created"
    exit 0
}
catch {
    Write-Error $_
    exit 1
}
