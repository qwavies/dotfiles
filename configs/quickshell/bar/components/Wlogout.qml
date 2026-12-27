import QtQuick
import Quickshell
import Quickshell.Io
import qs.widgets

TopbarElement {
    implicitWidth: wlogoutText.implicitWidth + 10 // TODO:

    TopbarText {
        id: wlogoutText
        text: "󰣇"
        color: "white"
    }

    Process {
        id: wlogoutProc
        command: [Quickshell.env("HOME") + "/.config/wlogout/wlogout.sh"]
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: wlogoutProc.running = true
    }
}
