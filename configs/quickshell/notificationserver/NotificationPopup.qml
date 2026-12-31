import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

PanelWindow {
    id: popupWindow
    required property var server

    visible: !popupWindow.server.centerOpen
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "quickshell-notification-popup"

    anchors.top: true
    anchors.right: true

    implicitWidth: Screen.width * 0.12
    implicitHeight: Math.max(1, notificationPopup.implicitHeight)
    color: "transparent"

    exclusionMode: ExclusionMode.Ignore

    ColumnLayout {
        id: notificationPopup
        width: parent.width
        spacing: 10

        Repeater {
            model: popupWindow.server.trackedNotifications
            delegate: NotificationCard {
                id: notificationCard
                Timer {
                    running: true
                    interval: {
                        if (notificationCard.modelData.expireTimeout === -1 && notificationCard.modelData.urgency === NotificationUrgency.Critical) {
                            return 6000
                        } else if (notificationCard.modelData.expireTimeout === -1) {
                            return 3000
                        } else {
                            return notificationCard.modelData.expireTimeout
                        }
                    }
                    onTriggered: notificationCard.modelData.dismiss()
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: notificationCard.modelData.dismiss()
                }
            }
        }
    }
}
