import QtQuick
import "Format.js" as Format

// A font sample sheet: the face at several sizes, a pangram, digits and
// punctuation, so a preview of a font file shows what it looks like.
Item {
    id: sheet

    // The family name Folio resolved for the file, falling back to its stem.
    property string family: previewer.item.extension || ""
    property string sample: {
        translator.language
        return qsTr("The quick brown fox jumps over the lazy dog")
    }
    property string digits: qsTr("0123456789")
    property string punctuation: qsTr("!@#$%^&*()_+-=[]{}|;:,.<>?/~`")

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 28
        spacing: 20
        Item { Layout.fillHeight: true }

        // The face's own name, set in it.
        FolioText {
            Layout.alignment: Qt.AlignHCenter
            text: sample
            color: theme.brightForeground
            size: 30
            font.family: family
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
        }

        // Sizes, each set in the face, smallest to largest.
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 14
            Repeater {
                model: [8, 10, 12, 14, 16, 20, 24, 28, 32, 40]
                FolioText {
                    text: sample
                    size: modelData
                    font.family: family
                    color: theme.foreground
                    wrapMode: Text.NoWrap
                }
            }
        }

        FolioText {
            Layout.alignment: Qt.AlignHCenter
            text: digits
            size: 16
            font.family: family
            color: theme.secondaryForeground
        }
        FolioText {
            Layout.alignment: Qt.AlignHCenter
            text: punctuation
            size: 14
            font.family: family
            color: theme.secondaryForeground
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
        }

        Item { Layout.fillHeight: true }
    }
}
