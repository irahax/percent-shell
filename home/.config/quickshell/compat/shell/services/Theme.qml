pragma Singleton
import QtQuick
import QuickshellConfig 1.0 as Percent

QtObject {
    readonly property color onSurface: Percent.Theme.text
    readonly property color onSurfaceVariant: Percent.Theme.paletteMuted
    readonly property color outlineVariant: Percent.Theme.border
    readonly property color primary: Percent.Theme.accent
    readonly property color secondary: Percent.Theme.paletteMuted
    readonly property color surface: Percent.Theme.surface
    readonly property color surfaceContainer: Percent.Theme.surface
    readonly property color surfaceContainerLow: Qt.darker(Percent.Theme.surface, 1.06)
    readonly property color surfaceContainerHigh: Qt.lighter(Percent.Theme.surface, 1.04)
    readonly property color threadBg: Qt.rgba(Percent.Theme.accent.r, Percent.Theme.accent.g, Percent.Theme.accent.b, 0.08)
    readonly property color error: Percent.Theme.red
    readonly property color onPrimary: Percent.Theme.accentText
    readonly property color inverseSurface: Percent.Theme.text
    readonly property color inverseOnSurface: Percent.Theme.surface

    readonly property string fontPrimary: Percent.Theme.fontFamily
    readonly property string fontJp: Percent.Theme.fontFamily
    readonly property string mono: Percent.Theme.fontMono
    readonly property var cuts: ({ small: 8, mid: 16, large: 24 })

    function designRadius(authored, cut) {
        return Math.max(0, Number(authored) || 0)
    }

    function joinArtists(artists, artist) {
        if (Array.isArray(artists) && artists.length > 0)
            return artists.join(", ")
        return String(artist || "")
    }
}
