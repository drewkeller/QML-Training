import QtQuick
import QtQuick.Controls.Basic

Rectangle {
    id: root

    required property string appName
    required property string appIcon
    required property color appColor

    property real scale: hoverHandler.hovered ? 1.5 : 1

    signal clicked

    onAppIconChanged: image.source = Qt.resolvedUrl(root.appIcon);

    implicitHeight: image.height * scale + 4
    implicitWidth: image.width * scale + 4
    color: root.appColor

    Behavior on scale {
        NumberAnimation {
            easing.type: Easing.InOutBounce
        }
    }

    opacity: hoverHandler.hovered ? 1 : 0.5
    Behavior on opacity {
        NumberAnimation {
            easing.type: Easing.InOutQuad
        }
    }

    Image {
        id: image
        anchors.centerIn: parent
        width: 48
        height: 48
        scale: root.scale
    }

    Label {
        id: name
        anchors {
            horizontalCenter: parent.horizontalCenter
            bottom: parent.top
            bottomMargin: 16
        }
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

    HoverHandler {
        id: hoverHandler
    }

    TapHandler {
        onTapped: root.clicked()
    }
}
