# 🪄 Roblox Click Teleport Script

A **simple, optimized, and lightweight Roblox script** that allows players to instantly teleport their character to their mouse cursor's location.

> ⚠️ **Educational & Research Use Only.** Using this script in live Roblox games violates [Roblox's Terms of Service](https://en.help.roblox.com/hc/en-us/articles/115004647846) and may result in a permanent ban. Use only in private servers or local test environments.

---

## ✨ Features

| Feature | Description |
|---|---|
| **Point-and-Click Teleport** | Instantly teleport to any valid location by holding `Left Ctrl` and `Left Clicking` your mouse. |
| **Smart UI Detection** | Automatically ignores clicks on in-game UI menus preventing unintentional teleports while managing GUIs. |
| **Anti-Clip Teleportation** | Uses advanced `PivotTo` calculations with an offset rather than standard pathing `MoveTo` limits, reducing clipping. |
| **Toggleable & Safe** | Executing the script multiple times toggles functionality securely via global variables (`_G.NonClickTeleport`), preventing duplicate connections. |

---

## 📋 Requirements

- A **Roblox script executor** (e.g., Synapse X, Script-Ware, Krnl, or JJSploit)
- Run inside a **Roblox game**

---

## 🚀 Usage

1. Open your preferred Roblox executor.
2. Paste the contents of `tp.lua` into the executor's script editor.
3. Click **Execute / Inject**.
4. **Hold `Left Ctrl`** and **`Left Click`** anywhere in the 3D world to teleport.
5. Re-execute the script in your executor to toggle the functionality on or off.

> Provides visual feedback via Roblox's core notification system when you toggle the script on or off.

---

## ⚙️ Configuration (Optional)

You can load the script directly by using `loadstring` if uploaded to a raw text host (like GitHub or Pastebin), instead of pasting raw code:

```lua
-- If hosted on GitHub or another raw text service, use:
loadstring(game:HttpGet("YOUR_RAW_URL_HERE"))()
```

---

## 🔍 How It Works (Under the Hood)

**Input Handling:**
- Leverages the `UserInputService` and the LocalPlayer's `Mouse`.

**Smart UI Filtering:**
- When `MouseButton1` (Left Click) is triggered, it first checks the `gameProcessed` flag to ignore clicks over UI menus.

**Safety Computations:**
- If the click occurred accurately in the world and the `LeftControl` key is held down, the script uses `Character:PivotTo()` with a safe Y-offset to accurately transport the player's 3D CFrame to the `.Position` of `mouse.Hit` without getting stuck in the ground.

---

## 🐛 Troubleshooting

| Issue | Possible Cause | Fix |
|---|---|---|
| Teleport not working | Server restrictions | Some games enforce strict server-sided movement anti-cheats that revert teleporting. Try shorter distances. |
| Accidental Teleports | Not holding Ctrl | Make sure you only click while actually holding `Left Ctrl`. |
| Script errors out | Unsupported Executor | Using a severely outdated executor that does not accurately support `UserInputService`. |

---

## 📄 License

This script is built by **Non** and provided **as-is** for educational purposes. No warranty is given. The author is not responsible for any account actions taken by Roblox as a result of using this script.
