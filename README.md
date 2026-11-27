# Start Menu on Active Monitor (Windows 10 / 11)

A lightweight [AutoHotkey v2](https://autohotkey.com) script that opens the Windows Start menu on whichever monitor your mouse cursor is currently located when you press the `Win` key.

## Features

- **Cursor-aware Start menu:** Pressing `Win` opens the Start menu directly on the active monitor without flashing on the primary display first.
- **Proper toggle behavior:** Pressing `Win` a second time cleanly closes the Start menu on secondary monitors, just like native Windows behavior.
- **Zero shortcut conflicts:** Triggers only on key release (`LWin Up`), keeping all native Windows shortcuts (`Win + E`, `Win + D`, `Win + R`, `Win + Shift + S`, etc.) fully functional.
- **No system file modifications:** Runs cleanly in the background (~2–4 MB RAM, 0% CPU) without patching `explorer.exe`.

## Requirements

- Windows 10 or Windows 11 (with **"Show my taskbar on all displays"** enabled in *Settings → Personalization → Taskbar*).
- [AutoHotkey v2.0+](https://autohotkey.comdownload/ahk-v2.exe)

## Installation & Autostart

1. Download and install **AutoHotkey v2** from the [official website](https://autohotkey.com).
2. Download `StartCursor.ahk` from this repository and save it to a permanent folder (e.g., `Documents\Scripts`).
3. Double-click `StartCursor.ahk` to run it (a green **H** icon will appear in the system tray).

### Run automatically on Windows startup

1. Right-click `StartCursor.ahk` and select **Copy** (`Ctrl + C`).
2. Press `Win + R`, type `shell:startup`, and press **Enter**.
3. Right-click inside the opened Startup folder and select **Paste shortcut**.

## Troubleshooting

- **Fallback click position:** On Windows 11, the script automatically locates the `Start1` control on secondary taskbars (works with both **Left** and **Center** taskbar alignments). If a future Windows update changes the internal control name, adjust the fallback coordinate offset (`- 100`) inside the `catch` block of `StartCursor.ahk`.
