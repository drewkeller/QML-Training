pragma ComponentBehavior: Bound
// for permitting access to window.themeColor
// from inside any component declarations in this file

import QtQuick
import QtQuick.Effects

Window {
    id: window

    /* Your solution should contain these key features:

    - Add a Window with dimensions which resemble the kind of
      remote control shape you want

    - Using components from the Qt Quick module such as Text,
      Image, Rectangle and any other components you want to use
      in your design, construct your shape, colors and layout of
      the elements you need.

    - You should include a number of Buttons providing features
      such as Volume +/-, Mute, Channel +/-, Power on/off, and
      perhaps even some cursor arrows.

    - Add image resources to your project and use them in your
      design and try to show how the image URL might be changed
      using bindings inside a string template expression.

    - Add a font to your project and use a FontLoader to be able
      to use the font in your Text components.

    - Create re-usable items using inline components adding any
      "required" properties where necessary

    - Using bindings and signal handlers to connect your UI
      elements to the provided tvControl object (below) so that
      interacting with your Buttons for example, could change
      the visible, enabled, or color of some of the other
      elements based on the changed state of the tvControl
      object’s properties.

    */

    // Here we have chosen a reasonable shape for your
    // remote control, but feel free to design your own.
    width: 240
    height: 740
    visible: true
    color: "black"

    // the window provides a themeColor property which you
    // may use wherever you need to refer to the same color
    property color themeColor: "silver"

    /* Here are a few components you can use to get you going */

    component BorderGradient: Rectangle {
        id: borderGradientRectangle

        // BorderGradient:
        // A simple Rectangle with a 2-color gradient

        // We use the Rectangle's own color property as
        // the first gradient stop color (so we upgrade the
        // color property to a required property)
        property color color2: borderGradientRectangle.color.darker()

        color: window.themeColor

        gradient: Gradient {
            GradientStop {
                position: 0
                color: borderGradientRectangle.color
            }
            GradientStop {
                position: 1
                color: borderGradientRectangle.color2
            }
        }
    }

    component DoubleBorderGradient: BorderGradient {
        id: doubleBorderGradient

        // DoubleBorderGradient:
        // A BorderGradient with another one nested inside
        // with a specified innerMargin

        property int innerMargin: 2

        BorderGradient {
            // inner gradient
            anchors {
                fill: parent
                margins: doubleBorderGradient.innerMargin
            }

            radius: doubleBorderGradient.radius - doubleBorderGradient.innerMargin

            // swap the colors around
            color: doubleBorderGradient.color2
            color2: doubleBorderGradient.color
        }
    }

    component Button: DoubleBorderGradient {
        id: button

        // Button:
        // A clickable DoubleBorderGradient with a useful
        // clicked signal and a pressed property alias

        readonly property alias pressed: tapHandler.pressed
        signal clicked

        implicitWidth: 100
        implicitHeight: 40

        radius: Math.min(width, height) / 2

        color: tapHandler.pressed ? window.themeColor : window.themeColor.darker()
        color2: tapHandler.pressed ? window.themeColor.darker() : window.themeColor

        TapHandler {
            id: tapHandler
            gesturePolicy: TapHandler.WithinBounds
            onTapped: button.clicked()
        }
    }

    component ButtonImage: Image {
        id: buttonImage

        required property string imageName
        property int imageSize: 25

        anchors.centerIn: parent
        width:  imageSize
        height: imageSize
        source: Qt.resolvedUrl("images/" + imageName + ".svg")
        fillMode: Image.PreserveAspectFit
    }

    component CircleButton: Button {
        id: circleButton

        property alias imageName: circleButtonImage.imageName
        property alias imageSize: circleButtonImage.imageSize

        // CircleButton:
        // A circular Button for convenience

        width: 200
        height: width // a circle

        // The CircleButton uses Item's containmentMask
        // property to return the boolean result of a
        // simplified test to check if the point is inside
        // the circle or not.
        containmentMask: QtObject {
            function contains(clickPoint: point) : bool {
                return (Math.pow(clickPoint.x - circleButton.radius, 2) +
                        Math.pow(clickPoint.y - circleButton.radius, 2))
                        < Math.pow(circleButton.radius, 2)
            }
        }

        ButtonImage {
            id: circleButtonImage
        }
    }

    component UpDownButton: DoubleBorderGradient {
        id: upDownButton

        signal upClicked
        signal downClicked

        readonly property alias upPressed: upMouseArea.pressed
        readonly property alias downPressed: downMouseArea.pressed

        property int imageSize: 25
        property alias upImageName: upButtonImage.imageName
        property alias downImageName: downButtonImage.imageName

        height: parent.height
        width: 50
        radius: width / 2

        color: upPressed || downPressed ? window.themeColor : window.themeColor.darker()
        color2: upPressed || downPressed ? window.themeColor.darker() : window.themeColor

        MouseArea {
            id: upMouseArea
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.verticalCenter
            onClicked: upDownButton.upClicked()
        }

        MouseArea {
            id: downMouseArea
            anchors.top: parent.verticalCenter
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            onClicked: upDownButton.downClicked()
        }

        ButtonImage {
            id: upButtonImage
            anchors {
                centerIn: undefined
                top: parent.top
                topMargin: radius - imageSize / 2
                horizontalCenter: parent.horizontalCenter
            }
        }

        ButtonImage {
            id: downButtonImage
            anchors {
                centerIn: undefined
                bottom: parent.bottom
                bottomMargin: radius - imageSize / 2
                horizontalCenter: parent.horizontalCenter
            }
        }
    }

    FontLoader {
        id: screenFont
        source: "fonts/Silkscreen/Silkscreen-Regular.ttf"
    }

    QtObject {
        id: tvControl

        // The tvControl object is provided for you to use as a
        // mock back-end providing a number of typical properties
        // and features you might find on a remote control.
        // There are even 5 channels with sample channelNames.

        property int channelNumber: 0
        readonly property string channelNumberString: `Channel ${channelNumber.toString().padStart(2,"0")}`
        readonly property string channelName: channelNames[channelNumber]

        // TV Features
        property bool closedCaptionsEnabled: true
        property bool hdrEnabled: true
        property bool castConnected: true
        property bool listening: false
        property bool muted: false
        property real volume: 0.75
        readonly property bool soundOn: !muted && volume > 0

        function incrementVolume() {
            volume = Math.min(1, volume + 0.1)
        }

        function decrementVolume() {
            volume = Math.max(0, volume - 0.1)
        }

        function incrementChannel() {
            channelNumber = channelNumber == channelNames.length - 1 ? 0 : ++channelNumber;
        }

        function decrementChannel() {
            channelNumber = channelNumber == 0 ? channelNames.length - 1 : --channelNumber;
        }

        property list<string> channelNames: [
            "News Station",
            "Comedy Cable",
            "Eats and Beats",
            "Weather",
            "Cartoons",
            "Reality TV"
        ]
    }

    // Here we provide a suggested remote control background
    DoubleBorderGradient {
        id: remoteControlBackground

        anchors.fill: parent
        innerMargin: 8
        radius: 40
    }

    // As a demonstration of one of the Button types,
    // we add a power button.
    CircleButton {
        id: powerButton
        imageName: "power"

        anchors {
            top: parent.top
            right: parent.right
            topMargin: 20
            rightMargin: 20
        }
        width: 40
        height: 40
        color: "darkred"

        onClicked: window.close()
    }

    Rectangle {
        id: screen

        readonly property color itemColor: "black" // "#516620"

        height: 120
        width: 200
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            topMargin: 80
        }
        radius: 10

        DoubleBorderGradient {
            color: "#7C9545"
            color2: "#81A62E"
            anchors.fill: parent
            innerMargin: 2
            radius: 8
        }

        // container for items on the screen
        Item {
            anchors {
                fill: parent
                margins: 10
            }

            // Reducing opacity makes black items appear more realistive of an LCD.
            // Setting color on each item directly would also work except for the images.
            // Images could be recolored using MultiEffect (see below), but for simplicity,
            // I'll just use opacity.
            // https://stackoverflow.com/questions/70809206/color-overlay-an-image-in-qml-qt6
            opacity: 0.35

            component ScreenText: Text {
                color: screen.itemColor
                font.family: screenFont.font.family
                font.pointSize: 16
                font.capitalization: "AllUppercase"
                anchors.left: parent.left
                anchors.right: volumeContainer.left
            }

            component ScreenIcon: Image {
                height: 40
                width: 40
                anchors.bottomMargin: -5
                anchors.bottom: parent.bottom
            }

            Rectangle {
                id: volumeContainer
                width: 15
                height: parent.height
                anchors.right: parent.right
                border.color: screen.itemColor
                border.width: 2
                color: "transparent"

                Rectangle {
                    id: volumeBar
                    width: parent.width - (2 * parent.border.width)
                    height: (parent.height - (2 * parent.border.width)) * tvControl.volume
                    color: screen.itemColor
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: parent.border.width
                }
            }

            ScreenIcon {
                id: muteIcon
                anchors.right: volumeContainer.left
                source: Qt.resolvedUrl(tvControl.muted ? "images/speaker_muted.svg" : "images/speaker.svg")
                //mipmap: true
                //visible: false
            }
            // MultiEffect {
            //     source: muteIcon
            //     anchors.fill: parent
            //     colorization: 1
            //     brightness: 1
            //     colorizationColor: screen.itemColor
            // }

            ScreenIcon {
                id: ccIcon
                anchors.left: parent.left
                anchors.leftMargin: -5
                source: Qt.resolvedUrl("images/closed_caption.svg")
                visible: tvControl.closedCaptionsEnabled
            }

            ScreenIcon {
                id: hdrIcon
                anchors.left: ccIcon.right
                source: Qt.resolvedUrl("images/hdr_on.svg")
                visible: tvControl.hdrEnabled
            }

            ScreenIcon {
                id: castIcon
                anchors.left: hdrIcon.right
                source: Qt.resolvedUrl("images/cast_connected.svg")
                visible: tvControl.castConnected
            }

            ScreenText {
                id: channelNumber1
                text: tvControl.channelNumberString
                font.bold: true
                anchors.top: parent.top
            }

            ScreenText {
                id: channelName1
                text: tvControl.channelName
                font.pointSize: 12
                anchors.top: channelNumber1.bottom
            }

        }

    }

    Rectangle {
        id: buttonRow

        width: screen.width
        height: 75
        anchors.top: screen.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"

        component ButtonRowButton: Button {
            property string imageName: ""
            readonly property int padding: 10

            width: (screen.width - (padding * 3)) / 4
            height: width * 0.85
            radius: height / 2
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: padding

            Image {
                source: Qt.resolvedUrl("images/" + imageName +"_white.svg")
                height: parent.height * 0.70
                anchors.centerIn: parent
                fillMode: Image.PreserveAspectFit
            }

            BorderGradient {
            }
        }

        ButtonRowButton {
            id: ccButton
            imageName: "closed_caption"
            anchors.left: parent.left
            anchors.leftMargin: 0
            onClicked: tvControl.closedCaptionsEnabled = !tvControl.closedCaptionsEnabled
        }
        ButtonRowButton {
            id: hdrButton
            imageName: "hdr_on"
            anchors.left: ccButton.right
            onClicked: tvControl.hdrEnabled = !tvControl.hdrEnabled
        }
        ButtonRowButton {
            id: castButton
            imageName: "cast"
            anchors.left: hdrButton.right
            onClicked: tvControl.castConnected = !tvControl.castConnected
        }
        ButtonRowButton {
            id: muteButton
            imageName: "speaker_muted"
            anchors.left: castButton.right
            onClicked: tvControl.muted = !tvControl.muted
        }
    }

    Rectangle {
        id: centerPad

        height: 200
        width: 200
        anchors.top: buttonRow.bottom
        anchors.topMargin: 5
        anchors.horizontalCenter: parent.horizontalCenter

        color: "transparent"

        CircleButton {
            id: rewindButton
            width: 50
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            imageName: "fast_rewind"
        }
        CircleButton {
            id: fastForwardButton
            width: 50
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            imageName: "fast_forward"
        }
        CircleButton {
            id: settingsButton
            width: 50
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            imageName: "settings"
        }
        CircleButton {
            id: playPauseButton
            width: 50
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            imageName: "play_pause"
        }

        CircleButton {
            id: voiceControlButton
            width: 100
            anchors.centerIn: parent
            imageName: "mic_white"
            imageSize: 50
        }

    }

    Rectangle {
        id: upDownButtonArea

        height: 200
        width: 150
        anchors.top: centerPad.bottom
        anchors.topMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"

        UpDownButton {
            id: channelUpDownButton
            upImageName: "plus"
            downImageName: "minus"
            anchors.top: parent.top
            anchors.left: parent.left

            onUpClicked: tvControl.incrementChannel()
            onDownClicked: tvControl.decrementChannel()
        }

        UpDownButton {
            id: volumeUpDownButton
            upImageName: "volume_up"
            downImageName: "volume_down"
            anchors.top: parent.top
            anchors.right: parent.right

            onUpClicked: tvControl.incrementVolume()
            onDownClicked: tvControl.decrementVolume()
        }
    }
}
