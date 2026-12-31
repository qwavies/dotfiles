import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

// TODO: add "x" you can click to dismiss

Scope {
    NotificationServer {
        id: notificationServer
        property bool centerOpen: false
        property ListModel history: ListModel {}
        actionsSupported: true
        bodySupported: true
        imageSupported: true

        onNotification: n => {
            // console.log("timeout:", n.expireTimeout)
            // console.log("SUMMARY:", n.summary, "BODY:", n.body)

            history.insert(0, {
                summary: n.summary,
                body: n.body,
                appName: n.appName,
                urgency: n.urgency,
                time: Qt.formatDateTime(new Date(), "HH:mm") // TODO: right format?
            })

            n.tracked = true
        }
    }

    IpcHandler { // NOTE: run `qs -p ~/.config/quickshell/shell.qml ipc call notifications toggle`
        target: "notifications"
        function toggle(): void { notificationServer.centerOpen = !notificationServer.centerOpen}
        function show(): void { notificationServer.centerOpen = true }
        function hide(): void { notificationServer.centerOpen = false }
    }

    // Area where new notifs are located
    PanelWindow {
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
                model: notificationServer.trackedNotifications
                visible: notificationServer.centerOpen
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

    // NOTE: notif center
    PanelWindow {
        visible: notificationServer.centerOpen
        anchors.top: true
        anchors.right: true

        implicitWidth: 380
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
                anchors.fill: parent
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
                        // visible: notificationServer.history.count > 0
                        color: "cyan"

                        MouseArea {
                            anchors.fill: parent
                            onClicked: notificationServer.history.clear()
                            cursorShape: Qt.PointingHandCursor
                        }
                    }
                }

                // actual list of notifications
                ColumnLayout {
                    id: cardCol
                    implicitWidth: parent.width
                    // anchors.margins: 8
                    spacing: 2

                    Repeater {
                        model: notificationServer.history

                        delegate: NotificationCard {}
                    }
                }
            }
        }
    }
}
