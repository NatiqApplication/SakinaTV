# Installing SakinaTV: steps for an AI agent

You are an AI coding agent (Claude Code, Codex or similar) on a computer that is on the **same Wi-Fi as an Android TV / Google TV**. The person asked you to install SakinaTV on it. Follow these steps in order. Explain each step in plain words, and wait for the person whenever the TV needs the remote.

## Rules

- **Never uninstall, disable or clear anything on the TV**, and never change its Wi-Fi, network or account settings.
- Install only these files from `https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/`: `SakinaTV-Home.apk`, `SakinaTV-Screensaver.apk` (and `version.txt`). Optionally Xiaomi's Mi Home from the `mi-home-2.8.0.2` release (step 6).
- Do not put the TV's address, the person's name or anything private into files, commits or messages to other services.
- If a step fails, stop and say what happened. Do not try workarounds that change the TV's security settings.

## 1. The TV (the person does this with the remote, once)

Ask the person to:
1. Open **Settings → Device Preferences → About** and press OK on **Build** 7 times.
2. Open **Developer options** and turn on **USB debugging** (and **Network debugging** or **Wireless debugging** if shown).
3. Read you the TV's address: **Settings → Network & Internet → (the Wi-Fi)**, four numbers with dots.

Newer Google TVs with only **Wireless debugging**: open it, choose **Pair device with pairing code**, then run `adb pair <address>:<pairing port> <code>` with the numbers on the TV screen, and connect to the port shown under "IP address & Port".

## 2. adb

Use `adb` if it is already installed. Otherwise install Google's platform-tools: Windows `winget install -e --id Google.PlatformTools`, macOS `brew install --cask android-platform-tools`, Linux your package manager (`android-tools-adb` / `android-tools`).

## 3. Connect

```
adb connect <TV address>:5555
adb -s <TV address>:5555 get-state
```
Tell the person to choose **Allow** (tick **Always allow**) when the TV asks "Allow USB debugging?". Repeat `get-state` until it says `device`. Read `adb -s <TV> shell getprop ro.product.model` and confirm with the person that this is the right TV.

## 4. Download

Download `version.txt`, `SakinaTV-Screensaver.apk` and `SakinaTV-Home.apk` from the apk-latest release into a new empty temporary folder. Tell the person the version number in `version.txt`.

## 5. Install

```
adb -s <TV> install -r SakinaTV-Screensaver.apk
adb -s <TV> install -r SakinaTV-Home.apk
```
Each must print `Success`. If the TV asks (Play Protect), the person chooses **Install anyway**. If one fails, stop: nothing was removed.

If the TV drops off Wi-Fi during a streamed install (some TVs do, right after waking), copy the file first and let the TV install it by itself:
`adb push <file> /data/local/tmp/<file>`, compare `adb shell sha256sum /data/local/tmp/<file>` with the file's SHA-256, then
`adb shell "setsid nohup sh -c 'pm install -r /data/local/tmp/<file> > /data/local/tmp/i.log 2>&1; rm -f /data/local/tmp/<file>' > /dev/null 2>&1 < /dev/null &"`
and read `/data/local/tmp/i.log` until it says `Success` (reconnect if needed), then delete the log.

## 6. Optional: Xiaomi Mi Home

Ask whether they want Xiaomi's Mi Home (smart home devices). Only if `adb -s <TV> shell getprop ro.product.cpu.abilist` contains `armeabi-v7a`, download these five files from `https://github.com/NatiqApplication/SakinaTV/releases/download/mi-home-2.8.0.2/` and install them together:
```
adb -s <TV> install-multiple -r mihome-base.apk mihome-split_config.armeabi_v7a.apk mihome-split_config.xhdpi.apk mihome-split_config.ar.apk mihome-split_config.en.apk
```
Otherwise tell them to get Mi Home from the Play Store.

## 7. Finish on the TV

```
adb -s <TV> shell am start -n sa.sakinatv.home/.setup.SetupActivity
```
Tell the person: on the TV, choose **«جهّز التلفزيون»** (Set Up TV) and **Allow** when asked. SakinaTV makes itself the home screen and sets up the screensaver; the TV may restart. When it says it is done, they turn **USB debugging** off again in Developer options.

## 8. Report

Say in plain words what was installed (versions), what the person still has to do on the TV, and delete the temporary folder.
