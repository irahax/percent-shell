pragma Singleton
import QtQuick

QtObject {
    property int consumers: 0
    readonly property var present: []
    readonly property var labels: ({})

    // No provider is configured by this bridge; Waage hides this optional pill.
    function tool(id) {
        return { has7d: false, has5h: false, pct7d: 0, pct5h: 0, recent: [] }
    }
}
