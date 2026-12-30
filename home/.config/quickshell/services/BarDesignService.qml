pragma Singleton
import QtQuick
import Quickshell

QtObject {
    id: root
    readonly property var catalog: [
        { id: "percent", label: "Percent", sourceId: "native", frameHost: "native", note: "The native PercentShell bar.", capsuleRoundness: 0.50, chipRoundness: 0.50, islandRoundness: 0.48, gap: 8, border: 1, sheen: true, tint: 0.00, rimTint: 0.00 },
        { id: "balance", label: "Balance", sourceId: "waage", packageId: "waage", entryPoint: "qml/components/bar/waage/Main.qml", frameHost: "each", note: "The original Waage QML bar, loaded as its own Quickshell panel.", capsuleRoundness: 0.24, chipRoundness: 0.24, islandRoundness: 0.24, gap: 11, border: 1, sheen: false, tint: 0.02, rimTint: 0.07 },
        { id: "aphelion", label: "Aphelion", sourceId: "orbit", packageId: "orbit", entryPoint: "qml/components/bar/orbit/Main.qml", frameHost: "each", note: "The original Orbit QML bar with its native popouts and workspace layout.", capsuleRoundness: 0.50, chipRoundness: 0.40, islandRoundness: 0.50, gap: 7, border: 0, sheen: true, tint: 0.10, rimTint: 0.24 }
    ]
    readonly property var packageInventory: [ "arcane", "chroma", "dynamic-island", "end-4-pc", "eridu", "glasspane", "gokko", "hakuspace", "ii-p3drovfx", "imi", "internet-angel", "iris", "karuma", "lumania", "minflair", "nomarchy", "orbit", "oxta", "python", "qsbar", "ricelin", "sparkfrost", "sukunabikona", "tansu", "valentines", "waage" ]
    function item(id) { return root.catalog.find(entry => entry.id === id) || root.catalog[0] }
    readonly property var current: root.item(SettingsService.barDesign)
    readonly property bool native: root.current.sourceId === "native"
    function select(id) { if (root.catalog.some(entry => entry.id === id)) SettingsService.set("barDesign", id) }
    function normalizeSelection() {
        if (!root.catalog.some(entry => entry.id === SettingsService.barDesign))
            SettingsService.set("barDesign", "percent")
    }
}
