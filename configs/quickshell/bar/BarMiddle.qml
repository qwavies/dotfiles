import QtQuick.Layouts
import qs.bar.components

RowLayout {
    anchors.centerIn: parent
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    spacing: Math.round(parent.width * 0.004)

    Clock {}
}
