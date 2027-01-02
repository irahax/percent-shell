pragma Singleton
import QtQuick
import Quickshell
import QuickshellConfig 1.0 as Percent

QtObject {
    id: root
    readonly property string focusedOutput: Percent.HyprlandService.focusedMonitor
    readonly property string workspaceModel: "fixed"

    readonly property var workspaces: {
        const result = []
        const known = Percent.HyprlandService.named || []
        for (const ws of known) {
            const id = Number(ws.id)
            if (!Number.isFinite(id) || id <= 0)
                continue
            const output = String(ws.monitor || "")
            result.push({
                id: id,
                name: String(ws.name || id),
                output: output,
                active: id === (output ? Percent.HyprlandService.activeOn(output) : Percent.HyprlandService.activeId),
                windows: Number(ws.windows) || 0,
                special: false
            })
        }
        for (const id of Percent.HyprlandService.visibleIds || []) {
            if (result.some(ws => ws.id === id))
                continue
            const output = root.focusedOutput
            result.push({
                id: id,
                name: String(id),
                output: output,
                active: id === Percent.HyprlandService.activeId,
                windows: Percent.HyprlandService.isOccupied(id) ? 1 : 0,
                special: false
            })
        }
        result.sort((a, b) => Number(a.id) - Number(b.id))
        return result
    }

    readonly property var focusedWorkspace:
        root.workspaces.find(ws => ws.active) || null

    readonly property var windows: (Percent.HyprlandService.clients || []).map(client => ({
        id: String(client.address || ""),
        address: String(client.address || ""),
        appId: String(client.class || client.initialClass || ""),
        title: String(client.title || ""),
        workspace: String(client.workspace?.id ?? ""),
        output: String(client.monitor || ""),
        floating: client.floating === true,
        fullscreen: client.fullscreen === true
    }))

    readonly property var focusedWindow:
        root.windows.find(win => win.address === Percent.HyprlandService.focusedAddress) || null

    function focusWorkspace(id) {
        const value = String(id ?? "")
        const numeric = Number(value)
        if (Number.isFinite(numeric) && numeric > 0)
            Percent.HyprlandService.focus(Math.trunc(numeric))
        else if (value !== "")
            Quickshell.execDetached(["hyprctl", "dispatch", "workspace", value])
    }

    function workspaceByName(name) {
        const key = String(name ?? "")
        return root.workspaces.find(ws => String(ws.name) === key || String(ws.id) === key) || null
    }

    function outputByName(name) {
        return Quickshell.screens.find(screen => screen.name === name) || null
    }

    function outputHasFullscreen(name) {
        return root.windows.some(win => win.output === name && win.fullscreen)
    }
}
