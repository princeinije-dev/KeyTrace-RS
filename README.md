# KeyDemo — Windows Keyboard Hook (Rust Security Lab)

## 1. About the Project

KeyDemo is a Windows security research project written in Rust.

The project demonstrates how Windows handles keyboard events and how a low-level keyboard hook works.

It explores several Windows concepts:

- Windows keyboard hooks (`WH_KEYBOARD_LL`)
- Windows messages and message loops
- Keyboard input translation (`ToUnicodeEx`)
- Windows API programming using Rust
- Windows Registry and startup mechanisms
- Basic file handling and logging
- Security monitoring and malware detection

**Important:** This project demonstrates techniques that can be abused by malware. Use it only in an isolated environment that you own or have explicit permission to test.

The main learning objective is to understand how these Windows mechanisms work and how security software can detect suspicious behaviour.

---

## 2. Project Structure

Here is what each file in the project does:

```text
keyboard-monitor/
│
├── .cargo/
│   └── config.toml
│
├── Cargo.toml
│
├── src/
│   └── main.rs
│
├── uninstall.ps1
│
└── README.md
```

| File | Purpose |
|---|---|
| `.cargo/config.toml` | Contains Rust build configuration. |
| `Cargo.toml` | Defines project information and dependencies. |
| `src/main.rs` | Contains the main Rust implementation. |
| `uninstall.ps1` | Contains cleanup operations. |
| `README.md` | Project documentation. |

---

## 3. Technologies Used

### Rust

Rust is the programming language used to build this project.

### Windows API

The Windows API provides functions that allow programs to interact with Windows.

This project uses Windows API functions for keyboard events, message handling, keyboard layouts, and other operating system operations.

### Windows Crate

The `windows` crate allows Rust applications to access Windows API functionality.

Instead of manually declaring Windows functions, the project uses this crate to access them.

### Cargo

Cargo is Rust's package manager and build tool.

It manages dependencies and compiles the project.

---

## 4. Understanding the Main Windows Concepts

### A. What is a Windows Hook?

A Windows hook allows an application to monitor certain system events.

For example, Windows provides keyboard hooks that can receive keyboard-related events.

This project explores:

`WH_KEYBOARD_LL`

The name means Low-Level Keyboard Hook.

It is a Windows mechanism for receiving keyboard events before they are passed to the target application.

### B. What is KBDLLHOOKSTRUCT?

`KBDLLHOOKSTRUCT` is a Windows structure containing information about a keyboard event.

Some of its important fields include:

| Field | Meaning |
|---|---|
| `vkCode` | Virtual-key code representing the key. |
| `scanCode` | Hardware-related scan code. |
| `flags` | Additional information about the event. |
| `time` | Event timestamp. |

### C. What is a Windows Message Loop?

Windows applications use message loops to receive and process messages.

A message loop repeatedly checks for messages and handles them.

The Windows function involved in this project is:

`GetMessageW`

The important return values are:

| Return value | Meaning |
|---|---|
| Greater than 0 | A message was received. |
| 0 | A `WM_QUIT` message was received. |
| -1 | An error occurred. |

Understanding message loops is important because Windows hooks depend on the appropriate message-processing mechanism.

### D. What is ToUnicodeEx?

Windows does not always represent keyboard input as readable characters.

For example, a virtual-key code is not necessarily the same thing as the character displayed on the screen.

`ToUnicodeEx` helps translate keyboard information into Unicode characters.

It considers information such as:

- The virtual-key code.
- The keyboard state.
- The active keyboard layout.

This is important because different keyboard layouts can produce different characters from the same key.

---

## 5. How the Main Components Work Together

The project contains several components that demonstrate different Windows programming concepts.

| Component | Responsibility |
|---|---|
| `ModState` | Represents keyboard modifier state. |
| `HookGuard` | Manages the lifetime of a Windows hook. |
| `append_log` | Handles file-writing operations. |
| `write_err` | Handles error logging. |
| `special_key_name` | Converts special-key codes into readable names. |
| `vk_to_unicode` | Demonstrates keyboard-to-Unicode translation. |
| `keyboard_hook` | Implements the Windows hook callback. |
| `spawn_hook_thread` | Handles the thread responsible for hook processing. |
| `upload_once` | Contains the project's HTTP upload functionality. |
| `spawn_upload_thread` | Manages the background upload thread. |
| `main` | Coordinates the application's components. |

