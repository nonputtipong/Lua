# 🎯 Roblox ESP + Aimbot Script

A **high-performance Roblox LocalScript** providing **ESP (Extra Sensory Perception)** highlighting and a **hold-to-activate aimbot**.

> ⚠️ **Educational & Research Use Only.** Using this script in live Roblox games violates [Roblox's Terms of Service](https://en.help.roblox.com/hc/en-us/articles/115004647846) and may result in a permanent ban. Use only in private servers or local test environments.

---

## ✨ Features

| Feature | Description |
|---|---|
| **Zero-Lag ESP** | Event-driven architecture uses `PlayerAdded` and `CharacterAdded` to attach ESP without bogging down the main render thread. |
| **Smart Auto-Target** | Automatically locks onto the closest valid enemy to your crosshair (screen-space distance). |
| **Max FOV Distance** | Prevents the aimbot from snapping to players sitting halfway across a massive map. |
| **Alive & Team Checks** | Automatically ignores players on your team and avoids locking onto dead corpses. |
| **Aimbot (Hold-to-Activate)** | Smoothly snaps the camera toward the locked target's head using responsive `CFrame.lookAt()` interpolation. |

---

## 📋 Requirements

- A **Roblox script executor** (e.g., Synapse X, Script-Ware, KRNL, or any executor that supports `LocalScript` injection)
- Run inside a **Roblox game** with other players present

---

## 🚀 Usage

1. Open your preferred Roblox executor.
2. Paste the contents of `aimbot.lua` into the executor's script editor.
3. Click **Execute / Inject**.
4. Join or be in a game with other players.
5. **Hold `E`** to activate the aimbot — it will lock onto the nearest enemy head on-screen.
6. **Release `E`** to disable the aimbot and clear the target lock.

> ESP highlights are always active once the script is injected. No key needed.

---

## ⚙️ Configuration

All user-facing settings are located at the top of `aimbot.lua` under the `-- Settings` section:

```lua
local espColor              = Color3.new(1, 0, 0) -- RGB: Red highlight color
local espFillTransparency   = 0.5                 -- 0 = opaque, 1 = invisible (fill)
local espOutlineTransparency = 0                  -- 0 = opaque, 1 = invisible (outline)
local aimbotKey             = Enum.KeyCode.E      -- Key to hold for aimbot
local aimbotSmoothing       = 1                   -- Lerp factor: 1 = instant snap, 0.2 = smooth
local teamCheck             = true                -- Ignore players on the same team
local aliveCheck            = true                -- Ignore dead players (Health <= 0)
local maxDistance           = 300                 -- Maximum screen-space distance to lock onto a target
```

### Changing the ESP Color
Replace `Color3.new(1, 0, 0)` with any RGB values (0–1 range):
```lua
local espColor = Color3.new(0, 1, 0)   -- Green
local espColor = Color3.new(0, 0.5, 1) -- Light Blue
```

### Adjusting the Aimbot Range
The `maxDistance` flag relies on pixels away from the center of the screen (your mouse pointer).
- `maxDistance = 150` — Strict accuracy required, only activates when aiming very close to them.
- `maxDistance = 600` — Generous "magnetic" locking, pulls from the edge of your screen. 

---

## 🔍 How It Works (Under the Hood)

**Target Selection Logic:**
- Ensures the opponent is not on your `Team`, and validates their `Humanoid.Health` is above `0`.
- Converts each player's `Head` world position to screen coordinates via `Camera:WorldToScreenPoint()`.
- Excludes anyone whose distance to your cursor is strictly greater than `maxDistance`.
- The player with the smallest distance wins the lock.
- If the current target dies or leaves the FOV, a new one is acquired automatically without missing a frame.

**ESP Logic:**
- Operates totally independently of the `RenderStepped` thread, attaching native Roblox `Highlight` objects via event listeners `PlayerAdded` and `CharacterAdded`. Native Highlight prevents UI flicker and lag natively.
- Using safely packaged `task.spawn` prevents `WaitForChild` from blocking other game events.

---

## 🐛 Troubleshooting

| Issue | Possible Cause | Fix |
|---|---|---|
| Framerate stuttering | Multiple injects | Rejoin the game. Ensure you only execute the script once per server join. |
| ESP not visible | Executor limitations | Use a newer executor, native Highlights are restricted in some environments. |
| Aimbot won't lock | Team check active | If you are on the same team (or there are no teams), set `teamCheck = false`. |
| Camera snaps too hard | Smoothing is too high | Lower `aimbotSmoothing` (e.g., `0.2`) |

---

## 📄 License

This script is provided **as-is** for educational purposes. No warranty is given. The author is not responsible for any account actions taken by Roblox as a result of using this script.
