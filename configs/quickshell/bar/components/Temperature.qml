import QtQuick
import qs.widgets
import qs.services

TopbarElement {
    implicitWidth: temperatureText.implicitWidth + Theme.barComponentSpacing

    TopbarText {
        id: temperatureText
        text: Weather.icon + "  " + Weather.temp
    }
}
