pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property var sink: Percent.AudioService.sink
    readonly property bool ready: sink !== null && sink.ready
    readonly property var source: Percent.AudioService.source
    readonly property bool sourceReady: source !== null && source.ready
}
