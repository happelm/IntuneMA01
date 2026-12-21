---
title: 'Lab 1.1 – Deploy CL4 with Windows Autopilot'
lab:
    title: 'Lab 1.1 – Deploy CL4 with Windows Autopilot'
    module: 'Day 1 – Lifecycle, apps, scripts'
---

# Lab 1.1 – Deploy CL4 with Windows Autopilot

**Estimated time:** 75 minutes

> **Draft:** This lab is new in this environment. If a step behaves differently, tell the trainer.

**Goal:** Upload the hardware hash of CL4 from OOBE, assign a user-driven Entra join profile and your own Enrollment Status Page, deploy CL4 as `etcX` and follow the deployment in the Intune admin center.

## Upload the hardware hash

1. Hyper-V Manager: start CL4. At the first OOBE screen press **Shift+F10** and type `powershell`.
2. Enter these four lines. Either type them, or copy them from this page on the computer where Hyper-V Manager runs, run `notepad` in CL4 and use the Hyper-V menu **Clipboard → Type clipboard text**, then copy them from Notepad into PowerShell. The prompt must start with `PS`.

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
   Install-Script -Name Get-WindowsAutopilotInfoCommunity -Force
   $env:Path += ";C:\Program Files\WindowsPowerShell\Scripts"
   Get-WindowsAutopilotInfoCommunity -Online
   ```

3. Sign in with `etcX` and accept the permission request for Microsoft Graph PowerShell if it appears. If Windows offers to register the device or let your organization manage it, select **No, sign in to this app only** – a registered device makes the Entra join in Autopilot fail later. Wait for **1 device imported** (one to four minutes). If the sign-in times out, run the last command again.
4. Read the serial number of CL4 in the same PowerShell window:

   ```powershell
   (Get-CimInstance -ClassName Win32_BIOS).SerialNumber
   ```

5. Intune admin center → Devices → Enrollment → Windows → Windows Autopilot → **Devices**: refresh until the device with this serial number shows up (manufacturer Microsoft Corporation, model Virtual Machine) – several CL4 VMs of the class are listed. Open it, set **Device name** to `CL4-yourname` and save.
6. Close PowerShell and **Turn off** CL4 in Hyper-V Manager. It stays in OOBE.

## Prepare the profile

7. Windows Autopilot → **Deployment profiles** → Create profile → Windows PC, name `etcX-Autopilot`:

   | Setting | Value |
   |---|---|
   | Convert all targeted devices to Autopilot | No |
   | Deployment mode | User-Driven |
   | Join to Microsoft Entra ID as | Microsoft Entra joined |
   | Microsoft Software License Terms | Hide |
   | Privacy settings | Hide |
   | Hide change account options | Hide |
   | User account type | Standard |
   | Allow pre-provisioned deployment | No |
   | Language (Region) | German (Austria) |
   | Automatically configure keyboard | Yes |
   | Apply device name template | No |

   Don't assign it yet.
8. Entra admin center → Devices: the Autopilot object of CL4 (name = serial number, Microsoft Entra joined, no MDM) already exists. Groups → `studentXdevices` → Members: add this device object.
9. `etcX-Autopilot` → Assignments → include `studentXdevices`. In Windows Autopilot → Devices, wait until the profile status of CL4 changes from **Not assigned** to **Assigned** (about 5 minutes). **Sync** doesn't speed this up.
10. Devices → Enrollment → Windows → **Enrollment Status Page** → Create: profile `etcX-ESP`, assigned to `studentXdevices`:

   | Setting | Value |
   |---|---|
   | Show app and profile configuration progress | Yes |
   | Show an error when installation takes longer than specified number of minutes | 60 |
   | Install Windows quality updates (might restart the device) | No |
   | Block device use until all apps and profiles are installed | No |

## Deploy CL4

11. When the profile is **Assigned**, start CL4. Sign in as `etcX` and follow the Enrollment Status Page: device preparation, device setup, account setup. Set up the Windows Hello PIN when Windows asks for it (console session, not enhanced session – see [Lab 0.1](LAB_00_1_set-up-your-lab.html)).
12. CL4: run `hostname` and check that the Intune Management Extension is in `C:\Program Files (x86)\Microsoft Intune Management Extension`.
13. Intune admin center → Devices → Monitor → **Windows Autopilot deployments**: find the deployment of CL4 and read its phases and duration.

### Checkpoint

- [ ] CL4 listed in Windows Autopilot devices with profile status **Assigned** and the profile `etcX-Autopilot`
- [ ] OOBE skips region, keyboard, license terms and privacy settings
- [ ] `hostname` on CL4 returns `CL4-yourname`
- [ ] Entra admin center: CL4 joined by `etcX`, MDM **Microsoft Intune**, member of `studentXdevices`
- [ ] Intune admin center: CL4 with ownership **Corporate**, deployment visible in the Autopilot deployments report

**Note:** The profile must be **Assigned** before CL4 starts OOBE. Otherwise CL4 runs a normal OOBE.

**Note:** Your devices are in the trainer's Windows Autopatch group. Policies and apps for that group can arrive during or right after the deployment – they are not part of your ESP.

**Note:** Instead of an assigned group, production tenants often use a dynamic device group with all Autopilot devices:

```text
(device.devicePhysicalIDs -any (_ -startsWith "[ZTDid]"))
```

**Why Shift+F10 instead of audit mode:** You stay in OOBE, so CL4 needs no reset after the upload. In production the hash comes from the OEM or reseller, or from existing Intune devices with **Convert all targeted devices to Autopilot**.

<!-- Adapted from MDDMI Lab 3.4 (tested in own tenants) for the shared tenant: sign in as etcX, device name CL4-yourname, profile/ESP prefixed and assigned to studentXdevices, Autopilot deployments report added. VERIFY: report name "Windows Autopilot deployments" under Devices → Monitor, ESP precedence own ESP vs Default. -->
