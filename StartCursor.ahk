; ==============================================================================
; Open Windows Start Menu on Active Monitor (Cursor Position)
; Requires: AutoHotkey v2.0+ (https://autohotkey.com)
;
; Setup & Autostart:
; 1. Install AutoHotkey v2.0+
; 2. Press Win + R, type "shell:startup", and press Enter
; 3. Place a shortcut to this .ahk file inside the Startup folder
; ==============================================================================

#Requires AutoHotkey v2.0
#SingleInstance Force

global isStartOpen := false

; Prevent Windows from opening the default Start menu on LWin release,
; while keeping all Win+Key shortcuts (Win+E, Win+D, Win+Shift+S, etc.) intact.
~LWin & vk07::return

; Trigger only when LWin is released without pressing any other key
~LWin Up:: {
    global isStartOpen
    
    ; Do nothing if another key was pressed while holding Win (e.g., Win+E)
    if (A_PriorKey != "LWin") {
        return
    }
    
    CoordMode "Mouse", "Screen"
    MouseGetPos &mx, &my
    
    primaryMon := MonitorGetPrimary()
    targetMon := primaryMon
    
    ; Detect which monitor currently holds the mouse cursor
    Loop MonitorGetCount() {
        MonitorGet A_Index, &left, &top, &right, &bottom
        if (mx >= left && mx < right && my >= top && my < bottom) {
            targetMon := A_Index
            break
        }
    }
    
    if (targetMon = primaryMon) {
        ; Primary monitor: use standard Ctrl+Esc toggle
        isStartOpen := false
        Send "^{Esc}"
    } else {
        ; Secondary monitor: close if already open, otherwise click its Start button
        if (isStartOpen) {
            Send "{Esc}"
            isStartOpen := false
            return
        }
        
        for hwnd in WinGetList("ahk_class Shell_SecondaryTrayWnd") {
            WinGetPos &tx, &ty, &tw, &th, hwnd
            MonitorGet targetMon, &left, &top, &right, &bottom
            if (tx >= left - 10 && tx < right + 10) {
                try {
                    ControlGetPos(&bx, &by, &bw, &bh, "Start1", hwnd)
                    Click tx + bx + (bw // 2), ty + by + (bh // 2)
                } catch {
                    ; Fallback offset if the Start control name differs
                    Click tx + (tw // 2) - 100, ty + (th // 2)
                }
                MouseMove mx, my, 0
                isStartOpen := true
                break
            }
        }
    }
}

; Reset state if Start menu is dismissed via mouse click or Escape key
~LButton::
~Esc:: {
    global isStartOpen
    isStartOpen := false
}
