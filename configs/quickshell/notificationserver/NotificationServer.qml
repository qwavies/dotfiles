import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick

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

    NotificationPopup {
        server: notificationServer
    }

    NotificationCenter {
        server: notificationServer
    }
}
