import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services

BarWrapper {
    // TODO: when weather has yet to fetch any data, set visible to false
    // visible: false
    RowLayout {
        spacing: 8
        BarText {
            text: Weather.icon
        }

        BarText {
            text: Weather.temp
        }
    }
}
