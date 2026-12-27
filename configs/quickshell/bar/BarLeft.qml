import QtQuick.Layouts
import qs.bar.components
import qs.widgets

RowLayout {
    anchors.left: parent.left
    anchors.leftMargin: 12 // TODO:
    anchors.verticalCenter: parent.verticalCenter
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    spacing: 8 // TODO:

    Wlogout {}
    Workspaces {}
}


