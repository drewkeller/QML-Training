import QtQuick
import QtQuick.Controls.Basic

Rectangle {
    id: root

    required property string appName
    required property string appIcon
    required property color appColor

    onAppIconChanged: image.source = Qt.resolvedUrl(root.appIcon);

    implicitWidth: 60
    implicitHeight: 100
    color: "transparent"

    Label {
        id: name
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        color: "white"
        text: root.appName
    }

    Rectangle {
        color: root.appColor
        anchors.verticalCenter: root.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        width: 48
        height: 48
        Image {
            id: image
            anchors.fill: parent
        }
    }
}
