---
title: 'Lab 2.4 – Endpoint security policies'
lab:
    title: 'Lab 2.4 – Endpoint security policies'
    module: 'Day 2 – Update, configure, protect, check'
---

# Lab 2.4 – Endpoint security policies

**Estimated time:** 35 minutes

**Goal:** Create the core endpoint security policies for CL3 in one block, check the BitLocker state the device already has and check the policy status.

**Why:** Endpoint security policies are the single place for security settings. A setting that is configured in two places is a conflict, and a conflict means the setting is not applied.

Create all policies in Intune admin center → Endpoint security, platform **Windows**, assigned to `studentXdevices`.

## Part A – Create the policies

1. **Antivirus** → Create Policy → Windows → **Microsoft Defender Antivirus**: policy `etcX-AV`.

   | Setting | Value |
   |---|---|
   | Allow Realtime Monitoring | **Allowed** |
   | Allow Behavior Monitoring | **Allowed** |
   | Allow Cloud Protection | **Allowed** |
   | Cloud Block Level | **High** |
   | Submit Samples Consent | **Send safe samples automatically** |
   | Excluded Paths | `C:\Source` |

2. **Attack surface reduction** → Create Policy → Windows → **Attack Surface Reduction Rules**: policy `etcX-ASR Audit`.

   | Setting | Value |
   |---|---|
   | Block all Office applications from creating child processes | **Audit** |
   | Block credential stealing from the Windows local security authority subsystem | **Audit** |

   Leave every other rule **Not configured**.

3. **Account protection**: don't create a policy here, only look. Open the trainer policy `Win All Users are Remote Desktop Users on Hyper-V VMs` → Properties:

   | Setting | Value |
   |---|---|
   | Local group | **Remote Desktop Users** |
   | Group and user action | **Add (Update)** |
   | User selection type | **Manual** |
   | Selected users | `S-1-5-11` (Authenticated Users) |

   It lets every course user sign in to the Hyper-V VMs with enhanced session. A device takes only **one** local user group membership policy: a second one assigned to CL3 is a conflict, and Intune sends neither – the enhanced session for other users would stop working.

4. On CL3, open PowerShell in `C:\Toolbox\Firewall` (from Lab 0.1, source: [Toolbox/Security/Firewall](https://github.com/happelm/IntuneMA01/tree/main/Toolbox/Security/Firewall)) and look at the request body first. Nothing is created and you don't sign in:

   ```powershell
   PowerShell.exe -ExecutionPolicy Bypass -File .\New-IntuneFirewallRulePolicy.ps1 -OutputJsonOnly
   ```

   The rule file `DomainProfileRules.json` holds 13 inbound management rules (ping, SMB, RDP, WinRM, WMI, remote event log, services, scheduled tasks, firewall). Each rule has `%MANAGEMENT%` as remote address. `-ManagementAddress` replaces that placeholder: an IP, a subnet like `10.0.0.0/24`, a range, or a keyword like `LocalSubnet` (the default). In production you put the subnet of your admin jump hosts there.

5. Create the policy and assign it in one go. Sign in with your `etcX` account and confirm tenant and account when the script asks:

   ```powershell
   PowerShell.exe -ExecutionPolicy Bypass -File .\New-IntuneFirewallRulePolicy.ps1 -PolicyName "etcX-Firewall Rules" -ManagementAddress LocalSubnet -AssignmentGroupName studentXdevices
   ```

   **Alternative:** the [Firewall rule builder](https://happelm.github.io/IntuneMA01/Toolbox/Builders/firewall-rule-builder.html) builds your own rule file from rule groups in the browser. Pass it with `-RuleFile`.

## Part B – BitLocker: check what is already there

CL3 encrypts its OS drive automatically (Windows device encryption on Entra join), so you don't deploy a BitLocker policy in this lab. A policy deployed afterwards would not change the encryption method of a drive that is already encrypted.

6. On CL3, in an elevated PowerShell:

   ```powershell
   manage-bde -status C:
   Get-BitLockerVolume -MountPoint C: | Select-Object MountPoint, VolumeStatus, EncryptionMethod, EncryptionPercentage, ProtectionStatus, KeyProtector
   ```

7. Intune admin center → Devices → Windows → CL3-yourname → **Recovery keys**: the key ID shown here must match the ID of the `RecoveryPassword` protector on the client.
8. Devices → Monitor → **Encryption report**: find CL3 and open it. Read **Encryption readiness** and **Encryption status**.

## Check the status

9. Sync CL3 (Settings → Accounts → Access work or school → Info → **Sync**) and wait until all three policies show **Succeeded** under Endpoint security → the policy → Device and user check-in status.

### Checkpoint

- [ ] `etcX-AV`, `etcX-ASR Audit` and `etcX-Firewall Rules` show **Succeeded** for CL3
- [ ] OS drive **Fully Encrypted**, protection **On**, recovery key ID in Intune matches the client

**Note:** **Add (Replace)** in local user group membership removes every member that is not in the policy, including accounts you still need, for example a Windows LAPS account. Use **Add (Update)**, and put all local group rules of a device into one policy.

**Note:** The firewall rules apply to the **Domain** profile only. CL3 is Entra joined and not a domain member, so Windows never uses the Domain profile there: the rules arrive and show in the store but don't open any port on CL3. The rule file is built for hybrid joined devices, where the Domain profile is active in the company network.

**Why audit first:** ASR rules in **Block** break line-of-business apps that do exactly what the rule blocks. Run them in **Audit**, read the events (Event Viewer → Microsoft → Windows → Windows Defender → Operational, event ID 1122 for audit) or the ASR report, then switch rule by rule to **Block**.

<!-- Sources: Learn – Settings for Microsoft Defender Antivirus policy in Microsoft Intune for Windows devices (Cloud block level High/High plus); Attack surface reduction rules reference (GUIDs, 0 off / 1 block / 2 audit / 6 warn, event 1121 block / 1122 audit); Manage local groups with Intune account protection policy (Add (Update) / Add (Replace)); checked 2026-11-20. -->
<!-- Sources: Learn – Policy CSP LocalUsersAndGroups, FAQ ("Can I apply more than one LocalUserAndGroups policy/XML to the same device? No ... conflict in Intune"); Account protection policy (conflicting settings aren't sent); checked 2026-11-21. Michael 2026-11-21: participant policy etcX-Local Admins dropped (conflict with trainer RDP policy; participants are admins anyway). -->
