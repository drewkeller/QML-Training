import QtQuick
import QtQuick.Controls.Basic

Page {
    id: root

    // Add properties and use the built-in "modelData" and "index"
    required property Chapter modelData
    required property int index

    // Add objectName numbered by index so tools and C++ code can find all the instances in the list
    objectName: `Page ${root.index + 1}`

    padding: 8

    header: Label {
        // remove unused id

        leftPadding: 8

        font: Theme.heading1
        // fix unqualified properties and use interpolated string
        text: `Chapter ${root.index + 1}: ${root.modelData.title}`
    }

    Flickable {
        id: flickable

        anchors.fill: parent
        clip: true
        contentHeight: pageContent.height // free to expand
        contentWidth: pageContent.width // which is clamped to the flickable width

        Label {
            id: pageContent

            font: Theme.body
            // explicitly qualify and call out the modelData
            text: root.modelData.text
            // flickable is the parent (the visual parent might be different)
            width: flickable.width
            wrapMode: Label.Wrap
        }
    }

    background: Rectangle {
        // the id is not used

        color: Theme.background
    }
}
