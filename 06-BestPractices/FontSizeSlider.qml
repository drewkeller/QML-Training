import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

RowLayout {
    id: root

    spacing: 0

    property string sampleLetter: "A"

    Label {
        font.pixelSize: bodyFontSlider.from
        // use qualified access
        text: root.sampleLetter
    }

    Slider {
        id: bodyFontSlider

        from: 16
        stepSize: 1
        to: 32
        value: Theme.body.pixelSize

        Layout.fillWidth: true

        Connections {
            target: bodyFontSlider

            // use function instead of signal handler
            // The use of signal handlers seems to be normal in other places, but deprecated
            // in Connections. See https://doc.qt.io/qt-6/qml-qtqml-connections.html
            function onValueChanged() {
                Theme.updateBodyPixelSize(bodyFontSlider.value)
            }
        }
    }

    Label {
        font.pixelSize: bodyFontSlider.to
        // use qualified access
        text: root.sampleLetter
    }
}
