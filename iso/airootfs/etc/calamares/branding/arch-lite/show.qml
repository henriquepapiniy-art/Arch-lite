import QtQuick 2.15
import calamares.slideshow 1.0

Presentation {
    Slide {
        anchors.fill: parent
        Rectangle { anchors.fill: parent; color: "#14212b" }
        Column {
            anchors.centerIn: parent
            spacing: 24
            Image { source: "logo.svg"; anchors.horizontalCenter: parent.horizontalCenter }
            Text { text: "Arch-lite"; color: "#e8eef2"; font.pixelSize: 32 }
        }
    }
}
