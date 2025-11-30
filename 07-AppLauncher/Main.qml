pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: rootWindow

    width: 800
    height: 600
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

    // appWindow area
    Item  {
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: parent.height - constants.barHeight

        // holds windows that are inactive
        Item {
            id: inactiveLayer
            anchors.fill: parent
        }

        // holds the active window (this needs to be declared after the inactiveLayer item so it is higher in the z-order)
        Item {
            id: activeLayer
            anchors.fill: parent
            QtObject {
                id: _private
                property AppWindow activeAppWindow: null
            }
            function activate(appWindow: AppWindow) {
                // if there is an existing active window, parent it to the inactiveLayer
                if(_private.activeAppWindow && _private.activeAppWindow !== appWindow) {
                    _private.activeAppWindow.parent = inactiveLayer
                }
                appWindow.parent = activeLayer
                _private.activeAppWindow = appWindow
                appWindow.focus = true
            }
        }
    }

    // Launcher bar
    Rectangle {
        anchors.fill: launcherBar
        color: "black"
        opacity: 0.2
    }
    Rectangle {
        id: launcherBar
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"
        width: parent.width
        height: constants.barHeight

        signal activateWindow(AppWindow appWindow)
        onActivateWindow: (appWindow) => { activeLayer.activate(appWindow) }

        Component {
            id: appWindowComponent
            AppWindow {
                id: appWindow
                onActivate: launcherBar.activateWindow(appWindow)
            }
        }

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

                    onClicked: {
                        appWindowComponent.createObject(launcherBar, {title: appName, appColor: appColor, appIcon: appIcon})
                    }
                }
            }
        }
    }

}
