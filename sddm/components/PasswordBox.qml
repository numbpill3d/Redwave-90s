import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.2

TextField {
    id: passwordBox
    property color textColor: "white"
    property color borderColor: "white"

    color: textColor
    font.pixelSize: 14
    background: Rectangle {
        color: "transparent"
        border.color: borderColor
        border.width: 1
    }
    placeholderText: "Password..."
    echoMode: TextInput.Password
    horizontalAlignment: TextInput.AlignHCenter
}
