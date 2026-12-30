pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property bool present: Percent.MediaService.available
    readonly property bool playing: Percent.MediaService.playing
    readonly property var player: Percent.MediaService.active
    readonly property bool radio: false

    function toggle() {
        Percent.MediaService.toggle()
    }
}
