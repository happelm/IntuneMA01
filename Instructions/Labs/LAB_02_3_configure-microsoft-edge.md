---
title: 'Lab 2.3 – Configure Microsoft Edge'
lab:
    title: 'Lab 2.3 – Configure Microsoft Edge'
    module: 'Day 2 – Update, configure, protect, check'
---

# Lab 2.3 – Configure Microsoft Edge

**Estimated time:** 20 minutes

> **Draft:** This lab is new in this environment. If a step behaves differently, tell the trainer.

**Goal:** Configure Microsoft Edge on CL3 with one device policy and one user policy from the settings catalog, and check on the client which policy came from where.

1. Intune admin center → Devices → Manage devices → Configuration → Create → New policy → **Windows 10 and later** → **Settings catalog**: profile `etcX-Edge Device`. Add settings → search `Edge`, category **Microsoft Edge** (settings without `(User)` in the name):

   | Setting | Value |
   |---|---|
   | Show Home button on toolbar | **Enabled** |
   | Configure the home page URL | **Enabled**, `https://learn.microsoft.com/intune` |
   | Set the new tab page as the home page | **Disabled** |
   | Block access to a list of URLs | **Enabled**, `www.example.com` |

   Assign it to `studentXdevices`.
2. Create a second profile `etcX-Edge User` with one setting from the `(User)` settings:

   | Setting | Value |
   |---|---|
   | Enable favorites bar (User) | **Enabled** |

   Assign it to `studentXusers`.
3. CL3: sync (Settings → Accounts → Access work or school → your account → Info → **Sync**).
4. CL3: open Microsoft Edge → `edge://policy` → **Reload policies**. Find `ShowHomeButton`, `HomepageLocation`, `HomepageIsNewTabPage`, `URLBlocklist` and `FavoritesBarEnabled` and read the columns **Policy value**, **Applies to** (device or user) and **Source**.
5. CL3: open `https://www.example.com` – Edge blocks it. Select the Home button – it opens the URL from step 1.
6. CL3, elevated PowerShell – where the values land in the registry:

   ```powershell
   Get-ItemProperty HKLM:\SOFTWARE\Policies\Microsoft\Edge
   Get-ItemProperty HKCU:\SOFTWARE\Policies\Microsoft\Edge
   ```

7. Intune admin center: open both profiles and check the per-setting status for CL3.

### Checkpoint

- [ ] `edge://policy` shows the five policies with source **Platform**, four for the machine, one for the user
- [ ] `www.example.com` is blocked, the Home button opens your URL, the favorites bar is visible
- [ ] Both profiles report **Succeeded** for CL3

**Note:** The Edge settings in the settings catalog are ADMX-backed: Intune delivers them like a Group Policy, and Edge reads them from the same `Policies` key a GPO writes to. Settings without `(User)` apply to the device, even if nobody is signed in; `(User)` settings apply to the signed-in user. Source: [Configure Microsoft Edge policy settings in Microsoft Intune](https://learn.microsoft.com/intune/device-configuration/settings-catalog/configure-edge).

**Why two home page settings:** `HomepageLocation` only sets the URL. By default the Home button still opens the new tab page, and the user can switch between the two. Only `HomepageIsNewTabPage` = **Disabled** forces the Home button to your URL. The pages Edge opens at startup are a separate policy (`RestoreOnStartup` + `RestoreOnStartupURLs`). Source: [HomepageLocation](https://learn.microsoft.com/deployedge/microsoft-edge-policies/homepagelocation).

**Note:** `edge://policy` is the quickest check on a client: it shows every policy Edge applies, where it came from and whether it has an error.

**Why the policy names:** The settings catalog shows the display name, `edge://policy` and the [Microsoft Edge policy reference](https://learn.microsoft.com/deployedge/microsoft-edge-policies) use the policy name (`HomepageLocation`). Search the reference by either.

<!-- New for IntuneMA01 (Michael 2026-11-25: build Edge policies as a lab). VERIFY on CL3: exact settings catalog display names, edge://policy "Source" value for MDM (Platform), registry location of MDM-delivered Edge policies (HKLM/HKCU\SOFTWARE\Policies\Microsoft\Edge). -->
