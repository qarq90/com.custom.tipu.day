import QtQuick 2.15
import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core 2.0 as PlasmaCore
import org.kde.plasma.components 3.0 as PlasmaComponents

PlasmoidItem {
    // Force full representation (no compact widget)
    preferredRepresentation: fullRepresentation
    
    // Completely remove all backgrounds
    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    
    // Hide any default widget handles/icons
    Plasmoid.configurationRequired: false
    
    Item {
        anchors.fill: parent
        
        Column {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 64
            width: parent.width
            spacing: 2
            
            // Day label (e.g., "WEDNESDAY")
            PlasmaComponents.Label {
                id: dayLabel
                width: parent.width
                text: Qt.formatDate(new Date(), "dddd").toUpperCase()
                color: "#201913"
                font.family: "Resident Evil 7"
                font.pointSize: 96
                font.letterSpacing: 24
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
    
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            var now = new Date()
            dayLabel.text = Qt.formatDate(now, "dddd").toUpperCase()
        }
    }
}