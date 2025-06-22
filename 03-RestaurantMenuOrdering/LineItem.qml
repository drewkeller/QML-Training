import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Page {
    id: item

    property string text;
    property real price;
    background: null

    RowLayout {

        anchors.fill: parent
        spacing: 10

         ColumnLayout {
             Layout.fillHeight: true
             Layout.fillWidth: true

            Label {
                id: itemText
                text: item.text
                Layout.fillWidth: true
                background: null
            }

            Label {
                id: priceText
                font.italic: true
                text: "$ " + item.price.toFixed(2)
                color: palette.mid
                horizontalAlignment: Text.AlignRight
                Layout.fillWidth: true
                background: null
            }
        }

        SpinBox {
            id: quantity
            Layout.fillHeight: true
            visible: !isFiller
        }
    }
}
