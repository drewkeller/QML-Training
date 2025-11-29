import QtQuick
import QtQuick.Controls.Basic

Rectangle {
    id: root

    required property string appName
    required property string appIcon
    required property color appColor

    property real scale: hoverHandler.hovered ? 1.5 : 1

    onAppIconChanged: image.source = Qt.resolvedUrl(root.appIcon);

    implicitHeight: image.height * scale + 4
    implicitWidth: image.width * scale + 4
    color: "yellow"

    Behavior on scale {
        NumberAnimation {
            easing.type: Easing.InOutQuad
        }
    }

    Label {
        id: name
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: image.top
        padding: 6
        scale: root.scale
        color: "white"
        text: root.appName

        font.pixelSize: 12
        horizontalAlignment: Qt.AlignHCenter
        background: Rectangle {
            color: "gray"
            radius: 8
        }
    }

    // icon with colored background
    Rectangle {
        color: root.appColor
        anchors.fill: image
        scale: root.scale
    }
    Image {
        id: image
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        width: 48
        height: 48
        scale: root.scale
    }

    HoverHandler {
        id: hoverHandler
    }
}
