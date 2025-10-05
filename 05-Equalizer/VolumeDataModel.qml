import QtQuick

ListModel {
    id: model

    required property int numBars

    Component.onCompleted: {
        console.log("Adding bars: ", model.count, " => ", numBars)
        while(model.count < numBars) {
            model.append({volume: 0});
        }
    }

    function updateData() {
        for(let index = 0; index < numBars; index++) {
            const volume = model.get(index)["volume"]
            // set max volume change to 0.1, but offset so it is normalized around zero
            const delta = (Math.random() - 0.5) * 0.5
            const clampedVolume = Math.min(1, Math.max(0, volume + delta))
            model.setProperty(index, "volume", clampedVolume)
            console.log(`Bar[${index}]: ${clampedVolume}`)
        }
    }

    property Timer timer: Timer {
        interval: 1000
        repeat: true
        running: model.count > 0

        onTriggered: {
            model.updateData()
        }
    }
}
