# Architecture of a Modern Roblox Executor

Developing a Roblox executor is a highly complex systems programming and reverse engineering task. It involves deep knowledge of C++, x64 assembly, Windows internals, and compiler theory. 

> [!WARNING]
> This document is for **educational purposes only**. Creating, modifying, or interacting with Roblox's client to bypass anti-cheat mechanisms violates the Roblox Terms of Service and can result in account bans (including HWID bans). 

Below is a complete breakdown of the components required to build a Roblox executor on Windows.

---

## 1. High-Level Overview

A standard executor consists of three distinct components:
1. **The User Interface (UI):** The frontend application where the user pastes scripts and clicks "Execute".
2. **The Injector:** A program that forces the Roblox process to load a custom Dynamic Link Library (DLL).
3. **The Core DLL (Payload):** The C++ backend that hooks into Roblox's memory, interacts with the Luau engine, and bypasses anti-tamper mechanisms.

```mermaid
graph LR
    UI[User Interface] -->|Sends Script via Named Pipes| DLL[Core C++ DLL]
    Injector[Injector] -->|Injects via Manual Map| DLL
    DLL <-->|Reads/Writes/Hooks| Roblox[Roblox Process]
    DLL <--> Luau[Luau Engine]
```

---

## 2. The User Interface (UI)

The UI is typically a standalone executable that communicates with the injected DLL.

*   **Technologies Used:** C# (WPF or WinForms), C++ (ImGui with DirectX), or Electron.
*   **Monaco Editor:** Most modern executors embed the Monaco Editor (the same editor powering VS Code) using a WebView to provide syntax highlighting, autocompletion, and a modern coding experience for Lua.
*   **Communication Layer:** The UI doesn't execute the code itself. It sends the raw text of the Lua script to the injected DLL using **Named Pipes** (`CreateNamedPipe` / `ConnectNamedPipe` in Windows API) or WebSockets.

---

## 3. The Injector

Because Roblox is a protected process, traditional DLL injection methods (like `LoadLibraryA`) are instantly flagged by the anti-cheat. 

*   **Manual Mapping:** The standard technique used today is Manual Mapping. Instead of asking the Windows OS to load the DLL, the injector manually reads the raw bytes of the `.dll` file from the disk, parses the PE (Portable Executable) headers, allocates memory inside the active Roblox process, and maps the sections directly into memory.
*   **Thread Hijacking:** To execute the DLL's entry point without creating a visible new thread (which anti-cheats flag), developers often temporarily suspend a legitimate game thread, rewrite its instruction pointer (`RIP` register) to point to the injected code, and resume it.

---

## 4. The Core C++ Engine (The DLL)

This is the hardest part. The DLL is written in C++ and handles the execution of scripts.

### A. Bypassing Hyperion (Byfron)
Roblox's anti-cheat, Hyperion, is a state-of-the-art obfuscator and anti-tamper system.
*   **Syscalls:** Hyperion hooks the Windows API (like `OpenProcess`, `VirtualAlloc`). Executors must use "direct syscalls" (calling the Windows kernel directly via assembly) to avoid detection.
*   **Memory Obfuscation:** Hyperion encrypts pointers and memory states. The execution engine must find ways to decrypt the Lua State pointers at runtime.
*   **Exception Handlers:** Hyperion monitors unhandled exceptions and breakpoints. Conventional debugging is blocked.

### B. Reverse Engineering the Addresses (Offsets)
Because Roblox compiles its client into machine code, function names are stripped out. Developers use tools like **IDA Pro** or **Ghidra** to find the memory addresses of key functions.
*   **Signatures (AoB):** Because Roblox updates weekly, addresses change. Developers create "Array of Byte" (AoB) signatures—unique patterns of machine code—to dynamically scan for the correct functions at runtime.

### C. The Luau Environment
Roblox does not use standard Lua 5.1; they use a heavily modified, internally-developed fork called **Luau**.
*   **The Global State:** The executor must find the primary `lua_State` pointer in memory. This state holds the environment where the game's local scripts run.
*   **Identity Faking:** Roblox scripts have "Context Levels" (Identities). A normal game script runs at identity 2. Roblox Studio plugins run at higher identities, and CoreScripts run at the highest identity (usually 8). Executors must spoof the thread identity to 8 so the user's script can run restricted functions (like `game:HttpGet()`).

### D. Execution Pipeline
When the UI sends a script via Named Pipes, the DLL performs the following pipeline:
1.  **Receive String:** The DLL reads the raw text script.
2.  **Luau Compilation:** The DLL links an open-source copy of the Luau compiler (available on Roblox's GitHub), which compiles the raw text into **Luau Bytecode**.
3.  **Deserialization:** The DLL calls the game's internal `luau_load` function (found via signature scanning) to deserialize the bytecode into a Lua closure.
4.  **Execution (Pcall):** The DLL pushes the closure onto the game's Lua stack and calls `lua_pcall` or `lua_resume` to run the script inside the game's heartbeat thread.

---

## 5. Custom Functions (The API)

Standard Roblox scripts cannot do things like write files to your hard drive or make HTTP requests to the web. Executors implement a custom API (often called the `Environment`) to bridge Luau to C++.

*   **Closures:** The DLL registers custom C closures into the Luau global state.
*   **Common Functions:** You must write low-level C++ implementations for the standard exploit API, including:
    *   `game:HttpGet(url)`
    *   `readfile()`, `writefile()`
    *   `getgenv()` (Get Global Environment)
    *   `hookmetamethod()` (Hooking game functions to alter their behavior)

---

## Summary of Skills Required

To build this from scratch, a developer needs proficiency in:
1. **C/C++:** Low-level memory management and Windows API (`windows.h`).
2. **x86_64 Assembly:** Understanding registers, stack frames, and how the CPU executes code.
3. **Reverse Engineering:** Using IDA Pro, Ghidra, ReClass.NET, and x64dbg.
4. **Compiler Theory:** Understanding Abstract Syntax Trees (ASTs) and bytecode mapping for Luau.
