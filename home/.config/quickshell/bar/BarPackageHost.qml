import QtQuick
import Quickshell
import QuickshellConfig 1.0 as Percent

Scope {
    id: root
    required property var modelData
    property string packageId: "waage"
    property var entryComponent: null
    property var entryInstance: null

    function fail(reason) {
        console.warn("PercentShell: could not load original bar package", root.packageId, reason)
        if (!Percent.BarDesignService.native)
            Percent.SettingsService.set("barDesign", "percent")
    }

    function load() {
        const dataRoot = Quickshell.env("PERCENTSHELL_RYOSTORE") || ""
        const entryPoints = ({
            waage: "subshells/waage/qml/components/bar/waage/Main.qml",
            orbit: "subshells/orbit/qml/components/bar/orbit/Main.qml"
        })
        const relative = entryPoints[root.packageId]
        if (!dataRoot || !relative) {
            root.fail("package path is not configured or package is not registered")
            return
        }

        const filePath = dataRoot + "/" + relative
        const fileUrl = "file://" + filePath.replace(/ /g, "%20")
        const component = Qt.createComponent(fileUrl, Component.PreferSynchronous)
        if (component.status !== Component.Ready) {
            root.fail(component.errorString())
            return
        }

        const instance = component.createObject(root, { modelData: root.modelData })
        if (!instance) {
            root.fail(component.errorString() || "component creation returned null")
            return
        }
        root.entryComponent = component
        root.entryInstance = instance
    }

    Component.onCompleted: root.load()

    Component.onDestruction: {
        if (root.entryInstance)
            root.entryInstance.destroy()
        root.entryInstance = null
        root.entryComponent = null
    }
}
