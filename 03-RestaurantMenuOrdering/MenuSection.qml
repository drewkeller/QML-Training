import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Page {
    id: section

    property string sectionName;
    property real price;
    default property alias lineItems: lineItems.data
    property real subTotal: updateSubtotal()

    function updateSubtotal () {
        var total = 0;
        for(var i = 0; i < lineItems.children.length; i++) {
            var item = lineItems.children[i];
            total += item.subTotal;
        }
        //console.log("Updated subtotal for " + sectionName + ": " + total);
        return total;
    }

    // Maybe there is a way to get this from the window without assigning to each section?
    FontLoader {
        id: ryeFont
        source: Qt.resolvedUrl("fonts/Rye/Rye-Regular.ttf")
    }

    background: null

    header: ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        Label {
            id: titleLabel
            text: section.sectionName
            font.family: ryeFont.font.family
            font.pixelSize: 18
            color: palette.accent
            Layout.fillWidth: true
            background: null
        }
        Rectangle {
            height: 2
            color: palette.accent
            Layout.fillWidth: true
        }
    }

    ColumnLayout {
        id: lineItems
        spacing: 10

        anchors {
            fill: parent
            topMargin: 10
        }

        onChildrenChanged: updateSubtotal()
    }
}
