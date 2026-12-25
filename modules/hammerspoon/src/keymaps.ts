const hyper = ["shift", "alt"]

hs.hotkey.bind([...hyper], "w", () => {
    const focused = hs.window.focusedWindow()
    const app = focused?.application
    if ((app?.allWindows as any).length === 1) {
        focused?.close()
        app?.hide()
    }
    else
        focused?.close()
})
hs.hotkey.bind([...hyper], "q", () => {
    const focused = hs.window.focusedWindow()
    const app = focused?.application
    if ((app?.allWindows as any).length === 1)
        app?.kill()
    else
        focused?.close()
})
hs.hotkey.bind([...hyper, "cmd"], "q", () => hs.window.focusedWindow()?.application?.kill9())

hs.hotkey.bind(hyper, "b", () => hs.task.shell("open -na Vivaldi"))
hs.hotkey.bind(hyper, "e", () => hs.task.shell("NO_TMUX=1 open -na Zed"))
hs.hotkey.bind(hyper, "f", () => hs.task.shell("open -a Finder"))
hs.hotkey.bind(hyper, "t", () => hs.task.shell("open -na Ghostty"))
hs.hotkey.bind([...hyper, "cmd"], "t", () => hs.task.shell("NO_TMUX=1 open -na Ghostty"))

hs.hotkey.bind([...hyper, "cmd"], "r", () => hs.reload(), null)

// --------------------------------- Defi --------------------------------- //
const defi = "/opt/homebrew/bin/defi"
function bindDefiHotkey(letter: string, command: string, extra_modifiers: string[] = []) {
    hs.hotkey.bind([...hyper, ...extra_modifiers], letter, () => {
        hs.task.shell(`${defi} ${command}`)
    }, null)
}

bindDefiHotkey("h", "focus-column-or-monitor left")
bindDefiHotkey("l", "focus-column-or-monitor right")
bindDefiHotkey("k", "focus-window-or-workspace up")
bindDefiHotkey("j", "focus-window-or-workspace down")
bindDefiHotkey("u", "focus-monitor up")
bindDefiHotkey("n", "focus-monitor down")

bindDefiHotkey("h", "move-column-or-to-monitor left", ["cmd"])
bindDefiHotkey("l", "move-column-or-to-monitor right", ["cmd"])
bindDefiHotkey("k", "move-column-to-workspace up", ["cmd"])
bindDefiHotkey("j", "move-column-to-workspace down", ["cmd"])
bindDefiHotkey("u", "move-column-to-monitor up", ["cmd"])
bindDefiHotkey("n", "move-column-to-monitor down", ["cmd"])

bindDefiHotkey("i", "toggle-column-tabbed-display")
bindDefiHotkey("ö", "consume-or-expel-window left")
bindDefiHotkey("ä", "consume-or-expel-window right")

bindDefiHotkey("c", "center-column")
bindDefiHotkey("r", "cycle-width right")
bindDefiHotkey("f", "maximize-column", ["cmd"])

bindDefiHotkey("v", "toggle-floating")
bindDefiHotkey("d", "activate-floating")

bindDefiHotkey("1", "focus-workspace-position 1")
bindDefiHotkey("2", "focus-workspace-position 2")
bindDefiHotkey("3", "focus-workspace-position 3")
bindDefiHotkey("4", "focus-workspace-position 4")
bindDefiHotkey("5", "focus-workspace-position 5")

bindDefiHotkey("1", "move-column-to-workspace-position 1", ["cmd"])
bindDefiHotkey("2", "move-column-to-workspace-position 2", ["cmd"])
bindDefiHotkey("3", "move-column-to-workspace-position 3", ["cmd"])
bindDefiHotkey("4", "move-column-to-workspace-position 4", ["cmd"])
bindDefiHotkey("5", "move-column-to-workspace-position 5", ["cmd"])
// --------------------------------- Defi --------------------------------- //

// -------------------------------- Typing -------------------------------- //
hs.hotkey.bind(["option"], "ü", () => hs.eventtap.keyStrokes("ü"), null, null)
hs.hotkey.bind(["option"], "ä", () => hs.eventtap.keyStrokes("ä"), null, null)
hs.hotkey.bind(["option"], "ö", () => hs.eventtap.keyStrokes("ö"), null, null)
hs.hotkey.bind(["option"], "ß", () => hs.eventtap.keyStrokes("ß"), null, null)
hs.hotkey.bind(["option", "shift"], "ü", () => hs.eventtap.keyStrokes("Ü"), null, null)
hs.hotkey.bind(["option", "shift"], "ä", () => hs.eventtap.keyStrokes("Ä"), null, null)
hs.hotkey.bind(["option", "shift"], "ö", () => hs.eventtap.keyStrokes("Ö"), null, null)
hs.hotkey.bind([], "ü", () => hs.eventtap.keyStroke(["shift"], "7"), null, null) // /
hs.hotkey.bind(["shift"], "ü", () => hs.eventtap.keyStroke(["alt", "shift"], "7"), null, null) // \
hs.hotkey.bind([], "ö", () => hs.eventtap.keyStroke(["alt"], "5"), null, null) // [
hs.hotkey.bind([], "ä", () => hs.eventtap.keyStroke(["alt"], "6"), null, null) // ]
hs.hotkey.bind(["shift"], "ö", () => hs.eventtap.keyStroke(["alt"], "8"), null, null) // {
hs.hotkey.bind(["shift"], "ä", () => hs.eventtap.keyStroke(["alt"], "9"), null, null) // }
hs.hotkey.bind([], "ß", () => hs.eventtap.keyStroke(["shift"], "8"), null, null) // (
hs.hotkey.bind([], "´", () => hs.eventtap.keyStroke(["shift"], "9"), null, null) // )
hs.hotkey.bind(["alt"], "^", () => hs.eventtap.keyStrokes("`"), null, null)
hs.hotkey.bind(["shift"], "^", () => hs.eventtap.keyStrokes("~"), null, null)
hs.hotkey.bind(["alt"], "<", () => hs.eventtap.keyStroke(["alt"], "7"), null, null) // |
// -------------------------------- Typing -------------------------------- //

let hyper_held = false
hs.task.shell('hidutil property --set \'{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0x700000039,"HIDKeyboardModifierMappingDst":0x70000006D}]}\'')
hs.eventtap.addWatcher(
    [hs.eventtap.eventTypes.keyDown, hs.eventtap.eventTypes.keyUp],
    (event) => {
        if (event.keyCode === 79) {
            hyper_held = (event.name === "keyDown")
            return hs.eventtap.consume
        }

        if (hyper_held) event.flags = [...event.flags, ...hyper]
        return hs.eventtap.emit
    },
    false
)?.start()
