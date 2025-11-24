pragma Singleton

import QtQuick

QtObject {
    property bool darkMode: true

    // replace "var" with explicit type
    readonly property color foreground: darkMode ? "white" : "black"
    readonly property color background: darkMode ? "black" : "white"

    // add type declarations
    function updateBodyPixelSize(pixelSize: int): void {
        body.pixelSize = pixelSize
    }

    property font title: {
        "family": "Arial",
        "pixelSize": 32
    }
    property font heading1: {
        "family": "Arial",
        "pixelSize": 24
    }
    property font body: {
        "family": "Times New Roman",
        "pixelSize": 16
    }
}
