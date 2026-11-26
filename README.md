# IntuneMA01 – Managing Windows devices with Microsoft Intune

Lab instructions for a two-day workshop: deploy and offboard devices, ship apps and scripts, keep Windows up to date, configure and protect devices, check compliance.

## Labs

### Day 1 – Lifecycle, apps, scripts

Windows Autopilot, offboarding actions, Win32 and Microsoft Store apps, the Enterprise App Catalog, platform scripts and remediations.

| Lab | Title | Time |
|---|---|---|
| 0.1 | [Set up your lab](Instructions/Labs/LAB_00_1_set-up-your-lab.md) | 20 min |
| 1.1 | [Deploy CL4 with Windows Autopilot](Instructions/Labs/LAB_01_1_deploy-cl4-with-windows-autopilot.md) (draft) | 75 min |
| 1.2 | [Build a Win32 app with the pipeline](Instructions/Labs/LAB_01_2_build-a-win32-app-with-the-pipeline.md) | 40 min |
| 1.3 | [Add an app from the Enterprise App Catalog](Instructions/Labs/LAB_01_3_add-an-app-from-the-enterprise-app-catalog.md) | 20 min |
| 1.4 | [Add a Microsoft Store app](Instructions/Labs/LAB_01_4_add-a-microsoft-store-app.md) (draft) | 15 min |
| 1.5 | [Trace a platform script and a remediation](Instructions/Labs/LAB_01_5_trace-a-platform-script-and-a-remediation.md) | 40 min |

### Day 2 – Update, configure, protect, check

Update rings, pause and expedite, configuration profiles and Microsoft Edge, endpoint security (antivirus, attack surface reduction, firewall, BitLocker), compliance and reports, retire and wipe.

| Lab | Title | Time |
|---|---|---|
| 2.1 | [Manage Windows updates](Instructions/Labs/LAB_02_1_manage-windows-updates.md) (draft) | 45 min |
| 2.2 | [Trace a policy to the registry](Instructions/Labs/LAB_02_2_trace-a-policy-to-the-registry.md) | 30 min |
| 2.3 | [Configure Microsoft Edge](Instructions/Labs/LAB_02_3_configure-microsoft-edge.md) (draft) | 20 min |
| 2.4 | [Endpoint security policies](Instructions/Labs/LAB_02_4_endpoint-security-policies.md) | 50 min |
| 2.5 | [Trace a compliance block](Instructions/Labs/LAB_02_5_trace-a-compliance-block.md) | 30 min |
| 2.6 | [Offboard CL4 with retire and wipe](Instructions/Labs/LAB_02_6_offboard-cl4-with-retire-and-wipe.md) (draft) | 25 min |

### Resources

[Intune link collection](https://github.com/happelm/Intune-Resources/blob/main/Intune1Links.md) – Learn articles, blogs and tools.

## About this guide

Each lab lists its goal, the steps at task level (not every click) and a checkpoint you confirm before moving on. Labs marked **draft** are new in this environment – if a step behaves differently, tell the trainer.

- **Steps** say what to do and where. Menu paths use → between levels.
- **Checkpoint** items are the definition of done. If one fails, tell the trainer before you continue – later labs build on your CL3 and CL4.
- **Notes** explain what to expect and where it typically goes wrong.

### Your lab environment

One shared training tenant – your objects carry your number, nobody touches another participant's objects. Your clients join Microsoft Entra ID natively and enroll in Intune.

| System | Role | Note |
|---|---|---|
| Tenant | Shared training tenant of the trainer | You are user `etcX`; your groups are `studentXdevices` and `studentXusers` |
| CL3 | Windows 11 – your main client | Entra joined and enrolled by you in Lab 0.1 as `CL3-yourname` |
| CL4 | Windows 11 – your Autopilot client | Deployed with Windows Autopilot in Lab 1.1 as `CL4-yourname`, wiped in Lab 2.6 |
| DC1, SRV1 | AD DS and member server in `smart.etc` (trainer's pod) | Not used in this workshop |

X is your participant number. Passwords are handed out by the trainer.

### Naming

Every policy, profile, app and script you create starts with `etcX-` (for example `etc3-Edge Device`), so every object is unique and you find your own.

### Course files

[Lab 0.1](Instructions/Labs/LAB_00_1_set-up-your-lab.md) copies the [Toolbox](https://github.com/happelm/IntuneMA01/tree/main/Toolbox) to `C:\Toolbox` and the [Labfiles](https://github.com/happelm/IntuneMA01/tree/main/Labfiles) to `C:\Labfiles` on CL3.

[Shortcut builder](https://happelm.github.io/IntuneMA01/Toolbox/Builders/shortcut-builder.html) (draft) – desktop and Start menu shortcuts with icons, as a remediation that puts them back or as a Win32 app; builds the scripts in your browser.

**Read online:** <https://happelm.github.io/IntuneMA01/>
