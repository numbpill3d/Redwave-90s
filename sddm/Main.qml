import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "components"

Rectangle {
    id: container
    width: 640
    height: 480
    color: "#000000"

    // Background Scanlines
    ShaderEffect {
        anchors.fill: parent
        property real time: 0
        NumberAnimation on time { from: 0; to: 100; duration: 10000; loops: Animation.Infinite }
        fragmentShader: "
            uniform lowp float qt_Opacity;
            uniform highp float time;
            varying highp vec2 qt_TexCoord0;
            void main() {
                lowp vec4 color = vec4(0.0, 0.0, 0.0, 1.0);
                if (mod(gl_FragCoord.y, 4.0) < 2.0) {
                    color = vec4(0.1, 0.0, 0.0, 1.0); // Dark red scanlines
                }
                gl_FragColor = color * qt_Opacity;
            }
        "
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 20

        Text {
            text: "SYSTEM ACCESS REQUIRED"
            color: "#FF0000"
            font.pixelSize: 24
            font.family: "Monospace"
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
            
            // Glitch effect
            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { to: 0.8; duration: 50 }
                NumberAnimation { to: 1.0; duration: 50 }
                PauseAnimation { duration: 2000 }
                NumberAnimation { to: 0.5; duration: 50 }
                NumberAnimation { to: 1.0; duration: 50 }
                PauseAnimation { duration: 5000 }
            }
        }

        PasswordBox {
            id: password
            Layout.preferredWidth: 300
            Layout.preferredHeight: 40
            textColor: "#FF0000"
            borderColor: "#FF0000"
            focus: true
            onAccepted: sddm.login(user.name, password.text, session.index)
            
            background: Rectangle {
                color: "black"
                border.color: "#FF0000"
                border.width: 2
            }
        }
        
        Text {
            text: sddm.lastUser || "USER: UNKNOWN"
            color: "#AA0000"
            font.pixelSize: 14
            font.family: "Monospace"
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
