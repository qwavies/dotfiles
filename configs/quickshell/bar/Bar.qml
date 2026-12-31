import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.services

Variants { // ensures that bar is on all monitors
    model: Quickshell.screens

    delegate: Component {
        PanelWindow {
            WlrLayershell.namespace: "quickshell-bar"

            required property var modelData
            screen: modelData

            anchors {
                top: true
                left: true
                right: true
            }

            implicitHeight: Theme.barHeight
            color: "transparent"

            Rectangle {
                id: topbar
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter

                implicitWidth: Math.round(Screen.width * 0.45)
                implicitHeight: Math.round(Theme.barHeight * 0.82)

                radius: height * 0.45
                color: Theme.transparent_grey
                border.width: Math.round(height * 0.04)
                border.color: Theme.transparent_grey_border


                BarLeft {}

                BarMiddle {}

                BarRight {}
            }
        }
    }

}
