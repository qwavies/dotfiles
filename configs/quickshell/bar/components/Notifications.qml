import QtQuick
import Quickshell.Io
import qs.widgets
import qs.services

TopbarElement {
    implicitWidth: notificationText.implicitWidth + Theme.barComponentSpacing

    TopbarText {
        id: notificationText
        text: " " // TODO: show whether or not there are currently notifications
    }

    Process {
        id: swayncProc
        command: ["swaync-client", "-t", "-sw"]
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: swayncProc.running = true
    }
}
