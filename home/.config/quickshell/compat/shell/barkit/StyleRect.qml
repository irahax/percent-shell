import QtQuick

// Compatibility surface for Waage's StyleRect API; the original bar QML,
// layout and interactions remain in the vendored package.
Rectangle {
    property real cut: radius
    property bool clipContent: false
    clip: clipContent
}
