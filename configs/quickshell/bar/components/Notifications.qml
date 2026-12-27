import QtQuick
import Quickshell.Io
import qs.widgets

TopbarElement {
    implicitWidth: notificationText.implicitWidth + 30 // TODO:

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
