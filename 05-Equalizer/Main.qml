import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

Window {
    id: app

    width: 640
    height: 210
    visible: true
    title: qsTr("ModelViewDelegate")
    color: "black"

    property int numBars: 30
    property int barHeight: 25;

    /*

    The requirements for this challenge can be broken down into
    three steps:

    1) First make a suitable LED-style element, quite small,
    that needs to be the individual visual unit in the LED bar.
    Each LED should define its own level threshold above which
    it turns on and below which it turns off.

    2) Next, make the LED bar. Decide the bar's orientation and
    how many LEDs you want in your bar. Arrange the LEDs to fill
    the bar. The LED bar should define the level for the whole
    bar, so that each of the LEDs in the bar can decide if that
    level passes their individual thresholds or not.
    You should consider this the first time you need a model,
    a delegate and a View or a Repeater with a Layout.

    3) Finally, complete the graphic equaliser display that shows
    multiple bars, each with their own level. Define a model that
    contains level data at each index which should generate some
    random level data at a given interval. Choose a suitable View
    to create LED Bar delegates and ensure that each delegate
    reads its respective frequency level out of the model.

    */

    component LedElement : Rectangle {
        id: element
        implicitWidth: 10;
        implicitHeight: 3

        color: idleColor

        required property int index
        required property double threshold
        property double volume
        required property string idleColor
        required property string activeColor

        onVolumeChanged: {
            color = activeColor
        }

        // transition added from example code, with slow easing to view the effect
        opacity: volume > threshold ? 1 : 0
        Behavior on opacity {
            OpacityAnimator {
                from: 1
                to: 0
                duration: 500
                easing.type: Easing.InOutSine
            }
        }
    }

    component LedBar : ColumnLayout {
        id: bar

        spacing: 2

        required property double volume

        Repeater {
            id: repeater
            model: app.barHeight
            LedElement {
                Layout.fillWidth: true
                Layout.fillHeight: true

                threshold: (app.barHeight - index) / app.barHeight
                idleColor: "#333333"
                activeColor: threshold <= 0.7 ? "green" : threshold < 0.9 ? "yellow" : "red"
                volume: { bar.volume }
            }
        }
    }

    component Equalizer : ListView {
        id: bars

        orientation: ListView.Horizontal
        spacing: 3

        delegate: LedBar {
            width: (ListView.view.width - (bars.spacing * (bars.count - 1))) / bars.count
            height: ListView.view.height
        }
    }

    VolumeDataModel {
        id: volumeDataModel
        numBars: app.numBars
    }

    Equalizer {
        id: equalizer
        anchors { fill: parent; margins: 10 }
        model: volumeDataModel
    }
}
