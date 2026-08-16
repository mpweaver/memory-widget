import QtQuick
import Quickshell
import Quickshell.Io

Item {
    id: root

    property var bar
    property string moduleName
    property var settings

    implicitWidth: bar && bar.vertical ? bar.barSize : rowLayout.implicitWidth + 10
    implicitHeight: bar ? bar.barSize : 26

    property string memoryUsage: "-- GiB"
    property string tooltipText: "Physical memory usage is loading"
    readonly property bool tooltipHovered: visible && opacity > 0 && hoverArea.containsMouse

    Process {
        id: memProcess
        // MemAvailable includes memory Linux can reclaim without swapping.
        command: ["awk", "/^MemTotal:/ { total=$2 } /^MemAvailable:/ { available=$2 } END { used=total-available; printf \"%.1f|%.1f\\n\", used/1048576, total/1048576 }", "/proc/meminfo"]
        running: false

        stdout: SplitParser {
            onRead: data => {
                const values = data.trim().split("|");
                if (values.length === 2) {
                    root.memoryUsage = values[0] + " GiB";
                    root.tooltipText = values[0] + " GiB used of " + values[1] + " GiB";
                }
            }
        }
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!memProcess.running) memProcess.running = true
        }
    }

    Row {
        id: rowLayout
        anchors.centerIn: parent
        spacing: 4

        Text {
            text: "󰍛"
            font.family: bar ? bar.fontFamily : "monospace"
            font.pixelSize: 13
            color: bar ? bar.foreground : "#ffffff"
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: bar && bar.vertical ? "" : root.memoryUsage
            font.family: bar ? bar.fontFamily : "monospace"
            font.pixelSize: 11
            color: bar ? bar.foreground : "#ffffff"
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        hoverEnabled: true
        onEntered: if (root.bar) root.bar.showTooltip(root, root.tooltipText)
        onExited: if (root.bar) root.bar.hideTooltip(root)
    }
}
