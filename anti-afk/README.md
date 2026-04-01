# 💤 Roblox Anti-AFK Script

A **complete, standalone Anti-AFK script** for Roblox that prevents the 20-minute idle disconnect by simulating user activity.

> ⚠️ **Educational & Research Use Only.** Using this script in live Roblox games violates [Roblox's Terms of Service](https://en.help.roblox.com/hc/en-us/articles/115004647846) and may result in moderation actions. Use only in private servers or local test environments.

---

## ✨ Features

| Feature | Description |
|---|---|
| **Prevents Idle Disconnects** | Automatically detects when Roblox thinks you're idle and simulates activity to keep you connected. |
| **Standalone & Safe** | Complete script with no external dependencies or remote code fetching. All code is visible and runs locally. |
| **Automatic** | Works silently in the background with no user interaction needed. |
| **Lightweight** | Minimal performance impact on your game experience. |

---

## 📋 Requirements

- A **Roblox script executor** that supports standard Roblox Lua (e.g., Synapse X, KRNL, Fluxus)
- Executor must allow access to the `VirtualUser` service

---

## 🚀 Usage

1. Open your Roblox game (any game where you want to prevent being kicked for idling).
2. Open your preferred script executor.
3. Paste the contents of `anti-afk.lua` into the executor's script editor.
4. Click **Execute / Inject**.
5. Look for the success confirmation in the executor console.

> Once executed, the script runs silently in the background. You can minimize Roblox and stay connected indefinitely.

---

## 🔍 How It Works (Under the Hood)

**Service Initialization:**
- Accesses the `Players` service to get your local player instance.
- Retrieves the `VirtualUser` service, which allows simulation of user input.

**Idled Event Connection:**
- Connects to the `LocalPlayer.Idled` event, which fires when Roblox detects you've been idle.
- Captures the virtual controller with `VirtualUser:CaptureController()`.
- Simulates a mouse button click using `VirtualUser:ClickButton2(Vector2.new())`.

**Why This Works:**
- Roblox's idle detection system monitors user input. When no input is detected for approximately 20 minutes, Roblox fires the `Idled` event. By responding to this event with simulated input via `VirtualUser`, the script resets the idle timer before the disconnect occurs.

---

## 🐛 Troubleshooting

| Issue | Possible Cause | Fix |
|---|---|---|
| Script doesn't work | Executor limitations | Ensure your executor supports the `VirtualUser` service. |
| Still getting kicked | Custom game Anti-AFK | Some games may have custom anti-AFK detection beyond Roblox's default system. Try executing the script immediately after joining. |
| No console output | Executor configuration | Many executors do not display print statements. The script will still work silently in the background. |

---

## 📄 License

This script is built by **Non** and provided **as-is** for educational purposes. No warranty is given. The author is not responsible for any account actions taken by Roblox as a result of using this script.
