import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts


ApplicationWindow {
    id: window

    /* Your menu ordering application should contain the following:

        - A variety of Controls from the Qt Quick Controls module
          such as Page, Pane, Button, Slider, RadioButton or Dials.
        - An ApplicationWindow that has a suitably appetising background
        - A cuisine-themed font to use across your whole design.
        - A restaurant name that you can put in the ApplicationWindow header.
        - Customise the ApplicationWindow palette to adjust your Controls' colors
        - Organise your menu into visual Pages with titles for Starters, Mains and Desserts,
          listing some menu items, showing a price and a quantity selection.
        - The total cost of the selected items should be shown in the ApplicationWindow footer
        - Consider how your design could be made from re-usable components as QML Files
        - Add a Button for "submitting" the order and show a visual status that the order
          is busy being processed, and then completed. A Timer can be used to simulate this.
        - If using anchors to arrange your design becomes complex, try using
          RowLayout and ColumnLayout from the Qt Quick Layouts module.
    */

    width: 480
    height: 640
    visible: true
    title: qsTr("The Smokehouse")

    //color: "black"

    header: Pane {
        padding: 10

        Label {
            text: qsTr("The Smokehouse Menu")
            font.pixelSize: 24
            font.bold: true
            anchors.centerIn: parent
        }
    }

    Pane {

        anchors.fill: parent
        padding: 10

        background: Rectangle {
            color: "gray"
        }

        Pane {
            id: column1
            anchors {
                top: parent.top
                left: parent.left
                right: parent.horizontalCenter
                bottom: parent.bottom
            }
            background: Rectangle {
                color: "green"
            }

            ColumnLayout {

                anchors.fill: parent

                MenuSection {
                    id: appetizersSection
                    sectionName: qsTr("Appetizers")
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                }

                MenuSection {
                    id: meatSection
                    sectionName: qsTr("Meats")
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                }
            } // ColumnLayout
        }

        Pane {

            anchors {
                top: parent.top
                left: parent.horizontalCenter
                right: parent.right
                bottom: parent.bottom
            }
            background: Rectangle {
                color: "blue"
            }

            ColumnLayout {
                anchors.fill: parent

                MenuSection {
                    id: sidesSection
                    sectionName: qsTr("Sides")
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }
            }
        }


    }

    footer: Pane {

        padding: 8

        RowLayout {
            spacing: 10
            anchors.fill: parent

            Pane {
                font.pixelSize: 14
                Layout.fillHeight: true
                Layout.fillWidth: true
                //Layout.alignment: Qt.LeftEdge | Qt.TopEdge
                Label {
                    id: totalLabel
                    text: "Total: "
                    anchors.left: parent.left
                }
                Label {
                    id: totalText
                    text: "$TODO"
                    anchors.right: parent.right
                }
            }

            Button {
                id: orderButton
                text: "Place Order"
                anchors.right: parent.right
            }
        }
    }

}
