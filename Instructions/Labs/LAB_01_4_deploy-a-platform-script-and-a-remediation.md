---
title: 'Lab 1.4 – Deploy a platform script and a remediation'
lab:
    title: 'Lab 1.4 – Deploy a platform script and a remediation'
    module: 'Day 1 – Lifecycle, apps, scripts'
---

# Lab 1.4 – Deploy a platform script and a remediation

**Estimated time:** 25 minutes

**Goal:** Deploy a platform script and a remediation to CL3 and read the result in the portal.

## Platform script

1. Intune admin center → Devices → Scripts and remediations → Platform scripts → Add → Windows 10 and later: platform script `etcX-Folder` with `createtestfolder.ps1` (`C:\Labfiles` on CL3) from the [Labfiles](https://github.com/happelm/IntuneMA01/tree/main/Labfiles), assigned to `studentXdevices`:

   | Setting | Value |
   |---|---|
   | Run this script using the logged on credentials | No (runs as System) |
   | Enforce script signature check | No |
   | Run script in 64-bit PowerShell host | No |

2. CL3: sync (Settings → Accounts → Access work or school → your account → Info → **Sync**). After a few minutes `C:\TestFolder` exists.

## Remediation

3. In `Detect-LabKey.ps1` and `Remediate-LabKey.ps1` from the Labfiles, replace `etcX` with your prefix. Read both: which exit code means compliant, which one starts the remediation?
4. Intune admin center → Devices → Scripts and remediations → Remediations → **Create script package**: `etcX-Reg` with both scripts, assigned to `studentXdevices`, schedule **Hourly**:

   | Setting | Value |
   |---|---|
   | Run this script using the logged-on credentials | No |
   | Enforce script signature check | No |
   | Run script in 64-bit PowerShell | Yes |

5. Do not wait for the schedule: Intune admin center → Devices → All devices → `CL3-yourname` → … → **Run remediation** → `etcX-Reg`.
6. CL3: after a few minutes `HKLM\SOFTWARE\etcX\Lab` exists.
7. Intune admin center → Remediations → `etcX-Reg` → Device status: add the columns for the detection output before and after the remediation.

### Checkpoint

- [ ] `C:\TestFolder` exists on CL3, `etcX-Folder` reports success for CL3
- [ ] `HKLM\SOFTWARE\etcX\Lab` exists on CL3
- [ ] Device status of `etcX-Reg` shows **Issue fixed** with the output of both detection runs

**Note:** Detection exits with `1` when the key is missing – only exit code `1` starts the remediation.

**Why 64-bit:** A 32-bit PowerShell host writes `HKLM\SOFTWARE` to `HKLM\SOFTWARE\WOW6432Node`. The remediation would then fix a different key than the one you check.
