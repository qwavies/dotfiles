pragma Singleton

import QtQuick
import Quickshell

Singleton {
    property bool centerOpen: false

    function toggle(): void {
        centerOpen = !centerOpen
    }

    function open(): void {
        centerOpen = true
    }

    function close(): void {
        centerOpen = false
    }
}
