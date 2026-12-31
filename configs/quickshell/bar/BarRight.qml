import qs.bar.components
import QtQuick.Layouts

RowLayout {
    anchors.right: parent.right
    anchors.rightMargin: Math.round(parent.width * 0.008)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Math.round(parent.width * 0.004)

    Temperature {} // TODO
    Volume {}// TODO
    Notifications {} // TODO
}
