import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "colors.js" as C

Rectangle {
    id: root

    readonly property string fontFamily: (typeof config !== "undefined" && config.Font) ? config.Font : "Hack Nerd Font"
    readonly property string backgroundFile: (typeof config !== "undefined" && config.Background) ? config.Background : "background.png"
    readonly property bool twelveHour: !(typeof config !== "undefined" && config.HourFormat === "24")

    readonly property real s: height / 1080

    property var users: []
    property int selectedUser: 0
    property int failedAttempts: 0
    property bool failed: false
    property bool busy: false
    property bool showPassword: false

    property point pointerPos: Qt.point(-100, -100)
    property bool pointerVisible: false

    width: Screen.width > 0 ? Screen.width : 1920
    height: Screen.height > 0 ? Screen.height : 1080
    color: C.bg_dark
    focus: true

    NumberAnimation on opacity {
        from: 0
        to: 1
        duration: 600
        easing.type: Easing.OutCubic
    }

    function triggerLogin() {
        if (busy || !users || users.length === 0 || passwordField.text.length === 0)
            return
        var user = users[selectedUser]
        if (!user)
            return
        busy = true
        sddm.login(user.name, passwordField.text, sessionBox.currentIndex)
    }

    function selectUser(i) {
        if (i === selectedUser)
            return
        selectedUser = i
        failed = false
        failedAttempts = 0
        passwordField.text = ""
        passwordField.forceActiveFocus()
    }

    function loginFailed() {
        busy = false
        failed = true
        failedAttempts += 1
        passwordField.selectAll()
        passwordField.forceActiveFocus()
        shake.restart()
    }

    function focusPassword() {
        if (sessionBox.popup.visible)
            sessionBox.popup.close()
        passwordField.forceActiveFocus()
    }

    Component.onCompleted: {
        selectedUser = userModel.lastIndex >= 0 ? userModel.lastIndex : 0
        passwordField.forceActiveFocus()
    }

    Connections {
        target: sddm
        function onLoginFailed() { root.loginFailed() }
        function onLoginSucceeded() { root.busy = false }
    }

    Repeater {
        model: userModel
        Item {
            visible: false
            Component.onCompleted: {
                var list = root.users.slice()
                list[index] = { name: model.name, realName: model.realName || model.name }
                root.users = list
            }
        }
    }

 
    Timer {
        interval: 250
        running: true
        repeat: false
        onTriggered: if (!sessionBox.popup.visible) passwordField.forceActiveFocus()
    }

    Connections {
        target: root.Window.window
        function onActiveChanged() {
            if (root.Window.window.active && !sessionBox.popup.visible)
                passwordField.forceActiveFocus()
        }
    }

    Image {
        anchors.fill: parent
        source: Qt.resolvedUrl(root.backgroundFile)
        fillMode: Image.PreserveAspectCrop
        asynchronous: false
        cache: true
        smooth: true
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.BlankCursor
        onClicked: root.focusPassword()
    }

    Column {
        id: clockBlock
        anchors.horizontalCenter: parent.horizontalCenter
        y: root.height * 0.195
        spacing: 0

        property var now: new Date()

        function two(n) { return n < 10 ? "0" + n : "" + n }

        function timeText() {
            var h = now.getHours()
            var suffix = h >= 12 ? "PM" : "AM"
            var h12 = h % 12
            if (h12 === 0) h12 = 12
            return root.twelveHour
                ? two(h12) + ":" + two(now.getMinutes()) + " " + suffix
                : two(h) + ":" + two(now.getMinutes())
        }

        function dateText() {
            var days = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
            var months = ["January", "February", "March", "April", "May", "June",
                          "July", "August", "September", "October", "November", "December"]
            return days[now.getDay()] + ", " + months[now.getMonth()] + " " + now.getDate()
        }

        Text {
            id: timeLabel
            anchors.horizontalCenter: parent.horizontalCenter
            text: clockBlock.timeText()
            color: C.fg
            font.family: root.fontFamily
            font.pixelSize: 132 * root.s
            font.bold: true
        }

        Text {
            id: dateLabel
            anchors.horizontalCenter: parent.horizontalCenter
            text: clockBlock.dateText()
            color: C.fg_muted
            font.family: root.fontFamily
            font.pixelSize: 25 * root.s
            font.letterSpacing: 0.6 * root.s
        }
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: clockBlock.now = new Date()
    }

    Column {
        id: form
        readonly property real fieldWidth: 420 * root.s

        anchors.horizontalCenter: parent.horizontalCenter
        y: root.height * 0.465
        width: fieldWidth
        spacing: 0

        Item {
            width: parent.width
            height: 44 * root.s

            Row {
                anchors.centerIn: parent
                spacing: 10 * root.s

                Repeater {
                    model: root.users
                    delegate: Rectangle {
                        id: userChip
                        readonly property bool selected: index === root.selectedUser

                        width: chipRow.implicitWidth + 32 * root.s
                        height: 40 * root.s
                        radius: height / 2
                        color: selected ? C.alpha(C.bg_highlight, 0.94) : C.alpha(C.surface, 0.66)
                        scale: chipMouse.containsMouse ? 1.03 : 1.0

                        Behavior on color { ColorAnimation { duration: 140 } }
                        Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutQuad } }

                        Row {
                            id: chipRow
                            anchors.centerIn: parent
                            spacing: 8 * root.s

                            Text {
                                text: "\uf007"
                                color: userChip.selected ? C.blue : C.fg_muted
                                font.family: root.fontFamily
                                font.pixelSize: 14 * root.s
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            Text {
                                text: modelData.realName && modelData.realName.length > 0 ? modelData.realName : modelData.name
                                color: userChip.selected ? C.fg : C.fg_muted
                                font.family: root.fontFamily
                                font.pixelSize: 14.5 * root.s
                                font.bold: userChip.selected
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        MouseArea {
                            id: chipMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.BlankCursor
                            onClicked: root.selectUser(index)
                        }
                    }
                }
            }
        }

        Item { width: 1; height: 14 * root.s }

        Item {
            width: parent.width
            height: 60 * root.s

            Rectangle {
                anchors.fill: parent
                anchors.margins: -4 * root.s
                radius: width / 2
                color: "transparent"
                border.width: 1.5
                border.color: root.failed
                    ? C.alpha(C.red, 0.30)
                    : passwordField.activeFocus ? C.alpha(C.blue, 0.26) : "transparent"
                Behavior on border.color { ColorAnimation { duration: 160 } }
            }

            Rectangle {
                id: fieldBg
                anchors.fill: parent
                radius: height / 2
                color: C.alpha(C.bg_alt, 0.90)
                border.width: 2
                border.color: root.failed
                    ? C.red
                    : passwordField.activeFocus ? C.blue : C.alpha(C.fg, 0.16)

                Behavior on border.color { ColorAnimation { duration: 160 } }
                Behavior on color { ColorAnimation { duration: 160 } }

                transform: Translate { id: shakeTranslate }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 22 * root.s
                    anchors.verticalCenter: parent.verticalCenter
                    text: "\uf023"
                    color: passwordField.activeFocus ? C.alpha(C.blue, 0.9) : C.fg_muted
                    font.family: root.fontFamily
                    font.pixelSize: 16 * root.s
                    Behavior on color { ColorAnimation { duration: 160 } }
                }

                TextField {
                    id: passwordField
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width
                    topPadding: 10 * root.s
                    bottomPadding: 10 * root.s
                    leftPadding: 52 * root.s
                    rightPadding: 52 * root.s
                    horizontalAlignment: TextInput.AlignHCenter

                    font.family: root.fontFamily
                    font.pixelSize: 18.5 * root.s
                    font.letterSpacing: (text.length > 0 && !root.showPassword) ? 5 * root.s : 0
                    color: C.fg
                    selectionColor: C.alpha(C.blue, 0.40)
                    selectedTextColor: C.fg

                    placeholderText: "Password"
                    placeholderTextColor: C.alpha(C.fg_muted, 0.85)

                    echoMode: root.showPassword ? TextInput.Normal : TextInput.Password
                    passwordCharacter: "●"
                    passwordMaskDelay: 0
                    selectByMouse: true
                    focus: true

                    background: Item {}
                    HoverHandler { cursorShape: Qt.BlankCursor }

                    onAccepted: root.triggerLogin()
                    onTextEdited: root.failed = false

                    Keys.onEscapePressed: {
                        text = ""
                        root.failed = false
                    }
                }

                Text {
                    id: eyeButton
                    anchors.right: parent.right
                    anchors.rightMargin: 22 * root.s
                    anchors.verticalCenter: parent.verticalCenter
                    text: root.showPassword ? "\uf070" : "\uf06e"
                    color: eyeMouse.containsMouse ? C.cyan : C.fg_muted
                    font.family: root.fontFamily
                    font.pixelSize: 16 * root.s
                    Behavior on color { ColorAnimation { duration: 120 } }

                    MouseArea {
                        id: eyeMouse
                        anchors.fill: parent
                        anchors.margins: -10 * root.s
                        hoverEnabled: true
                        cursorShape: Qt.BlankCursor
                        onClicked: {
                            root.showPassword = !root.showPassword
                            passwordField.forceActiveFocus()
                        }
                    }
                }
            }
        }

        Item {
            width: parent.width
            height: 38 * root.s

            Row {
                anchors.centerIn: parent
                spacing: 7 * root.s
                opacity: (root.failed || keyboard.capsLock) ? 1 : 0
                Behavior on opacity { NumberAnimation { duration: 140 } }

                Text {
                    text: root.failed ? "\uf071" : "\uf023"
                    color: root.failed ? C.red : C.yellow
                    font.family: root.fontFamily
                    font.pixelSize: 12 * root.s
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: root.failed
                        ? "Incorrect password" + (root.failedAttempts > 1 ? "  (" + root.failedAttempts + ")" : "")
                        : "Caps Lock is on"
                    color: root.failed ? C.red : C.yellow
                    font.family: root.fontFamily
                    font.pixelSize: 13 * root.s
                    font.italic: true
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

        Button {
            id: loginButton

            width: parent.width
            height: 52 * root.s
            hoverEnabled: true
            enabled: !root.busy && passwordField.text.length > 0
            opacity: enabled ? 1 : 0.45

            HoverHandler { cursorShape: Qt.BlankCursor }

            Behavior on opacity { NumberAnimation { duration: 140 } }

            onClicked: root.triggerLogin()

            background: Rectangle {
                radius: height / 2
                color: loginButton.down
                    ? Qt.darker(C.blue, 1.15)
                    : loginButton.hovered ? Qt.lighter(C.blue, 1.08) : C.blue
                border.width: loginButton.activeFocus ? 2 : 0
                border.color: C.cyan
                Behavior on color { ColorAnimation { duration: 130 } }

                Rectangle {
                    anchors.fill: parent
                    anchors.margins: -4 * root.s
                    radius: width / 2
                    color: "transparent"
                    border.width: 1.5
                    border.color: C.alpha(C.blue, (loginButton.hovered || loginButton.activeFocus) ? 0.32 : 0)
                    Behavior on border.color { ColorAnimation { duration: 160 } }
                }
            }

            contentItem: Item {
                Row {
                    anchors.centerIn: parent
                    spacing: 9 * root.s

                    Text {
                        id: loginGlyph
                        text: root.busy ? "\uf110" : "\uf090"
                        color: C.bg_dark
                        font.family: root.fontFamily
                        font.pixelSize: 15 * root.s
                        anchors.verticalCenter: parent.verticalCenter

                        RotationAnimator {
                            target: loginGlyph
                            from: 0
                            to: 360
                            duration: 900
                            loops: Animation.Infinite
                            running: root.busy
                        }
                    }
                    Text {
                        text: root.busy ? "Checking…" : "Sign In"
                        color: C.bg_dark
                        font.family: root.fontFamily
                        font.pixelSize: 15.5 * root.s
                        font.bold: true
                        font.letterSpacing: 0.4 * root.s
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
            }
        }
    }

    SequentialAnimation {
        id: shake
        NumberAnimation { target: shakeTranslate; property: "x"; to: 10 * root.s; duration: 45 }
        NumberAnimation { target: shakeTranslate; property: "x"; to: -8 * root.s; duration: 60 }
        NumberAnimation { target: shakeTranslate; property: "x"; to: 6 * root.s; duration: 60 }
        NumberAnimation { target: shakeTranslate; property: "x"; to: -3 * root.s; duration: 60 }
        NumberAnimation { target: shakeTranslate; property: "x"; to: 0; duration: 60 }
    }

    Item {
        id: bottomBar
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 36 * root.s
        anchors.rightMargin: 36 * root.s
        anchors.bottomMargin: 30 * root.s
        height: 46 * root.s

        ComboBox {
            id: sessionBox
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            width: sessionContent.implicitWidth + leftPadding + rightPadding
            height: 42 * root.s
            leftPadding: 18 * root.s
            rightPadding: 16 * root.s
            topPadding: 0
            bottomPadding: 0

            model: sessionModel
            textRole: "name"
            currentIndex: model.lastIndex >= 0 ? model.lastIndex : 0
            hoverEnabled: true

            HoverHandler { cursorShape: Qt.BlankCursor }

            background: Rectangle {
                radius: height / 2
                color: sessionBox.popup.visible || sessionBox.hovered
                    ? C.alpha(C.bg_highlight, 0.92)
                    : C.alpha(C.surface, 0.68)
                border.width: 1
                border.color: sessionBox.popup.visible || sessionBox.activeFocus
                    ? C.alpha(C.blue, 0.85)
                    : sessionBox.hovered ? C.alpha(C.blue, 0.45) : C.alpha(C.fg, 0.14)
                Behavior on color { ColorAnimation { duration: 140 } }
                Behavior on border.color { ColorAnimation { duration: 140 } }
            }

            contentItem: Row {
                id: sessionContent
                spacing: 8 * root.s

                Text {
                    text: "\uf108"
                    color: C.blue
                    font.family: root.fontFamily
                    font.pixelSize: 14 * root.s
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: sessionBox.displayText
                    color: C.fg
                    font.family: root.fontFamily
                    font.pixelSize: 13.5 * root.s
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: "\uf077"
                    color: C.fg_muted
                    font.family: root.fontFamily
                    font.pixelSize: 9.5 * root.s
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            indicator: null

            delegate: ItemDelegate {
                width: ListView.view.width
                height: 36 * root.s
                highlighted: sessionBox.highlightedIndex === index

                HoverHandler { cursorShape: Qt.BlankCursor }

                contentItem: Text {
                    text: model.name
                    color: highlighted ? C.fg : C.fg_muted
                    font.family: root.fontFamily
                    font.pixelSize: 13.5 * root.s
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }
                background: Rectangle {
                    radius: 10 * root.s
                    color: highlighted ? C.alpha(C.blue, 0.22) : "transparent"
                }
            }

            popup: Popup {
                y: -height - 10 * root.s
                width: Math.max(sessionBox.width, 190 * root.s)
                padding: 8 * root.s

                contentItem: ListView {
                    implicitHeight: contentHeight
                    clip: true
                    spacing: 2 * root.s
                    model: sessionBox.popup.visible ? sessionBox.delegateModel : null
                    currentIndex: sessionBox.highlightedIndex
                    ScrollIndicator.vertical: ScrollIndicator { }
                }

                background: Rectangle {
                    radius: 14 * root.s
                    color: C.alpha(C.bg_alt, 0.97)
                    border.width: 1
                    border.color: C.alpha(C.fg, 0.16)
                }

                enter: Transition {
                    NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 110 }
                }
                exit: Transition {
                    NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 90 }
                }
            }
        }

        Row {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10 * root.s

            PowerButton {
                glyph: "\uf186"
                tip: "Suspend"
                accent: C.blue
                visible: sddm.canSuspend
                onClicked: sddm.suspend()
            }
            PowerButton {
                glyph: "\uf021"
                tip: "Restart"
                accent: C.orange
                visible: sddm.canReboot
                onClicked: sddm.reboot()
            }
            PowerButton {
                glyph: "\uf011"
                tip: "Shut Down"
                accent: C.red
                visible: sddm.canPowerOff
                onClicked: sddm.powerOff()
            }
        }
    }

    HoverHandler {
        id: rootHover
        cursorShape: Qt.BlankCursor

        onPointChanged: {
            root.pointerPos = point.position
            root.pointerVisible = hovered
        }
        onHoveredChanged: {
            root.pointerVisible = hovered
            if (hovered)
                root.pointerPos = point.position
        }
    }

    Item {
        id: softwareCursor
        visible: root.pointerVisible
        x: root.pointerPos.x - 3 * root.s
        y: root.pointerPos.y - 3 * root.s
        width: 34 * root.s
        height: 34 * root.s
        z: 10000

        Text {
            x: 2.5 * root.s
            y: 2.5 * root.s
            text: "\uf245"
            color: C.bg_dark
            font.family: root.fontFamily
            font.pixelSize: 25 * root.s
        }
        Text {
            text: "\uf245"
            color: C.fg
            font.family: root.fontFamily
            font.pixelSize: 25 * root.s
        }
    }

    component PowerButton: Button {
        id: pbtn
        property string glyph
        property string tip
        property color accent: C.blue

        width: 46 * root.s
        height: 46 * root.s
        hoverEnabled: true
        focusPolicy: Qt.StrongFocus

        background: Rectangle {
            radius: width / 2
            color: pbtn.down
                ? C.alpha(pbtn.accent, 0.32)
                : (pbtn.hovered || pbtn.activeFocus)
                    ? C.alpha(C.bg_highlight, 0.94)
                    : C.alpha(C.surface, 0.70)
            border.width: 1
            border.color: (pbtn.hovered || pbtn.activeFocus || pbtn.down)
                ? C.alpha(pbtn.accent, 0.88)
                : C.alpha(C.fg, 0.14)
            Behavior on color { ColorAnimation { duration: 140 } }
            Behavior on border.color { ColorAnimation { duration: 140 } }

            Rectangle {
                anchors.fill: parent
                anchors.margins: -3 * root.s
                radius: width / 2
                color: "transparent"
                border.width: 1
                border.color: C.alpha(pbtn.accent, (pbtn.hovered || pbtn.activeFocus) ? 0.26 : 0)
                Behavior on border.color { ColorAnimation { duration: 160 } }
            }
        }

        contentItem: Text {
            text: pbtn.glyph
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            color: (pbtn.hovered || pbtn.activeFocus || pbtn.down) ? pbtn.accent : C.fg_muted
            font.family: root.fontFamily
            font.pixelSize: 18 * root.s
            Behavior on color { ColorAnimation { duration: 140 } }
        }

        HoverHandler {
            cursorShape: Qt.BlankCursor
        }
        z: hovered ? 5 : 0

        Rectangle {
            visible: pbtn.hovered
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.top
            anchors.bottomMargin: 12 * root.s
            width: tipText.implicitWidth + 20 * root.s
            height: 28 * root.s
            radius: 8 * root.s
            color: C.alpha(C.bg_alt, 0.97)
            border.width: 1
            border.color: C.alpha(C.fg, 0.16)

            Text {
                id: tipText
                anchors.centerIn: parent
                text: pbtn.tip
                color: C.fg
                font.family: root.fontFamily
                font.pixelSize: 12 * root.s
            }
        }
    }
}
