import QtQuick
import QtQuick.Effects
import qs.services

Text {
    anchors.centerIn: parent
    font.family: Theme.fontFamily
    font.pointSize: Theme.pointSize
    font.weight: Theme.fontWeight
    color: Theme.light_blue

    layer.enabled: true
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: Theme.transparent_grey
        shadowHorizontalOffset: 1
        shadowVerticalOffset: 1
        blurMax: 4
        shadowOpacity: 0.6
    }
}
