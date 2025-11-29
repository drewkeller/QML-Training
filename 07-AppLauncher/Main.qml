import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: rootWindow

    width: 640
    height: 480
    visible: true
    title: qsTr("FluidAnimations")

    Item {
        id: constants
        readonly property int iconSize: 48
        readonly property int barHeight: 120
    }

    /* Requirements Summary
        Create a desktop launcher bar with icons representing
        applications on any edge of the screen.
        Ensure the icons include the name of the application.
        Animate the icons to enlarge on mouse hover,
        and return to normal size when not hovering.
        Select suitable animation to create a pleasing "wave"
        effect when the mouse hovers over it.
        Create Items representing application windows,
        suitably positioned on the desktop.
        Each Item should visually reference the application
        (icon, name, background color) and have three states:
        "closed", "open", and "maximized", caused by user actions.
        Use Transitions and AnchorChanges to animate properties
        between the state changes.
    */

    background: Image {
        anchors.fill: parent
        source: Qt.resolvedUrl("images/wallpaper.jpg")
    }

    // Launcher bar
    Rectangle {
        id: launcherBar
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"
        width: parent.width
        height: constants.barHeight

        AppModel { id: appModel }

        RowLayout {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 10
            anchors.bottomMargin: 10
            spacing: 24

            Repeater {
                model: appModel

                LauncherIcon {
                    Layout.alignment: Qt.AlignBottom
                }
            }
        }
    }
    Rectangle {
        anchors.fill: launcherBar
        color: "black"
        opacity: 0.2
    }

}
