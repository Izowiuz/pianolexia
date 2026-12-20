import QtQuick
import QtQuick.Controls

import Pianolexia

Window {
    width: 800
    height: 600
    visible: true
    title: "Pianolexia"

    ComboBox {
        model: Pianolexia.midi.inputs

        onCurrentTextChanged: {
            Pianolexia.midi.selectedInput = currentText
        }
    }
}
