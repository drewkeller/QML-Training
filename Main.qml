import QtQuick

Window {
    id: root

    // TODO: change the size to ensure it forms the standard business card ratio of approx 1:1.586
    // HINT: you may wish to use a binding

    // does not work well with resizing!
    width: 640
    height: width / 1.586

    visible: true
    title: qsTr("Business Card")

    signal infoChanged(msg: string)

    onInfoChanged: (msg) => {
        console.log("Showing", msg);
    }

    component ContactInfo: QtObject {

        // This is a ContactInfo object which provides the properties to fill in.
        // You can create as many instances of this as you like with different property values.

        // show these properties all the time:
        property string name
        property url photo

        // Basic Info properties:
        property string occupation
        property string company

        // Detailed Info properties:
        property string address
        property string country
        property string phone
        property string email
        property url webSite
    }

    ContactInfo {
        id: myContactInfo

        // this is one example instance of a ContactInfo inline Component
        // showing how the properties are populated.

        name: "Your Name"
        photo: Qt.resolvedUrl("IDPhoto.png")
        occupation: "QML Enthusiast"
        company: "Indie Soft"
        address: "Candy Cane Lane"
        country: "North Pole"
        phone: "+01 2345 567 890"
        email: "email@server.com"
        webSite: Qt.url("https://www.qt.io")
    }

    /* Your solution should contain these key features:

        - A Text element for each of the ContactInfo properties.
        - The name and photo image should be shown all the time.
        - These should be grouped into two categories "Basic Info" and "Details".
        - Create a button using a MouseArea or TapHandler that can be used to
          toggle between showing the two categories of information.
        - Use a larger font size for the name
    */

    Rectangle {
        id: content
        anchors.fill: parent
        anchors.margins: 30

        Rectangle {
            id: toggleInfoButton

            property bool showingDetails: false

            signal clicked

            width: 120
            height: 40
            anchors { bottom: basicInfo.bottom }
            border { color: tapHandler.pressed ? "red" : "black" }
            radius: height / 2

            Text {
                id: toggleInfoButtonText
                text: toggleInfoButton.showingDetails ? "Basic Info" : "Details"
                anchors.centerIn: parent
                font { pointSize: 10 }
            }

            TapHandler {
                id: tapHandler
                onTapped: {
                    toggleInfoButton.showingDetails = !toggleInfoButton.showingDetails
                    toggleInfoButton.clicked()
                    infoChanged(toggleInfoButtonText.text)
                }
            }
        }

        Image {
            id: image
            source: myContactInfo.photo
            height: content.height * .75
            fillMode: Image.PreserveAspectFit
            anchors {
                top: content.top
                right: content.right
                margins: 10
            }
        }

        Text {
            id: name
            text: myContactInfo.name
            font { pointSize: 32; bold: true }
        }

        Rectangle {
            id: basicInfo
            visible: !toggleInfoButton.showingDetails

            anchors {
                top: name.bottom
                right: content.left
                bottom: parent.bottom
            }

            Text {
                id: occupation
                text: myContactInfo.occupation
                font { pointSize: 20 }
                anchors { top: parent.top }
            }
            Text {
                text: myContactInfo.company
                font { pointSize: 20 }
                anchors { top: occupation.bottom; topMargin: 5 }
            }
        }

        Rectangle {
            id: details
            anchors { top: name.bottom; right: content.left; bottom: parent.bottom }
            visible: toggleInfoButton.showingDetails

            Text {
                id: address
                text: myContactInfo.address
                font { pointSize: 20 }
            }
            Text {
                id: country
                text: myContactInfo.country
                font { pointSize: 20 }
                anchors { top: address.bottom; topMargin: 5 }
            }
            Text {
                id: phone
                text: myContactInfo.phone
                font { pointSize: 16 }
                anchors { top: country.bottom; topMargin: 5 }
            }
            Text {
                id: email
                text: myContactInfo.email
                font { pointSize: 16 }
                anchors { top: phone.bottom; topMargin: 5 }
            }
            Text {
                id: website
                text: myContactInfo.webSite
                font { pointSize: 16 }
                anchors { top: email.bottom; topMargin: 5 }
            }
        }
    }
}
