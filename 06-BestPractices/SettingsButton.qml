import QtQuick

Image {
    id: root

    // Add a signal that can be used outside of this component
    signal clicked

    // use resolved URLs
    source: Theme.darkMode ? Qt.resolvedUrl("images/settingsWhite") :
                             Qt.resolvedUrl("images/settingsBlack")

    TapHandler {
        // emit the clicked signal
        onTapped: root.clicked()
    }
}
