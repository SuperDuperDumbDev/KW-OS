import QtQuick
import QtQuick.Controls as Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCMUtils

KCMUtils.ScrollViewKCM {
    id: root

    property string searchText: ""
    property var shortcuts: [
        { key: "Super + Enter", action: "Open Foot terminal", group: "Hipster · Apps" },
        { key: "Super + D", action: "Open Wofi app launcher", group: "Hipster · Apps" },
        { key: "Super + E", action: "Open Dolphin file manager", group: "Hipster · Apps" },
        { key: "Super + Q", action: "Close active window", group: "Hipster · Windows" },
        { key: "Super + M", action: "Exit the Hyprland session", group: "Hipster · Session" },
        { key: "Super + V", action: "Toggle floating window", group: "Hipster · Windows" },
        { key: "Super + P", action: "Toggle pseudotile", group: "Hipster · Windows" },
        { key: "Super + J", action: "Toggle split layout", group: "Hipster · Windows" },
        { key: "Super + Arrow keys", action: "Move focus between windows", group: "Hipster · Windows" },
        { key: "Super + 1–9, 0", action: "Switch to workspaces 1–10", group: "Hipster · Workspaces" },
        { key: "Super + Shift + 1–9, 0", action: "Move active window to workspaces 1–10", group: "Hipster · Workspaces" },
        { key: "Print", action: "Capture full screen to clipboard", group: "Hipster · Screenshots" },
        { key: "Super + Print", action: "Select a region and copy it", group: "Hipster · Screenshots" },
        { key: "Volume keys", action: "Raise, lower, or mute audio", group: "Hipster · Hardware" },
        { key: "Brightness keys", action: "Adjust screen brightness", group: "Hipster · Hardware" },
        { key: "Media keys", action: "Play/pause and skip tracks", group: "Hipster · Media" }
    ]

    ColumnLayout {
        spacing: Kirigami.Units.largeSpacing
        width: parent.width

        Kirigami.Heading {
            level: 1
            text: "Welcome to KW OS"
        }
        Controls.Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "Power without clutter. This guide explains the desktop, shortcuts, and how to move between the available experiences."
        }

        Kirigami.InlineMessage {
            Layout.fillWidth: true
            type: Kirigami.MessageType.Information
            text: "Some modes are still being developed. Availability is shown below so you know what works in this preview."
            visible: true
        }

        Kirigami.Heading { level: 2; text: "Your modes" }
        Repeater {
            model: [
                { name: "Normal", state: "Available · Default", detail: "KDE Plasma for browsing, work, media, and everyday use. Choose Plasma at the login screen." },
                { name: "Lite", state: "Coming soon", detail: "A reversible low-resource KDE profile. It is not available in this preview yet." },
                { name: "Gaming", state: "Launcher available", detail: "Open KW OS Gaming Mode from the application launcher to start Steam Big Picture. Exit Big Picture to return to KDE." },
                { name: "Hipster", state: "Starter session included", detail: "Log out, choose Hyprland in the login-screen session menu, and sign in. To return, log out and choose Plasma." }
            ]
            delegate: Controls.Frame {
                Layout.fillWidth: true
                ColumnLayout {
                    anchors.fill: parent
                    Controls.Label { text: modelData.name; font.bold: true; font.pointSize: Kirigami.Theme.defaultFont.pointSize * 1.15 }
                    Controls.Label { text: modelData.state; color: Kirigami.Theme.disabledTextColor }
                    Controls.Label { Layout.fillWidth: true; wrapMode: Text.WordWrap; text: modelData.detail }
                }
            }
        }

        Kirigami.Heading { level: 2; text: "Keyboard shortcuts" }
        Controls.Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "These are the default Hipster / Hyprland bindings. Super is the Windows- or Command-style modifier key on most keyboards. KDE shortcuts can be viewed and customized in System Settings → Keyboard → Shortcuts."
        }
        Controls.TextField {
            Layout.fillWidth: true
            placeholderText: "Search shortcuts or actions…"
            onTextChanged: root.searchText = text.toLowerCase()
        }
        Repeater {
            model: root.shortcuts.filter(function(item) {
                return root.searchText.length === 0
                    || item.key.toLowerCase().indexOf(root.searchText) >= 0
                    || item.action.toLowerCase().indexOf(root.searchText) >= 0
                    || item.group.toLowerCase().indexOf(root.searchText) >= 0
            })
            delegate: Controls.Frame {
                Layout.fillWidth: true
                RowLayout {
                    anchors.fill: parent
                    Controls.Label {
                        Layout.preferredWidth: 190
                        text: modelData.key
                        font.bold: true
                        wrapMode: Text.WordWrap
                    }
                    Controls.Label {
                        Layout.fillWidth: true
                        text: modelData.action
                        wrapMode: Text.WordWrap
                    }
                }
            }
        }

        Kirigami.Heading { level: 2; text: "Gaming basics" }
        Controls.Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "Steam Big Picture is the controller-friendly interface. Steam manages Proton downloads for supported games. Wine can run some Windows applications, but compatibility varies; anti-cheat and individual games may not work."
        }

        Kirigami.Heading { level: 2; text: "If something goes wrong" }
        Controls.Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "If Hipster does not start, log out and choose Plasma. Keep backups before partitioning or resizing disks. The preview installer and dual-boot behavior are not yet validated. Avoid running commands from the internet unless you understand what they do."
        }
        Controls.Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            color: Kirigami.Theme.disabledTextColor
            text: "KW OS Learning Center · Power without clutter."
        }
    }
}
