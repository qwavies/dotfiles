import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.services
import qs.bar.components // TODO: ???

Variants { // ensures that bar is on all monitors
    model: Quickshell.screens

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
            color: Qt.rgba(0.24, 0.24, 0.25, 0.49)
            border.width: 2
            border.color: Qt.rgba(0.24, 0.24, 0.25, 0.514)


            BarLeft {}

            BarMiddle {}

            BarRight {}

            /*
             TODO: 
             - [ ] see if I still like white buttons or just transparent all the way
             - [ ] dynamic font size
             - [ ] drop shadow for text
             - [ ] everything else
             - [ ] transform the bar or dropdown menus?
             */
        }
    }
}
