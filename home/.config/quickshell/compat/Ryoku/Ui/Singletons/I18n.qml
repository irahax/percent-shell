pragma Singleton
import QtQuick
QtObject {
    function tr(text) { return String(text ?? "") }
}
