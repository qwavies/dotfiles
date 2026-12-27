import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services

TopbarElement {
    implicitWidth: temperatureText.implicitWidth + 30 // TODO:

    TopbarText {
        id: temperatureText
        text: Weather.icon + "  " + Weather.temp
    }
}
