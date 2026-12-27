import QtQuick
import Quickshell
import Quickshell.Wayland

Variants { // ensures that wallpaper is applied to all monitors
    model: Quickshell.screens
    PanelWindow {
        required property var modelData
        screen: modelData
        WlrLayershell.layer: WlrLayer.Background
        exclusionMode: ExclusionMode.Ignore
        anchors {
            left: true
            right: true
            top: true
            bottom: true
        }

        Image {
            width: parent.width
            height: parent.height
            fillMode: Image.PreserveAspectCrop
            source: Quickshell.env("HOME") + "/Pictures/wallpapers/96_camera.jpg"
            // source: Quickshell.env("HOME") + "/Pictures/wallpapers/96_glasses.jpg"
            // source: Quickshell.env("HOME") + "/Pictures/wallpapers/katawoka029.png"
        }
    }
}

