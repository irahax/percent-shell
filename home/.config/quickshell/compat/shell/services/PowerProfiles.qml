pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property bool available: Percent.SystemService.powerAvailable
    readonly property var profiles: Percent.SystemService.powerProfiles.map(entry => entry.id)
    readonly property string profile: Percent.SystemService.powerProfile

    function setProfile(id) {
        Percent.SystemService.setPowerProfile(String(id))
    }
}
