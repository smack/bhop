#NoEnv
#SingleInstance Force

toggle := true  ; starts enabled

PgUp::
toggle := !toggle
ToolTip, % "bhop " (toggle ? "ON" : "OFF")
SetTimer, RemoveToolTip, -1000
Return

RemoveToolTip:
ToolTip
Return

*~$Space::
if (!toggle)
    return

Sleep 1
Loop {
    GetKeyState, SpaceState, Space, P
    if (SpaceState = "U")
        break

    Sleep 1
    Send, {Blind}{Space}
}
Return
