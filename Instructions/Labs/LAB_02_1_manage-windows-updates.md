---
title: 'Lab 2.1 – Manage Windows updates'
lab:
    title: 'Lab 2.1 – Manage Windows updates'
    module: 'Day 2 – Update, configure, protect, check'
---

# Lab 2.1 – Manage Windows updates

**Estimated time:** 45 minutes

> **Draft:** This lab is new in this environment. If a step behaves differently, tell the trainer.

**Goal:** Read how the trainer's Windows Autopatch setup updates your devices, build your own test and broad ring, pause and resume a ring, expedite a security update to CL3 and CL4 and follow it in the reports.

**Why:** Update rings control *when* and *how* a device installs updates. Feature update policies control *which* Windows version it gets. Expedite policies push one security update now, past every deferral.

All steps: Intune admin center → Devices → Windows → **Windows updates**, unless the step says otherwise.

## Part A – Read the trainer's setup

Your CL3 and CL4 are members of the trainer's Windows Autopatch group. Autopatch creates the update rings and the feature update policy for that group – you only look at them.

1. Tenant administration → **Windows Autopatch** → Autopatch groups: open the trainer's group and its deployment rings. Find the group your devices are in.
2. **Update rings**: find the rings Autopatch created. Open the ring of your devices and note quality update deferral, deadline and grace period.
3. **Feature updates**: find the Autopatch feature update policy and the Windows version it holds your devices on.

## Part B – Build your own rings

Your devices already get a ring from Autopatch. A second ring on the same device produces conflicts, so you build your rings **without** an assignment.

4. **Update rings** → Create profile `etcX-Test Ring`:

   | Setting | Value |
   |---|---|
   | Quality update deferral period (days) | 0 |
   | Feature update deferral period (days) | 0 |
   | Microsoft product updates, Windows drivers | Allow (default) |
   | Automatic update behavior | Auto install and restart at maintenance time |
   | Deadline for quality updates (days) | 1 |
   | Grace period (days) | 0 |
   | Auto reboot before deadline | Yes |

   Skip the assignment.
5. Create a second ring `etcX-Broad Ring` with the same settings, but quality update deferral period **10** days. Skip the assignment.
6. `etcX-Test Ring` → **Pause** → **Quality** updates. Look at the ring status, then **Resume** quality updates.

## Part C – Expedite a security update

7. **Quality updates** → Create → **Expedite policy**: name `etcX-Expedite`. In the drop-down, select the most recent update with **B** and **SecurityUpdate** in its name. Days before a required restart is enforced: **1**. Assign it to `studentXdevices`.
8. CL3: Settings → Windows Update → **Check for updates**. If CL3 already has this update or a newer one, nothing happens – the expedite policy only acts on devices that need the update.
9. Reports → **Windows updates** → Reports → **Windows Expedited Update Report** → select `etcX-Expedite` → **Generate report**. Read the state and substate of CL3 and CL4.
10. Devices → Monitor → **Expedited quality update policies with alerts**: check whether your policy has alerts.

## Part D – Reports

11. Reports → **Windows updates** → Summary: read the quality and feature update tables.
12. Devices → Windows → `CL3-yourname`: find the update information of the device (OS version, last check-in).

### Checkpoint

- [ ] You can name the Autopatch ring of your devices and its deadline
- [ ] `etcX-Test Ring` and `etcX-Broad Ring` created without assignment, Test Ring paused and resumed
- [ ] `etcX-Expedite` assigned to `studentXdevices`, CL3 and CL4 listed in the expedited update report

**Note:** A pause lasts up to 35 days, then the ring resumes on its own. **Uninstall** in a paused ring removes only the latest update.

**Note:** In production you assign every ring to its own device group, and the broad ring to all devices excluding the groups of the earlier rings. One device in two rings gets conflicting settings.

**Note:** Feature update, driver update and expedite policies use the Windows Autopatch service and need a Windows license with the Autopatch entitlement, telemetry at **Required** or higher and the Microsoft Account Sign-In Assistant service. Update rings don't. Source: [Manage Windows quality updates](https://learn.microsoft.com/intune/device-updates/windows/manage-quality-updates#prerequisites).

**Why deadline and grace period:** The deadline counts from when the device finds the update, the grace period from when a restart is pending. Whichever ends later is the moment Windows forces the restart.

<!-- New for IntuneMA01: Parts B (rings, pause) from MDDMI Lab 3.3 (tested in own tenants), rings unassigned because CL3/CL4 are in the trainer's Autopatch group (Michael 2026-11-25). Expedite per Learn configure-expedite-policy (report names, states, 0-2 restart days). VERIFY: Autopatch menu path (Tenant administration → Windows Autopatch → Autopatch groups), participant read access to Autopatch groups, expedite policy alongside Autopatch rings. -->
