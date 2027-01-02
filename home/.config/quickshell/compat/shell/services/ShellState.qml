pragma Singleton
import QtQuick
import Quickshell

QtObject {
    function requestSurface(id, screenName) {
        const home = Quickshell.env("HOME") || ""
        const command = home + "/.local/bin/percentshell"
        const panel = id === "sidebar-left" ? "controls" : String(id || "")
        if (panel === "") {
            console.warn("PercentShell bridge: empty surface request")
            return
        }
        Quickshell.execDetached([command, "open", panel])
    }
}
