import QtQuick
import qs.services
import qs.widgets

TopbarElement {
    implicitWidth: volumeText.implicitWidth + Theme.barComponentSpacing

    TopbarText {
        id: volumeText
        property string volumeIcon: {
            if (Audio.muted) return "   "
            else if (Audio.isHeadphones) return "   "
            else if (0.0 < Audio.volume && Audio.volume < 0.5) return "   "
            else if (Audio.volume <= 0.0) return "   "
            else if (Audio.volume >= 0.5) return "    "
            else return "    "
        }
        text: volumeIcon + Math.round(Audio.volume * 100) + "%"

        color: Audio.muted ? Theme.red : Theme.light_blue
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Audio.toggleMute()
        onWheel: (wheel) => {
            const delta = wheel.angleDelta.y > 0 ? 0.05 : -0.05;
            Audio.setVolume(Math.max(0, Math.min(1, Audio.volume + delta)))
        }
    }
}
