#Requires AutoHotkey v2.0
#SingleInstance Ignore
SetTitleMatchMode 1
DetectHiddenWindows true
root := EnvGet("LOCALAPPDATA") "\WindowsApp-RDP-KeySwap"
target := root "\WindowsApp_RDP_AltWin_Swap.ahk"
addon := A_Startup "\RDP_RightWin_Hangul.ahk"
link := A_Startup "\WindowsApp RDP Alt-Win Swap.lnk"
files := [target, addon, link, root "\settings.ini"]
marker := root "\previous.txt"
DirCreate root
StopScript(path) {
    if id := WinExist(path " - AutoHotkey ahk_class AutoHotkey") {
        WinClose("ahk_id " id)
        if !WinWaitClose("ahk_id " id,,4)
            throw Error("Exit the prior script first: " path)
    }
}
LaunchScript(path) {
    Run('"' A_AhkPath '" "' path '"')
    if !WinWait(path " - AutoHotkey ahk_class AutoHotkey",,6)
        throw Error("Cannot verify script: " path)
}
Snapshot(folder) {
    global files, marker
    DirCreate folder
    for i,path in files {
        if FileExist(path)
            FileCopy path, folder "\" i ".bak"
    }
    if FileExist(marker)
        FileCopy marker, folder "\previous.txt"
    FileAppend "RDPKeys", folder "\ready"
}
StopBoth() {
    global target, addon
    StopScript addon
    StopScript target
}
Restore(folder) {
    global files, marker, target, addon
    if !FileExist(folder "\ready")
        throw Error("Backup missing")
    StopBoth()
    for i,path in files {
        if FileExist(folder "\" i ".bak")
            FileCopy folder "\" i ".bak", path, 1
        else if FileExist(path)
            FileDelete path
    }
    if FileExist(marker)
        FileDelete marker
    if FileExist(folder "\previous.txt")
        FileCopy folder "\previous.txt", marker
    for path in [target,addon] {
        if FileExist(path)
            LaunchScript path
    }
}
try {
    undo := A_Args.Length && A_Args[1] = "undo"
    if undo {
        if !FileExist(marker)
            throw Error("No previous installation snapshot.")
        name := Trim(FileRead(marker))
        if !RegExMatch(name,"^snapshot-[0-9]+-[0-9]+$") || !FileExist(root "\" name "\ready")
            throw Error("Invalid backup folder.")
        if MsgBox("Restore the previous RDP Keys configuration?", "RDP Keys", "YesNo") != "Yes"
            ExitApp 0
    }
    stamp := "snapshot-" A_Now "-" A_TickCount
    backup := root "\" stamp
    Snapshot backup
    try {
        if undo
            Restore(root "\" name)
        else {
            StopBoth()
            if FileExist(addon)
                FileDelete addon
            FileCopy A_ScriptDir "\Keys.ahk",target,1
            FileCreateShortcut A_AhkPath,link,root,'"' target '"'
            if FileExist(marker)
                FileDelete marker
            FileAppend stamp, marker
            LaunchScript target
        }
    } catch as problem {
        Restore backup
        throw problem
    }
    MsgBox((undo ? "Previous configuration restored." : "RDP Keys installed and running." ) "`nBackup: " backup, "RDP Keys")
} catch as err {
    MsgBox err.Message "`nLine " err.Line, "RDP Keys setup error"
    ExitApp 1
}
ExitApp 0
