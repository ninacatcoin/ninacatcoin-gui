import QtQuick 2.9

import "../components" as NinacatcoinComponents

TextEdit {
    color: NinacatcoinComponents.Style.defaultFontColor
    font.family: NinacatcoinComponents.Style.fontRegular.name
    selectionColor: NinacatcoinComponents.Style.textSelectionColor
    wrapMode: Text.Wrap
    readOnly: true
    selectByMouse: true
    // Workaround for https://bugreports.qt.io/browse/QTBUG-50587
    onFocusChanged: {
        if(focus === false)
            deselect()
    }
}
