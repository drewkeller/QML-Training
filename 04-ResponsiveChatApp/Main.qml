import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 400
    height: 400
    visible: true
    title: qsTr("Chat App")

    /* Requirements:

    Design and build the basic elements of a chat
    application - focusing on the task of making the design
    responsive rather than making it actually functional.

    Use QUTE Quick Layouts to design a suitable Desktop Layout for your application.
    Using the Layout attached properties such as
    Layout.fillWidth/fillHeight, Layout.alignment,
    Layout.preferredWidth/preferredHeight,
    and Layout.margins to customise the Layouts.

    There should be sections in your application showing
    - the name of the person who you are chatting with
    - a two-way conversation using static “chat bubbles”
    - a text input for writing a potential reply
    - and a send button

    The chat bubble should contain some text, and be
    positioned on the left or right depending on whose chat
    bubble it is, much like popular messaging apps.
    You should consider how to add an alternating color
    for the chat bubbles.

    */

    component Friend: Rectangle {
        id: friend
        required property string friendName
        property bool isSelected;

        Layout.alignment: Qt.AlignTop
        Layout.preferredWidth: parent.width
        Layout.preferredHeight: 40

        border.color: isSelected ? "black" : "white"
        border.width: 2

        Label {
            anchors.centerIn: parent
            width: parent.width - 4
            height: parent.height - 4
            padding: 10
            text: `${friendName}`
            font.bold: isSelected
            background: Rectangle { color: "lightgray" }
        }
    }

    component ChatMessage: Label {
        id: chatMessage
        required property bool isMine;
        required property string message;

        Layout.fillWidth: true
        Layout.alignment: Qt.AlignTop | (isMine ? Qt.AlignRight : Qt.AlignLeft)
        Layout.preferredWidth: parent.width * 0.85
        //Layout.preferredHeight: messageText.implicitHeight

        background: Rectangle { color: isMine ? "coral" : "lightblue" }
        text: `${message}`
        padding: 5
        wrapMode: Text.WordWrap
    }

    RowLayout {
        anchors {
            fill: parent
            margins: 10
        }

        spacing: 10

        // friend list
        ColumnLayout {
            Layout.alignment: Qt.AlignTop | Qt.AlignLeft
            spacing: 10
            Layout.preferredWidth: parent.width * 0.25;
            Layout.minimumWidth: 25
            Layout.maximumWidth: 100

            Label {
                id: friendsTitleLabel

                Layout.alignment: Qt.AlignTop
                Layout.preferredWidth: parent.width
                Layout.preferredHeight: 40
                padding: 10

                text: "Friends"
                font.bold: true
                color: "gray"
                background: Rectangle { color: "black" }
            }

            Friend { friendName: "Bob"; isSelected: true }
            Friend { friendName: "Alice" }
            Friend { friendName: "John" }
        }

        // chat area
        Rectangle {
            color: "lightgray"
            Layout.alignment: Qt.AlignTop | Qt.AlignLeft
            Layout.fillWidth: true
            Layout.fillHeight: true

            ColumnLayout {
                // Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                // Layout.fillWidth: true
                // Layout.fillHeight: true
                anchors.fill: parent
                anchors.margins: 10

                // chat messages
                Flickable {
                    id: chatFrame
                    Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    flickableDirection: Flickable.VerticalFlick
                    clip: true

                    ColumnLayout {
                        width: parent.width
                        spacing: 5
                        Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                        ChatMessage { isMine: false; message: "Hi Mike!" }
                        ChatMessage { isMine: true;  message: "hey Bob, how's it going? It's been a while!" }
                        ChatMessage { isMine: false; message: "Great, thanks! Want to go out for a steak?" }
                        ChatMessage { isMine: true;  message: "You don't have to ask me twice! What time and where?" }
                        ChatMessage { isMine: false; message: "The Red Meat Shack at 7pm?" }
                        ChatMessage { isMine: true;  message: "Done! Medium well :)" }
                    }
                }

                // "Send message" area
                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignBottom

                    TextArea {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        Layout.minimumHeight: 20
                        Layout.maximumHeight: 100
                        text: "Enter message"
                        wrapMode: Text.WordWrap
                        background: Rectangle { color: "white" }
                    }

                    Button {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        text: "Send"
                    }
                }
            }
        }

    }
}
