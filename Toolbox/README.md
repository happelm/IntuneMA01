# Toolbox

Scripts used in the labs. Lab 0.1 copies every folder below `Apps` and `Security` to `C:\Toolbox` on CL3.

| Folder | Lab | Purpose |
|---|---|---|
| [Apps/Win32Pipeline](Apps/Win32Pipeline) | – (optional) | `New-IntuneWin32AppFromFolder.ps1`: one app folder with an `app.json` becomes a Win32 app in Intune |
| [Security/Firewall](Security/Firewall) | 2.4 | `New-IntuneFirewallRulePolicy.ps1`: firewall rule policy from a JSON rule file |
| [Builders/firewall-rule-builder.html](Builders/firewall-rule-builder.html) | 2.4 | Builds your own rule file in the browser |
| [Builders/shortcut-builder.html](https://happelm.github.io/IntuneMA01/Toolbox/Builders/shortcut-builder.html) | 1.2, 1.5 | Desktop and Start menu shortcuts as a remediation or a Win32 app (draft) |
