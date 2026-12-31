import QtQuick.Layouts
import qs.bar.components

RowLayout {
    anchors.left: parent.left
    anchors.leftMargin: Math.round(parent.width * 0.008)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Math.round(parent.width * 0.004)

    Wlogout {}
    Workspaces {}
}


