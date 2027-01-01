import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import qs.services

Rectangle {
    id: notificationCard
    required property var modelData

    readonly property int cardWidth: Math.round(Screen.width * 0.12)
    readonly property int minCardHeight: 75
    readonly property int contentPadding: 10
    readonly property int imageSize: Math.round(cardWidth * 0.12)

    implicitWidth: cardWidth
    implicitHeight: Math.max(minCardHeight, contentLayout.implicitHeight + contentPadding * 2)
    radius: 14
    color: Theme.transparent_grey
    border.width: 2
    border.color: modelData.urgency === NotificationUrgency.Critical ? Theme.red : Theme.blue

    RowLayout {
        id: contentLayout
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: notificationCard.contentPadding
        anchors.rightMargin: notificationCard.contentPadding
        spacing: 10

        Image {
            Layout.preferredHeight: notificationCard.imageSize
            Layout.preferredWidth: notificationCard.imageSize
            Layout.alignment: Qt.AlignVCenter
            fillMode: Image.PreserveAspectFit
            visible: source.toString() !== ""
            source: notificationCard.modelData.image || notificationCard.modelData.appIcon || ""
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                Layout.fillWidth: true
                text: notificationCard.modelData.summary
                color: "white"
                font.bold: true
                font.pointSize: Theme.pointSize - 1
                font.weight: Theme.fontWeight
                font.family: Theme.fontFamily
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: notificationCard.modelData.body
                color: "white"
                font.pointSize: Theme.pointSize - 3
                font.weight: Theme.fontWeight * 0.8
                font.family: Theme.fontFamily
                wrapMode: Text.Wrap
            }
        }
    }
}
