import qs.bar.components
import QtQuick.Layouts

RowLayout {
    anchors.right: parent.right
    anchors.rightMargin: Math.round(parent.width * 0.008)
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    spacing: Math.round(parent.width * 0.004)

    Temperature {} // TODO
    Volume {}// TODO
    Notifications {} // TODO
}
