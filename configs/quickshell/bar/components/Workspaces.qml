import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs.services
import qs.widgets

RowLayout {
    spacing: Math.round(Theme.barHeight * 0.12)
    Repeater {
        model: Hyprland.workspaces

        Rectangle {
            id: wsDelegate
            required property var modelData

            implicitHeight: Theme.barHeight * 0.5
            implicitWidth: Theme.barHeight * 0.5
            radius: Math.round(height * 0.3)
            color: {
                if (wsDelegate.modelData.urgent) return Theme.red
                if (wsDelegate.modelData.active || mouseArea.containsMouse) return Theme.blue
                return Theme.light_blue
            }

            TopbarText {
                text: wsDelegate.modelData.id
                color: Theme.crust

                layer.enabled: false
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + wsDelegate.modelData.id + " })")
            }

            Behavior on color {
                ColorAnimation {
                    duration: 200
                    easing.type: Easing.OutCubic
                }
            }
        }
    }
}

