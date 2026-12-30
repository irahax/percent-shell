pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property color onSurface: Percent.Theme.text
    readonly property color onSurfaceVariant: Percent.Theme.paletteMuted
    readonly property color outlineVariant: Percent.Theme.border
    readonly property color primary: Percent.Theme.accent
    readonly property color surfaceContainer: Percent.Theme.surface
    readonly property color error: Percent.Theme.red
    readonly property color onPrimary: Percent.Theme.accentText

    readonly property string fontPrimary: Percent.Theme.fontFamily
    readonly property string fontJp: Percent.Theme.fontFamily
    readonly property var cuts: ({ small: 8, mid: 16 })

    // Preserve the radius values authored by the original Waage bar.
    function designRadius(authored, cut) {
        return Math.max(0, Number(authored) || 0)
    }
}
