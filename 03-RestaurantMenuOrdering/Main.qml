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

    width: 640
    height: 800
    visible: true
    title: qsTr("The Smokehouse")

    FontLoader {
        id: ryeFont
        source: Qt.resolvedUrl("fonts/Rye/Rye-Regular.ttf")
    }

    FontLoader {
        id: robotoFont
        source: Qt.resolvedUrl("fonts/RobotoSlab/RobotoSlab-Regular.ttf")
    }

    Palette {
        id: westernPalette
        // color names from https://coolors.co/f5f1b8-3e4224-ffbe5c-4c2719
        dark: "#4C2719"  // Caput mortum
        accent: "#3E4224" // Drab dark brown
        midlight: "#FFBE5C" // Hunyadi yellow
        mid: "#663C00" // Sepia
        window: "#FFD699" // Sunset
        windowText: "#4c2719" // Caput mortum
    }

    font.family: robotoFont.font.family
    font.pixelSize: 14
    palette: westernPalette

    header: Pane {
        padding: 10

        Label {
            text: qsTr("The Smokehouse Menu")
            font.family: ryeFont.font.family
            font.pixelSize: 24
            font.bold: true
            anchors.centerIn: parent
        }
    }

    Pane {
        id: menuPane

        anchors.fill: parent
        padding: 10

        background: Rectangle {
            color: westernPalette.midlight
        }

        RowLayout {
            anchors.fill: parent
            spacing: 10

            Pane {
                id: column1
                implicitWidth: window / 2
                Layout.fillHeight: true
                //Layout.alignment: Qt.AlignTop | Qt.AlignHCenter

                ColumnLayout {
                    anchors.fill: parent

                    MenuSection {
                        id: appetizersSection
                        sectionName: qsTr("Appetizers")
                        Layout.fillHeight: true
                    }

                    MenuSection {
                        id: meatSection
                        sectionName: qsTr("Meats")
                        Layout.fillHeight: true
                    }
                }
            }

            Pane {
                Layout.fillHeight: true
                implicitWidth: window / 2

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 10

                    MenuSection {
                        id: sidesSection
                        sectionName: qsTr("Sides")
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        lineItems: [
                            LineItem {
                                text: "Potato Salad"
                                price: 5.00
                                background: Rectangle {
                                    color: "green"
                                }
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                            }
                        ]
                        // LineItem {
                        //     text: "Potato Salad"
                        //     price: 5.00
                        //     Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                        //     Layout.fillWidth: true
                        //     Layout.fillHeight: true
                        // }
                    }

                    MenuSection {
                        id: optionsSection
                        sectionName: qsTr("Options")
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                    }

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
                font.pixelSize: 20
                Layout.fillHeight: true
                Layout.fillWidth: true

                Label {
                    id: totalLabel
                    text: "Total: "
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                }
                Label {
                    id: totalText
                    text: "$TODO"
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Button {
                id: orderButton
                text: "Place Order"
                Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
            }
        }
    }

}
