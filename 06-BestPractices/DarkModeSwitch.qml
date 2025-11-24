import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

RowLayout {
    spacing: 0

    Image {
        // use resolvedUrl
        source: Theme.darkMode ? Qt.resolvedUrl("images/lightModeWhite") :
                                 Qt.resolvedUrl("images/lightModeBlack")

        Layout.alignment: Qt.AlignLeft

        TapHandler {
            onTapped: Theme.darkMode = false
        }
    }

    Switch {
        checked: Theme.darkMode

        Layout.fillWidth: true

        // use signal that requires user interaction, not programmatic
        onClicked: Theme.darkMode = checked
    }

    Image {
        // use resolvedUrl
        source: Theme.darkMode ? Qt.resolvedUrl("images/darkModeWhite") :
                                 Qt.resolvedUrl("images/darkModeBlack")

        Layout.alignment: Qt.AlignRight

        TapHandler {
            onTapped: Theme.darkMode = true
        }
    }
}
