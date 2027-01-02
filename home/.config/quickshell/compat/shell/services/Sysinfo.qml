pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    id: root
    readonly property bool hasTemp: Percent.StatsService.temperature !== null
    readonly property real tempC: root.hasTemp ? Number(Percent.StatsService.temperature.celsius) : 0
    readonly property real cpu: Percent.StatsService.cpu / 100
    readonly property var cpuHistory: Percent.StatsService.cpuHistory
    property int activeConsumers: 0

    property QtObject monitor: QtObject {
        signal samplesChanged()
    }

    Connections {
        target: Percent.StatsService
        function onCpuChanged() {
            root.monitor.samplesChanged()
        }
        function onTemperatureChanged() {
            root.monitor.samplesChanged()
        }
    }

    function setActive(owner, active) {
        root.activeConsumers = Math.max(0, root.activeConsumers + (active ? 1 : -1))
        void Percent.StatsService.ready
    }
}
