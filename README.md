# Ezke: A Simple Meta Quest Anti-Root Bypasser Made by TTECHYXD

# Standalone Meta Quest Termux Frida Setup

A one-command Termux setup script for rooted Meta Quest headsets. Installs pre-built Frida (`frida` + `frida-python`), configures `/data/local/tmp/frida-server`, creates `sillybypass.js` for `com.oculus.appsafety`, and sets up the `sb` and `setupsb` shortcuts—no PC required.

## Prerequisites
1. A **rooted** Meta Quest headset (Magisk).
2. **Termux** installed from [F-Droid](https://f-droid.org/en/packages/com.termux/) or [GitHub](https://github.com/termux/termux-app) *(do not use the outdated Google Play Store version)*.

## One-Line Installation
Open **Termux** on your headset and paste this command:

```bash
curl -sL https://github.com/Jarrox33/Ezke -o ~/setupsb.sh && bash ~/setupsb.sh && source ~/.bashrc
```

* When **Magisk** pops up asking for Superuser permission for Termux, tap **Grant** or if that doesn't work, go to your Magisk, go to the "Superuser" Section, then turn on Superuser for (SharedUID) Termux. 

## Daily Usage (After Rebooting)
Frida runs in memory and resets when the headset restarts. To activate it:
1. Open **Termux** (make sure your prompt ends with `$`, not `#`).
2. Type `sb` and press **Enter**:
   ```bash
   sb
   ```
3. Launch your VR game and wait until you load into the lobby.

## Preventing Mid-Game Crashes
* **Close Frida after loading into the lobby:** Once your game connects and you are in the lobby, switch back to Termux, type `exit`, and stop `frida-server` to free up RAM and avoid in-game anti-cheat detection:
  ```bash
  su -c "pkill -f frida-server"
  ```
* **Use Magisk DenyList:** In Magisk **Settings**, enable **Zygisk** and **Enforce DenyList**, add your VR games under **Configure DenyList**, and reboot.
* **Close extra 2D windows:** Close unused browser tabs and background panels before launching a heavy VR title.

## Commands Reference

| Command | What It Does |
| :--- | :--- |
| `sb` | Starts `/data/local/tmp/frida-server` as root and attaches `sillybypass.js` to `com.oculus.appsafety`. |
| `setupsb` | Re-runs `~/setupsb.sh` to repair or update the installation. |
