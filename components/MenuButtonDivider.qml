import QtQuick 2.9

import "." as NinacatcoinComponents
import "effects/" as NinacatcoinEffects

Rectangle {
    color: NinacatcoinComponents.Style.appWindowBorderColor
    height: 1

    NinacatcoinEffects.ColorTransition {
        targetObj: parent
        blackColor: NinacatcoinComponents.Style._b_appWindowBorderColor
        whiteColor: NinacatcoinComponents.Style._w_appWindowBorderColor
    }
}
