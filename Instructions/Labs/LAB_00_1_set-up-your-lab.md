---
title: 'Lab 0.1 – Set up your lab'
lab:
    title: 'Lab 0.1 – Set up your lab'
    module: 'Day 1 – Lifecycle, apps, scripts'
---

# Lab 0.1 – Set up your lab

**Estimated time:** 20 minutes

**Goal:** Bring CL3 into the training tenant and into your device group, named so that everybody can find it, sign in with Windows Hello and copy the course files to CL3.

**Leave CL4 turned off.** CL4 comes in with Windows Autopilot in [Lab 1.1](LAB_01_1_deploy-cl4-with-windows-autopilot.html).

1. Get your user `etcX` and your number X from the trainer.
2. Start CL3. OOBE begins: select your region and keyboard layout, skip the second keyboard layout.
3. The network connects automatically. If Windows checks for updates, wait until it is done.
4. When OOBE asks for the device name, enter `CL3-yourname` and select **Next**. The client restarts.
5. Select **Set up for work or school** and sign in with `etcX` – this joins the client to Microsoft Entra ID. Complete MFA.
6. Choose any privacy settings.
7. Set up Windows Hello with a PIN when Windows asks for it.

   > **Wait with the enhanced session until your PIN is set up:** Hyper-V may show a window with a **screen resolution slider** (enhanced session). Close it for now and don't select **Connect** yet – Connect switches the console to an RDP connection, and the Windows Hello PIN setup fails over RDP. Once the PIN works, you can use the enhanced session (for example for copy and paste). If you already connected: View → **Enhanced Session** (clear the checkmark), then set up the PIN again.

8. Entra admin center → Groups → `studentXdevices` → Members: add `CL3-yourname`.
9. From now on, every object you create in the tenant starts with `etcX-`.
10. On CL3, get all scripts and lab files of this course in one go. Open Windows PowerShell and run:

    ```powershell
    $zip = "$env:TEMP\IntuneMA01.zip"
    Invoke-WebRequest https://github.com/happelm/IntuneMA01/archive/refs/heads/main.zip -OutFile $zip -UseBasicParsing
    Expand-Archive $zip "$env:TEMP\IntuneMA01" -Force
    New-Item C:\Toolbox, C:\Labfiles -ItemType Directory -Force | Out-Null
    Get-ChildItem "$env:TEMP\IntuneMA01\IntuneMA01-main\Toolbox" -Directory -Exclude Builders |
        Get-ChildItem -Directory | Copy-Item -Destination C:\Toolbox -Recurse -Force
    Copy-Item "$env:TEMP\IntuneMA01\IntuneMA01-main\Labfiles\*" C:\Labfiles -Recurse -Force
    Get-ChildItem C:\Toolbox, C:\Labfiles -Recurse -File | Unblock-File
    Get-ChildItem C:\Toolbox, C:\Labfiles
    ```

    The folders of the [Toolbox](https://github.com/happelm/IntuneMA01/tree/main/Toolbox) land directly under `C:\Toolbox` (`C:\Toolbox\Win32Pipeline`, `C:\Toolbox\Firewall`), the [Labfiles](https://github.com/happelm/IntuneMA01/tree/main/Labfiles) under `C:\Labfiles`.

### Checkpoint

- [ ] `dsregcmd /status` on CL3: `AzureAdJoined : YES`
- [ ] CL3 listed in Intune admin center → Devices → Windows
- [ ] CL3 is a member of `studentXdevices`
- [ ] Sign-in with your Windows Hello PIN works on CL3
- [ ] `C:\Toolbox\Win32Pipeline` and `C:\Labfiles` exist on CL3

**If CL3 is joined but not in Intune:** MDM auto-enrollment did not run. Run `C:\Labfiles\Autoenroll.ps1` in an elevated PowerShell (or download it from the [Labfiles](https://github.com/happelm/IntuneMA01/tree/main/Labfiles) if step 10 failed). The script writes the Intune enrollment URLs to `HKLM\SYSTEM\CurrentControlSet\Control\CloudDomainJoin\TenantInfo\<tenant ID>` and starts the enrollment with `deviceenroller.exe /c /AutoEnrollMDM` – the device enrolls as corporate device. Check the checkpoint again after a few minutes.

**Note:** A computer name has at most 15 characters – shorten `yourname` if needed. Your roles only reach devices whose name matches the lab naming pattern, so keep the `CL3-` / `CL4-` prefix.

**Why:** Every assignment in the following labs targets `studentXdevices` or `studentXusers`. A device that is not in your group gets nothing.
