pragma Singleton

import QtQuick

QtObject {
    readonly property string fontFamily: "Adwaita Sans"
    readonly property int pointSize: 18
    readonly property int fontWeight: 680

    readonly property int _barHeight: 32
    readonly property int barHeight: Screen ? Math.floor(Screen.height * _barHeight / 1080) : _barHeight

    readonly property int barComponentSpacing: Math.round(Screen.width * 0.008)

    // Catppuccin Frappe
    readonly property string crust: "#232634"
    readonly property string mantle: "#292c3c"
    readonly property string base: "#303446"
    readonly property string surface0: "#414559"

    readonly property string red: "#e78284"
    readonly property string peach: "#ef9f76"
    readonly property string yellow: "#e5c890"
    readonly property string green: "#a6d189"
    readonly property string sapphire: "#85c1dc"
    readonly property string blue: "#8caaee"
    readonly property string lavender: "#babbf1"

    readonly property string light_blue: "#c6d0f5"

    readonly property string transparent_grey: Qt.rgba(0.28, 0.24, 0.28, 0.49)
    readonly property string transparent_grey_border: Qt.rgba(0.24, 0.24, 0.25, 0.514)
}
