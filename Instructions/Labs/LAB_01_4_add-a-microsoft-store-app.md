---
title: 'Lab 1.4 – Add a Microsoft Store app'
lab:
    title: 'Lab 1.4 – Add a Microsoft Store app'
    module: 'Day 1 – Lifecycle, apps, scripts'
---

# Lab 1.4 – Add a Microsoft Store app

**Estimated time:** 15 minutes

> **Draft:** This lab is new in this environment. If a step behaves differently, tell the trainer.

**Goal:** Offer a Microsoft Store app to your users in the Company Portal and install it on CL3 as the user.

1. Intune admin center → Apps → Windows → Create → **Microsoft Store app (new)** → **Search the Microsoft Store app (new)**: search for `Microsoft To Do` and select it.
2. App information: name `etcX-Microsoft To Do`, install behavior **User**.
3. Assign it as **Available for enrolled devices** to `studentXusers`.
4. CL3: open the **Company Portal** as `etcX` → Apps: find `etcX-Microsoft To Do` and install it. If it is not listed yet, select **Sync** in Company Portal → Settings and wait a few minutes.
5. Intune admin center → Apps → `etcX-Microsoft To Do` → **User install status** and **Device install status**: find CL3.

### Checkpoint

- [ ] `etcX-Microsoft To Do` is listed in the Company Portal on CL3
- [ ] The app is installed on CL3 and starts
- [ ] The install status in the Intune admin center shows CL3

**Note:** Store apps don't need packaging and no detection rule – the Microsoft Store delivers the package, and the Intune Management Extension handles the install. The app is the same one users get from the Store, so its update cadence is the publisher's.

**Why Available and not Required:** Available apps wait for the user in the Company Portal. Required apps install without asking – use Required for apps every device needs, Available for apps only some users need.

<!-- New for IntuneMA01 (MDDMI Lab 3.1 step 2 style). VERIFY: Microsoft To Do still in the Store app (new) search, IME log of the install (AppWorkload.log). -->
