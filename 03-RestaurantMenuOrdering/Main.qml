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
    title: qsTr("The Smokehouse App")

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
        mid: "#C26847" // Brown sugar
        window: "#FFD699" // Sunset
        windowText: "#4c2719" // Caput mortum
    }

    background: Image {
        source: Qt.resolvedUrl("images/smoke.jpg")
        fillMode: Image.PreserveAspectCrop
        opacity: 0.25
    }

    font.family: robotoFont.font.family
    font.pixelSize: 14
    palette: westernPalette

    header: Pane {
        padding: 10

        Label {
            text: qsTr("The Smokehouse - Menu")
            font.family: ryeFont.font.family
            font.pixelSize: 24
            font.bold: true
            anchors.centerIn: parent
        }

        background: null
    }

    component MenuContentPane: Pane {

        background: Rectangle {
            color: palette.window
            opacity: 0.5
        }

    }

    Pane {
        id: menu

        readonly property real orderSubTotal: appetizersSection.subTotal + meatSection.subTotal + sidesSection.subTotal
        readonly property real tipAmount: orderSubTotal * (tipDial.value / 100)
        readonly property real orderTotal: orderSubTotal + tipAmount

        anchors.fill: parent
        padding: 10

        background: Rectangle {
            color: westernPalette.midlight
            opacity: 0.5
        }

        RowLayout {
            anchors.fill: parent
            spacing: 10

            MenuContentPane {
                id: column1
                implicitWidth: window / 2
                Layout.fillHeight: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 30

                    MenuSection {
                        id: appetizersSection
                        sectionName: qsTr("Appetizers")
                        Layout.fillWidth: true

                        lineItems: [
                            LineItem {
                                text: "Fried Okra"
                                price: 4.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Onion Rings"
                                price: 6.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "BBQ Wings"
                                price: 7.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Bugs On A Log Celery"
                                price: 7.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                isFiller: true
                                Layout.fillHeight: true
                            }
                        ]
                    }

                    MenuSection {
                        id: meatSection
                        sectionName: qsTr("Meats")
                        Layout.fillWidth: true

                        lineItems: [
                            LineItem {
                                text: "Beef Brisket"
                                price: 18.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Beef Ribs"
                                price: 16.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Pork Butt"
                                price: 17.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Pork Baby Back Ribs"
                                price: 16.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Pork Spare Ribs"
                                price: 15.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Sausage"
                                price: 12.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                isFiller: true
                                Layout.fillHeight: true
                            }
                        ]
                    }

                    // filler - this is kind of lame, but it's the easiest way unless the layout has an option to
                    // align things to the top?
                    Rectangle {
                        Layout.fillHeight: true
                    }
                }
            }

            MenuContentPane {
                Layout.fillHeight: true
                implicitWidth: window / 2

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 30

                    MenuSection {
                        id: sidesSection
                        sectionName: qsTr("Sides")
                        Layout.fillWidth: true

                        lineItems: [
                            LineItem {
                                text: "Baked Beans"
                                price: 6.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Potato Salad"
                                price: 6.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                text: "Collard Greens"
                                price: 5.00
                                Layout.fillWidth: true
                            },
                            LineItem {
                                isFiller: true
                                Layout.fillHeight: true
                            }

                        ]
                    }

                    MenuSection {
                        id: optionsSection
                        sectionName: qsTr("Options")
                        Layout.fillWidth: true

                        ColumnLayout {

                            Label {
                                text: qsTr("Select a tip amount")
                                topPadding: 20
                                Layout.fillWidth: true
                            }

                            Dial {
                                id: tipDial
                                from: 0
                                to: 30
                                Layout.alignment: Qt.AlignHCenter
                                enabled: menu.orderSubTotal > 0

                                ColumnLayout {
                                    anchors.centerIn: parent

                                    Label {
                                        text: "$ " + menu.tipAmount.toFixed(2)
                                        horizontalAlignment: Text.AlignHCenter
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        text: tipDial.value.toFixed(0) + "%"
                                        horizontalAlignment: Text.AlignHCenter
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                    }
                                }
                            }

                            Rectangle {
                                Layout.fillHeight: true
                            }
                        }

                    }

                    // filler
                    Rectangle {
                        Layout.fillHeight: true
                    }
                }
            }

        }
    }

    Pane {
        id: contentBlocker
        visible: false
        anchors.fill: parent

        background: Rectangle {
            opacity: 0.25
        }

        Image {
            anchors.fill: parent
            source: Qt.resolvedUrl("images/smoke.jpg")
            fillMode: Image.PreserveAspectCrop
            opacity: 0.25
        }
    }

    // This order processing was mostly copied from the solution

    Pane {
        id: orderProcessing

        visible: false
        anchors.centerIn: parent
        width: window.width / 2
        height: window.height / 3

        background: Rectangle {
            color: palette.window
            border.color: palette.windowText
        }

        ColumnLayout {
            anchors.centerIn: parent

            Label {
                id: orderStatus
                text: qsTr("Processing Your Order")
                Layout.alignment: Qt.AlignHCenter
            }

            Label {
                text: "$ " + menu.orderTotal.toFixed(2);
                Layout.alignment: Qt.AlignHCenter
            }

            BusyIndicator {
                running: visible
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

    Pane {
        id: orderProcessed

        visible: false
        anchors.centerIn: parent
        width: window.width / 2
        height: window.height / 3

        background: Rectangle {
            color: palette.window
            border.color: palette.windowText
        }

        Label {
            text: qsTr("All done!\nThank you for your order!")
            anchors.centerIn: parent
        }

        TapHandler {
            onTapped: {
                orderProcessed.visible = false;
                contentBlocker.visible = false;
            }
        }
    }

    Timer {
        id: orderProcessingTimer
        interval: 2000
        repeat: false
        onRunningChanged: if(running) {
                              contentBlocker.visible = true;
                              orderProcessing.visible = true
                          }

        onTriggered: {
            orderProcessing.visible = false
            orderProcessed.visible = true
        }
    }

    footer: Pane {

        padding: 8

        background: Rectangle {
            opacity: 0.5
        }

        RowLayout {
            spacing: 10
            anchors.fill: parent

            Page {
                font.pixelSize: 20
                Layout.fillHeight: true
                Layout.fillWidth: true
                background: null

                Label {
                    id: totalLabel
                    text: "Total: "
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    background: null
                }
                Label {
                    id: totalText
                    text: "$ " + menu.orderTotal.toFixed(2)
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    background: null
                }
            }

            Button {
                id: orderButton
                text: "Place Order"
                Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
                enabled: menu.orderTotal > 0 && !orderProcessingTimer.running && !contentBlocker.visible
                onClicked: orderProcessingTimer.restart()
            }
        }
    }

}
