import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick
import qs.services

// TODO: add "x" you can click to dismiss

Scope {
    NotificationServer {
        id: notificationServer
        readonly property bool centerOpen: NotificationState.centerOpen
        property ListModel history: ListModel {}
        actionsSupported: true
        bodySupported: true
        imageSupported: true

        onNotification: notification => {
            // console.log("timeout:", n.expireTimeout)
            // console.log("SUMMARY:", n.summary, "BODY:", n.body)

            history.insert(0, {
                summary: notification.summary,
                body: notification.body,
                appName: notification.appName,
                urgency: notification.urgency,
                time: Qt.formatDateTime(new Date(), "HH:mm") // TODO: right format?
            })

            notification.tracked = true
        }
    }

    IpcHandler { // NOTE: run `qs -p ~/.config/quickshell/shell.qml ipc call notifications toggle`
        target: "notifications"
        function toggle(): void { NotificationState.toggle() }
        function show(): void { NotificationState.open() }
        function hide(): void { NotificationState.close() }
    }

    NotificationPopup {
        server: notificationServer
    }

    NotificationCenter {
        server: notificationServer
    }
}
