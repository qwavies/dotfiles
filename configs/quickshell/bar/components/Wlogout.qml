import QtQuick
import Quickshell
import Quickshell.Io
import qs.widgets
import qs.services

TopbarElement {
    implicitWidth: wlogoutText.implicitWidth + (Theme.barComponentSpacing * 0.3)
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
