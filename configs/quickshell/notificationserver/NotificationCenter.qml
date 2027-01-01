import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

PanelWindow {
    id: centerWindow
    required property var server

    visible: centerWindow.server.centerOpen
    WlrLayershell.layer: WlrLayer.Overlay
    anchors.top: true
    anchors.right: true

    implicitWidth: notificationCenter.implicitWidth + 24
    implicitHeight: notificationCenter.implicitHeight + 24
    color: "transparent"

    exclusionMode: ExclusionMode.Ignore

    Rectangle {
        anchors.fill: parent
        radius: 10
        color: "grey"
        border.width: 2
        border.color: "purple"

        ColumnLayout {
            id: notificationCenter
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 12
            spacing: 10

            RowLayout {
                Layout.fillWidth: true

                Text {
                    Layout.fillWidth: true
                    text: "Notifications"
                    color: "cyan"
                    font.bold: true
                }

                Text {
                    text: "Clear All"
                    // visible: centerWindow.server.history.count > 0
                    color: "cyan"

                    MouseArea {
                        anchors.fill: parent
                        onClicked: centerWindow.server.history.clear()
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }

            // actual list of notifications
            ColumnLayout {
                id: cardCol
                spacing: 2

                Repeater {
                    model: centerWindow.server.history

                    delegate: NotificationCard {}
                }
            }
        }
    }
}
