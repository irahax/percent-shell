pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property string kind: Percent.NetworkService.wiredConnected
        ? "ethernet"
        : Percent.NetworkService.wifiConnected ? "wifi" : ""
    readonly property real level: Percent.NetworkService.strength
    // PercentShell does not currently expose VPN state in NetworkService.
    readonly property bool vpnActive: false
    readonly property string vpnName: ""
    readonly property string activeSsid: Percent.NetworkService.connectionName
}
