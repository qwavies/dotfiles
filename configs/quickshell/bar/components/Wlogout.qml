import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Io
import qs.widgets

WrapperMouseArea {
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: wlogoutProc.running = true

    WrapperRectangle {
        margin: 6
        color: "transparent"
        BarText { // TODO: to be changed to pure qml later
            text: "󰣇"
            color: "white"

            // MouseArea {
            //     anchors.fill: parent
            //     hoverEnabled: true
            //     cursorShape: Qt.PointingHandCursor
            //     onClicked: wlogoutProc.running = true
            // }

            Process {
                id: wlogoutProc
                command: [Quickshell.env("HOME") + "/.config/wlogout/wlogout.sh"]
            }
        }
    }
}
