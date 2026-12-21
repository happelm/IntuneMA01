---
title: 'Lab 2.2 – Trace a policy to the registry'
lab:
    title: 'Lab 2.2 – Trace a policy to the registry'
    module: 'Day 2 – Update, configure, protect, check'
---

# Lab 2.2 – Trace a policy to the registry

**Estimated time:** 20 minutes

**Goal:** Follow one user setting and one device setting from the portal into the registry.

1. Intune admin center → Devices → Manage devices → Configuration → Create → New policy → Windows 10 and later → Settings catalog. Create two policies:

   | Policy | Setting | Value | Assign to |
   |---|---|---|---|
   | `etcX-User` | Administrative Templates → Control Panel → Personalization → **Prevent changing theme (User)** | Enabled | `studentXusers` |
   | `etcX-Device` | Start → **Hide Recently Added Apps (Device)** | Hide | `studentXdevices` |
   | `etcX-Device` | Config Refresh | Enabled, cadence 30 minutes | (same policy) |

2. CL3: sync (Settings → Accounts → Access work or school → your account → Info → Sync).
3. CL3, elevated: `regedit` → `HKLM\SOFTWARE\Microsoft\PolicyManager\current` – find both values.
4. Intune admin center: open both policies and check the per-setting status for CL3.

### Checkpoint

- [ ] `HideRecentlyAddedApps` = `1` under `HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\Start`
- [ ] Both policies **Succeeded** on CL3

**Note:** Config Refresh is a setting of the MDM client itself (DMClient CSP), not a Policy CSP setting – you will not find it under `PolicyManager`. `Hide Recently Added Apps` only changes the Start menu after a restart; the registry value is there right after the sync.

**Why:** The sync status in the portal is a service view. The registry shows what the device actually applied. `PolicyManager\providers\<GUID>\default\Device\<area>` holds the values Intune sent – the GUID is one of the enrollment GUIDs under `HKLM\SOFTWARE\Microsoft\Enrollments`. `PolicyManager\current\device` holds the merged result that Windows applies.
