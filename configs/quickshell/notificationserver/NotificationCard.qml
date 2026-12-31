import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import qs.services

// need to add mouse area logic
// - to highlight selected
// - when clicked, open the app it sent from
Rectangle {
    id: notificationCard
    required property var modelData

    Layout.fillWidth: true
    Layout.preferredHeight: 80
    radius: 8
    color: Theme.transparent_grey
    border.width: 2
    border.color: modelData.urgency === NotificationUrgency.Critical ? Theme.red : Theme.blue

    RowLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Image {
            Layout.preferredHeight: 36
            Layout.preferredWidth: 36
            Layout.alignment: Qt.AlignTop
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
                wrapMode: Text.WordWrap
            }
        }
    }
}
