pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property bool present: Percent.BatteryService.available
    readonly property int pct: Percent.BatteryService.percent
    readonly property real frac: pct / 100
    readonly property bool charging: Percent.BatteryService.charging
    readonly property bool low: Percent.BatteryService.low
    readonly property bool hasTime: charging
        ? Percent.BatteryService.secondsToFull > 0
        : Percent.BatteryService.secondsToEmpty > 0
    readonly property real timeToEmpty: Percent.BatteryService.secondsToEmpty
    readonly property real timeToFull: Percent.BatteryService.secondsToFull
    readonly property real rateW: Percent.BatteryService.watts
    readonly property real capacityWh: Percent.BatteryService.energyCapacity
    readonly property string stateLabel: Percent.BatteryService.stateWord

    function fmt(seconds) {
        const value = Math.max(0, Math.floor(Number(seconds) || 0))
        const hours = Math.floor(value / 3600)
        const minutes = Math.floor((value % 3600) / 60)
        return hours > 0 ? hours + " h " + minutes + " min" : minutes + " min"
    }
}
