---
title: 'Lab 2.6 – Offboard CL4 with retire and wipe'
lab:
    title: 'Lab 2.6 – Offboard CL4 with retire and wipe'
    module: 'Day 2 – Update, configure, protect, check'
---

# Lab 2.6 – Offboard CL4 with retire and wipe

**Estimated time:** 25 minutes

> **Draft:** This lab is new in this environment. If a step behaves differently, tell the trainer.

**Goal:** Pick the right offboarding action for a scenario, wipe CL4 and follow the action until CL4 is back in the Autopilot OOBE.

> **Run this lab last.** CL4 is reset to factory settings. The trainer restores the VM afterwards.

## Part A – Pick the action

1. Intune admin center → Devices → Windows → `CL4-yourname`: look at the actions in the top row – **Retire**, **Wipe**, **Delete**, **Fresh Start**, **Autopilot Reset** (only some are offered for this device). For each scenario, decide which action you would use:

   | Scenario | Your action |
   |---|---|
   | An employee leaves, the corporate laptop goes to a new colleague | |
   | A laptop is lost or stolen | |
   | A personal device (BYOD) leaves the company | |
   | A device has a broken mainboard and goes back to the vendor | |

   Compare with the solution below.

## Part B – Wipe CL4

2. Before you wipe: `CL4-yourname` → **Recovery keys** – in production you save the BitLocker recovery key and any local admin credentials first.
3. `CL4-yourname` → **Wipe**. Leave both options cleared (**Wipe device, but keep enrollment state and associated user account** and **Wipe device, and continue to wipe even if device loses power**) and confirm.
4. CL4: sync (Settings → Accounts → Access work or school → your account → Info → **Sync**) so it picks up the action now. CL4 restarts and resets Windows.
5. Intune admin center → Devices → Monitor → **Device actions**: find your wipe and its status. Tenant administration → **Audit logs**: find who started it.
6. When CL4 is back in OOBE, look at the first screens: the device is still registered in Windows Autopilot and gets `etcX-Autopilot` again. Don't sign in – turn CL4 off.
7. Windows Autopilot → **Devices**: CL4 is still listed. Read the [Autopilot deregistration](https://learn.microsoft.com/autopilot/registration-overview#deregister-from-windows-autopilot-using-intune) order: Intune object first, then the Autopilot registration, then the Entra device. **Don't** deregister your CL4 in class.

### Checkpoint

- [ ] You picked an action for each scenario and can say why
- [ ] The wipe of CL4 shows in Device actions and in the audit log
- [ ] CL4 came back to the Autopilot OOBE

<details markdown="1">
<summary>Solution Part A</summary>

| Scenario | Action | Why |
|---|---|---|
| Laptop goes to a new colleague | **Wipe** (Autopilot provisions it again) or **Autopilot Reset** | Removes all data of the previous user, the registration stays |
| Lost or stolen | **Wipe**, optionally *continue even if device loses power* | Factory reset as soon as it checks in |
| BYOD leaves | **Retire** | Removes company apps, settings, profiles and certificates, keeps personal data |
| Mainboard replaced, back to vendor | **Wipe**, then delete the Intune object, the Autopilot registration and the Entra device | A new mainboard is a new hardware hash |

</details>

**Note:** Retire on a Microsoft Entra joined device unjoins it from Entra – afterwards nobody can sign in with an Entra account, only with a local admin account. Win32 apps installed by the Intune Management Extension and Microsoft 365 Apps are **not** uninstalled by a retire. Source: [Device action: retire](https://learn.microsoft.com/intune/device-management/actions/retire).

**Note:** Retiring or deleting the Intune object of an Entra joined device with BitLocker suspends BitLocker on the OS volume – save the recovery key first. Source: same article.

**Note:** A device that is offline stays in **Wipe pending** or **Retire pending** until it checks in. Source: [Troubleshooting device actions](https://learn.microsoft.com/troubleshoot/mem/intune/device-management/troubleshoot-device-actions#wipe-and-retire-actions).

<!-- New for IntuneMA01. Learn: device-management/actions/retire (Windows table: Entra joined -> unjoined, record removed unless Autopilot-registered, M365 Apps not removed, IME Win32 apps not uninstalled on unenrolled devices), actions/wipe (options, doWipe/doWipePersistUserData/doWipeProtected), troubleshoot-device-actions (pending, audit log). VERIFY in class: wipe duration on the CL4 VM, which actions the portal offers for an Autopilot device, Device actions report path. -->
