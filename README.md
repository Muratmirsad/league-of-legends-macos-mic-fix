# League of Legends — macOS Microphone Fix

A simple, double-clickable launcher script that fixes the broken League of Legends voice chat microphone issue on macOS.

## Why Does This Happen?

When League of Legends is launched normally through its icon or Riot Client on macOS, the game often fails to trigger macOS's **Microphone privacy permission prompt**. Because macOS never asks for permission, League of Legends never appears under **System Settings → Privacy & Security → Microphone**, and your teammates in voice chat cannot hear you.

Launching `LeagueClient` through macOS **Terminal** forces macOS to properly prompt for and grant Microphone access, which League of Legends then inherits.

---

## Quick Start (Double-Click)

1. **Download this repository**
   - Click the green **Code** button above → **Download ZIP**, then unzip the folder.
   - *(Or clone it: `git clone git@github.com:Muratmirsad/league-of-legends-macos-mix-fix.git`)*
2. **Double-click `Launch-LoL-With-Mic.command`**
   - **First time only (macOS security prompt):** If macOS says the file is from an unidentified developer, **Right-click (or Control-click) → Open → Open**, or allow it via **System Settings → Privacy & Security → Open Anyway**.
   - **If macOS says you don't have appropriate access privileges:** Open Terminal, run the command below once, then double-click again:
     ```bash
     chmod +x /path/to/Launch-LoL-With-Mic.command
     ```
     *(Tip: type `chmod +x `, drag the file into the Terminal window, and press Enter.)*
3. **Grant Microphone permission**
   - Sign in, join a **premade party lobby**, and open **Settings → Voice**.
   - When macOS asks *"Terminal (or LeagueClient) would like to access the microphone"*, click **Allow**.
4. **Keep the Terminal window open** while playing (you can minimize it).

> **Tip:** Move `Launch-LoL-With-Mic.command` to your **Desktop** (or drag it to the right side of your **Dock**) so you can launch League of Legends with a single click anytime.

---

## What's Included

| File | Description |
| --- | --- |
| [`Launch-LoL-With-Mic.command`](./Launch-LoL-With-Mic.command) | Closes any stuck Riot/League background processes and launches `LeagueClient` through Terminal with working microphone permissions. |
| [`Reset-Mic-Permissions.command`](./Reset-Mic-Permissions.command) | Optional troubleshooting helper that resets stuck macOS Microphone permissions (`tccutil`) for League of Legends, Riot Client, and Terminal. |

---

## Troubleshooting

- **The permission popup still doesn't appear:**
  1. Double-click **`Reset-Mic-Permissions.command`** to clear stuck macOS Microphone permission entries.
  2. Double-click **`Launch-LoL-With-Mic.command`** and open **Settings → Voice** in a party lobby.
  3. Verify that **Terminal** (and **League of Legends**, if listed) is toggled **ON** in **System Settings → Privacy & Security → Microphone**.
- **Wrong microphone selected:**
  In League of Legends **Settings → Voice**, manually select your microphone under **Input Device** instead of *Default System Device* (macOS can automatically switch to iPhone Continuity Microphone or virtual audio devices).
- **AirPods / Bluetooth headsets:**
  macOS switches Bluetooth headsets to a lower-quality hands-free profile when the mic activates, which can occasionally drop input in League. Test with your built-in MacBook microphone as the Input Device to confirm.
- **Voice chat only works in premade parties:**
  League Voice is only available with players in your premade lobby/party—not with random matchmade teammates. Try switching from **Push to Talk** to **Voice Activity** while testing.

---

## Safety & Transparency

Both `.command` files are plain-text shell scripts that do not modify any League of Legends game files, do not require `sudo`, and do not install background services. You can open them in any text editor to inspect every line before running.

## License

[MIT](./LICENSE)
