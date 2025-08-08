#Requires AutoHotkey v2.0
#SingleInstance Force

BROWSERS := Map(
"chrome.exe", "Chrome_WidgetWin_1",
"msedge.exe", "Chrome_WidgetWin_1",
"firefox.exe", "MozillaWindowClass"
)

BROWSER_POS := {x:8, y:18, w:1430, h:965}

^`:: {
    activeProcess := WinGetProcessName("A") ; Get active app
    activeClass := WinGetClass("A") ; Get window type

    if (BROWSERS.Has(activeProcess) && activeClass == BROWSERS[activeProcess]) {
        WinRestore("A")
        WinMove(BROWSER_POS.x, BROWSER_POS.y, BROWSER_POS.w, BROWSER_POS.h, "A")
    }
    else {
        SetTimer(() => ControlSend("^{``}", , "A"), -10)
    }
}