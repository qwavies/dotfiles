import QtQuick.Layouts
import qs.bar.components

RowLayout {
    anchors.left: parent.left
    anchors.leftMargin: 12 // TODO:
    anchors.verticalCenter: parent.verticalCenter
    spacing: 8 // TODO:

    Wlogout {}
    Workspaces {}
}


