import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 300
    height: 500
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

    component Friend: Label {
        id: friend
        required property string friendName

        Layout.alignment: Qt.AlignTop
        Layout.preferredWidth: parent.width
        Layout.preferredHeight: 40

        text: `${friendName}`
        padding: 10
        background: Rectangle { color: "lightgray" }
    }

    component ChatMessage: Label {
        id: chatMessage
        required property bool isMine;
        required property string message;

        Layout.fillWidth: true
        Layout.alignment: Qt.AlignTop | (isMine ? Qt.AlignRight : Qt.AlignLeft)
        //Layout.alignment: Qt.AlignTop | Qt.AlignLeft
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

            Friend { friendName: "Fred" }
            Friend { friendName: "Bob" }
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

                Label {
                    id: chatInfo
                    Layout.fillWidth: true
                    Layout.margins: 20
                    Layout.alignment: Qt.AlignTop | Qt.AlignVCenter

                    text: "Bob"
                    color: "gray"
                    font.bold: true
                    background: Rectangle { color: "black" }
                    topInset: -1 * Layout.margins
                    bottomInset: -1 * Layout.margins
                    leftInset: -1 * Layout.margins
                    rightInset: -1 * Layout.margins
                }

                // chat messages
                // Flickable {
                //     id: chatFrame

                    ColumnLayout {
                        Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                        //anchors.fill: parent
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        //spacing: 5
                        ChatMessage { isMine: false; message: "Hi Mike!" }
                        ChatMessage { isMine: true;  message: "hey Bob, how's it going? It's been a while!" }
                        ChatMessage { isMine: false; message: "Great, thanks! Want to go out for a steak?" }
                        ChatMessage { isMine: true;  message: "You don't have to ask me twice! What time and where?" }
                        ChatMessage { isMine: false; message: "The Red Meat Shack at 7pm?" }
                        ChatMessage { isMine: true;  message: "Done! Medium well :)" }
                    }
                //}

                // Send message area
                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignBottom

                    TextArea {
                        Layout.fillWidth: true
                        text: "Enter message"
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
