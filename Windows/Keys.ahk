#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook
Persistent
prefs := A_ScriptDir "\settings.ini"
bridge := IniRead(prefs, "Keys", "Bridge", "1") = "1"
caps := IniRead(prefs, "Keys", "Caps", "1") = "1"
A_IconTip := "RDP Keys 1.1 | Alt/Win + Hangul"
A_TrayMenu.Add()
A_TrayMenu.Add("Mac bridge (Alt+F6 / F8)", FlipBridge)
A_TrayMenu.Add("CapsLock to Hangul", FlipCaps)
A_TrayMenu.Add("Show key history", ShowKeys)
RefreshMenu()
Remote() {
    return DllCall("user32\GetSystemMetrics", "Int", 0x1000, "Int") != 0
}
ShowKeys(*) {
    KeyHistory()
}
RefreshMenu() {
    global bridge, caps
    for name, onOff in Map("Mac bridge (Alt+F6 / F8)",bridge,"CapsLock to Hangul",caps) {
        if onOff
            A_TrayMenu.Check(name)
        else
            A_TrayMenu.Uncheck(name)
    }
}
FlipBridge(*) {
    global bridge, prefs
    bridge := !bridge
    IniWrite(bridge ? 1 : 0,prefs,"Keys","Bridge")
    RefreshMenu()
}
FlipCaps(*) {
    global caps, prefs
    caps := !caps
    IniWrite(caps ? 1 : 0,prefs,"Keys","Caps")
    RefreshMenu()
}
HangulTap(key) {
    SendEvent "{vk15}"
    KeyWait key
}
#HotIf Remote()
LAlt::LWin
LWin::LAlt
*RWin::HangulTap("RWin")
#HotIf Remote() && caps
CapsLock::HangulTap("CapsLock")
#HotIf Remote() && bridge
F8::HangulTap("F8")
; RDP can deliver LWin and F6 in the same batch, before the
; LWin::LAlt remap sets logical Alt. Match the source key too.
#HotIf Remote() && bridge && !GetKeyState("Ctrl") && (GetKeyState("LWin", "P") || (GetKeyState("LAlt") && !GetKeyState("LWin")))
*F6::{
    Critical "On"
    if GetKeyState("LAlt") {
        SendInput "{Blind}{Tab}"
    } else if GetKeyState("LWin", "P") {
        ; The existing LWin up remap releases Alt. Keep Shift intact.
        SendInput "{Blind}{LAlt downR}{Tab}"
        if !GetKeyState("LWin", "P") && !GetKeyState("LAlt", "P")
            SendInput "{Blind}{LAlt up}"
    } else {
        ; The user already released the modifier before dispatch.
        SendInput "{Blind}{LAlt down}{Tab}{LAlt up}"
    }
}
#HotIf
