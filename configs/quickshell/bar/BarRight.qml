import qs.bar.components
import QtQuick.Layouts

RowLayout {
    anchors.right: parent.right
    anchors.rightMargin: 12 // TODO:
    anchors.verticalCenter: parent.verticalCenter
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    spacing: 5 // TODO:

    Temperature {} // TODO
    Volume {}// TODO
    Notifications {} // TODO
}
