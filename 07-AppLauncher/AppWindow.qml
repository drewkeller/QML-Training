import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import QtQuick.Effects

// Page provides some features that we can make use of:
//   * header (title) and content area
//   * need to match title property to appName using alias
Page {
    id: appWindow

    property color appColor: "white"
    property alias appIcon: appIcon.source // alias to the image in the header/titlebar
    property int windowState: AppWindow.Closed
    property int animationDuration: 500

    enum WindowState {
        Closed, Normal, Maximized
    }

    signal activate

    // When the appWindow is loaded, make it the active/focused one
    Component.onCompleted: {
        appWindow.windowState = AppWindow.Normal
        appWindow.activate();
    }

    // Tap in content area of the window to bring it to the front
    TapHandler {
        onTapped: appWindow.activate()
        gesturePolicy: TapHandler.WithinBounds // prevent tapping through other appWindows
    }

    // we have to define a location, but we start it as invisible
    x: parent.width / 2 - width / 2
    y: parent.height / 2 - height / 2
    width: 640
    height: 480
    scale: 0
    opacity: 0

    background: RectangularShadow {
        color: "black"
        radius: 16
        blur: appWindow.activeFocus ? 32 : 16
        cached: true
        spread: 0
        offset {
            x: 4
            y: 4
        }

        Rectangle {
            anchors.fill: parent
            color: "black"
            radius: 8
        }

        Rectangle {
            anchors.fill: parent
            color: appWindow.appColor
            opacity: appWindow.focus ? 0.5 : 0.25
            radius: 8
            border.color: appWindow.focus ? "gray" : "black"
        }
    }

    header: Control {
        height: 40
        font.pixelSize: 22

        // groy out the title when the window isn't active
        palette {
            buttonText: "white"
            windowText: appWindow.focus ? "white" : "gray"
        }
        background: Rectangle {
            radius: 8
            color: "#88000000"
            border.color: appWindow.focus ? "gray" : "black"
        }

        // same image as the launcher icon, sized to fill the height of the header
        Image {
            id: appIcon
            anchors {
                top: parent.top
                bottom: parent.bottom
                left: parent.left
                margins: 4
            }
            fillMode: Image.PreserveAspectFit
        }

        Label {
            anchors.centerIn: parent
            text: appWindow.title
        }

        // control buttons
        RowLayout {
            anchors {
                top: parent.top
                bottom: parent.bottom
                right: parent.right
                margins: 4
            }

            RoundButton {
                id: maximizeButton
                Layout.fillHeight: true
                Layout.preferredWidth: height
                radius: 4
                palette.button: "darkgreen"
                // draw a square in the button
                Rectangle {
                    anchors.fill: parent
                    anchors.margins: 6
                    color: "transparent"
                    radius: 2
                    border.color: palette.buttonText
                    border.width: 2
                }
                onClicked: appWindow.toggleMaximize()
            }
            RoundButton {
                id: closeButton
                Layout.fillHeight: true
                Layout.preferredWidth: height
                radius: 4
                palette.button: "darkred"
                text: "X"
                onClicked: appWindow.windowState = AppWindow.Closed
            }
        }

        // since these are in the header, they only works if dragging/tapping the header
        DragHandler {
            target: appWindow
            onActiveChanged: if(active) appWindow.activate()
        }
        TapHandler {
            onTapped: appWindow.activate()
            onDoubleTapped: appWindow.toggleMaximize()
        }

    }

    // toggle between maximized and normal states
    function toggleMaximize() {
        appWindow.activate()
        appWindow.windowState = appWindow.windowState === AppWindow.Normal ? AppWindow.Maximized : AppWindow.Normal
    }

    // a list of State items, which set multiple properties to define each state
    // The name of each is related to the WindowState enum.
    states: [
        State {
            name: "closed"
            when: appWindow.windowState == AppWindow.Closed
            PropertyChanges {
                appWindow {
                    opacity: 0
                    scale: 0
                }
            }
        },

        State {
            name: "normal"
            when: appWindow.windowState == AppWindow.Normal
            PropertyChanges {
                appWindow {
                    opacity: 1
                    scale: 1
                }
            }
        },

        State {
            name: "maximized"
            extend: "normal" // do the same as "normal" state, plus some extra stuff
            when: appWindow.windowState == AppWindow.Maximized
            AnchorChanges {
                target: appWindow
                anchors {
                    left: appWindow.parent.left
                    right: appWindow.parent.right
                    top: appWindow.parent.top
                    bottom: appWindow.parent.bottom
                }
            }
        }
    ]

    // a list of transitions between the states
    transitions: [
        Transition {
            from: "closed"
            to: "normal"
            NumberAnimation {
                duration: appWindow.animationDuration
                properties: "opacity, scale"
                easing.type: Easing.OutQuad
            }
        },

        Transition {
            from: "normal"
            to: "maximized"
            reversible: true // can apply state change in either direction
            AnchorAnimation {
                duration: appWindow.animationDuration
                easing.type: Easing.OutQuad
            }
        },

        // Closing the window from any state: destroy the window after it completes the animation
        Transition {
            from: "*"
            to: "closed"
            SequentialAnimation {
                NumberAnimation {
                    duration: appWindow.animationDuration
                    properties: "opacity, scale"
                    easing.type: Easing.OutQuad
                }
                ScriptAction {
                    script: { appWindow.destroy() }
                }
            }
        }

    ]
}