---

## 6. Important Windows API Functions

Here are some of the Windows API functions used in the project.

| Function | What it does |
|---|---|
| `SetWindowsHookExW` | Installs a Windows hook. |
| `UnhookWindowsHookEx` | Removes an installed hook. |
| `CallNextHookEx` | Passes an event to the next hook. |
| `GetMessageW` | Retrieves messages from a thread's message queue. |
| `GetForegroundWindow` | Retrieves the foreground window. |
| `GetWindowThreadProcessId` | Retrieves the thread and process associated with a window. |
| `GetKeyboardLayout` | Retrieves a keyboard layout. |
| `ToUnicodeEx` | Translates keyboard information into Unicode characters. |
| `GetKeyState` | Retrieves the state of a virtual key. |

You can find the official Windows API documentation here:

https://learn.microsoft.com/en-us/windows/win32/api/

---

## 7. Building the Project

### Requirements

- Windows 10 or Windows 11.
- Rust toolchain.
- Cargo.
- Visual Studio Build Tools with the C++ workload.
- The dependencies specified in `Cargo.toml`.

Official Rust installation:

https://rustup.rs/

### Build Command

From the project directory:

```powershell
cargo build --release
```

Cargo compiles the Rust project using its release configuration.

The generated executable is normally located in:

```text
target/release/keydemo.exe
```

---

## 8. Removing Project Components

The project includes an uninstall script.

Before removing the project, make sure its process is stopped and its associated startup configuration and files are cleaned up.

The included `uninstall.ps1` is intended to handle cleanup.

You can also use Cargo to remove generated build files:

```powershell
cargo clean
```

This removes the project's build directory. It does not remove Windows Registry entries or files created outside the project directory.

---

## 9. Security Analysis — What Should Defenders Look For?

One of the most important parts of this project is understanding how security software can identify suspicious behaviour.

The following table describes the behaviours that defenders can investigate.

| Behaviour | What defenders should investigate |
|---|---|
| Low-level keyboard hooks | Unexpected hook installation by unknown applications. |
| Registry startup entries | Suspicious applications configured to start automatically. |
| Executables in AppData | Unexpected executable files in user-writable directories. |
| Background network requests | Unusual communication from background processes. |
| Unexpected log files | Applications creating suspicious files in user directories. |

### Windows Security Monitoring

Useful security tools include:

- Windows Defender.
- Microsoft Sysinternals.
- Sysmon.
- Windows Event Viewer.
- Endpoint Detection and Response (EDR).

The goal is to understand how suspicious behaviour appears in Windows telemetry.

---

## 10. Learning Objectives

By studying this project, you should understand:

1. What Windows keyboard hooks are.
2. How Windows message loops work.
3. How callback functions interact with Windows events.
4. What virtual-key codes and scan codes represent.
5. How Windows translates keyboard input into Unicode.
6. How Rust interacts with Windows APIs through the `windows` crate.
7. How Windows applications interact with the Registry.
8. How defenders investigate suspicious application behaviour.

---

## 11. Useful Documentation

Here are the official resources for learning more about the technologies used.

| Resource | Link |
|---|---|
| Rust Documentation | https://doc.rust-lang.org/ |
| Windows Crate | https://docs.rs/windows/ |
| Windows Hooks | https://learn.microsoft.com/en-us/windows/win32/winmsg/about-hooks |
| Keyboard Input | https://learn.microsoft.com/en-us/windows/win32/inputdev/about-keyboard-input |
| Windows Messages | https://learn.microsoft.com/en-us/windows/win32/winmsg/about-messages-and-message-queues |
| Windows Registry | https://learn.microsoft.com/en-us/windows/win32/sysinfo/registry |

---

## License and Disclaimer

This project is intended for authorized security research and educational purposes only.

Do not use it on computers or systems without permission.

The project should be studied in an isolated lab environment.

## License

Copyright (c) 2026 [Your GitHub Username]

All Rights Reserved.

This repository is publicly available for viewing and educational
reference only. No permission is granted to copy, modify, distribute,
or use this software without prior written permission from the author.