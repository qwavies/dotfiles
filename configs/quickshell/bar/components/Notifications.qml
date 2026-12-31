import QtQuick
import qs.widgets
import qs.services

TopbarElement {
    implicitWidth: notificationText.implicitWidth + Theme.barComponentSpacing

    TopbarText {
        id: notificationText
        text: " " // TODO: show whether or not there are currently notifications
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: NotificationState.toggle()
    }
}
