//@ pragma IconTheme @iconTheme@
import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io

ShellRoot {
    // ── Ajustes ───────────────────────────────────────────────────────────────
    QtObject {
        id: cfg
        readonly property int iconSize: 36
        readonly property int gap: 8
        readonly property int slotSize: iconSize + gap
        readonly property int separatorWidth: 17
        readonly property int paddingH: 12
        readonly property int paddingV: 9
        readonly property int bottomMargin: 12
        readonly property int contentHeight: Math.ceil(iconSize * maxScale + paddingV + 8)
        // La ventana llega hasta el borde inferior para detectar el hotspot de auto-hide.
        readonly property int windowHeight: contentHeight + bottomMargin
        readonly property real maxScale: 1.62
        readonly property real zoomRadius: 3.2
        readonly property int zoomAnimMs: 150
        readonly property real indicatorY: 6
        readonly property real indicatorH: 3
        readonly property int lineHeight: 3

        // Auto-hide: la barra se oculta al salir el ratón y reaparece al tocar el borde inferior.
        readonly property bool autoHide: true
        readonly property int hideDelayMs: 500
        readonly property int showDelayMs: 1400
        readonly property int revealAnimMs: 180
        readonly property int hotspotHeight: 14

        readonly property color fg: "@fg@"
        readonly property color blue: "@blue@"
        readonly property color magenta: "@magenta@"

        readonly property string launcherCommand: "rofi -show drun"
        readonly property string launcherIcon: Qt.resolvedUrl("launcher.svg")

        // Aplicaciones fijas. `id` es el .desktop; `match` son los appId de Hyprland.
        // Orden según los workspaces de Hyprland: 1 zen, 2 code, 3 spotify,
        // 4 steam, 5 telegram, 6 discord. Thunar no tiene workspace asignado
        // y se coloca junto a Code.
        // `separatorAfter` dibuja el separador que lleva cada icono fijo.
        readonly property var pinned: [
            { id: "zen", match: ["zen"], separatorAfter: true },
            { id: "code", match: ["code"], separatorAfter: true },
            { id: "thunar", match: ["thunar"], separatorAfter: true },
            { id: "spotify", match: ["spotify"], separatorAfter: true },
            { id: "steam", match: ["steam"], separatorAfter: true },
            { id: "org.telegram.desktop", match: ["org.telegram.desktop", "TelegramDesktop", "telegram"], separatorAfter: true },
            { id: "discord", match: ["discord"], separatorAfter: true }
        ]

        // Apps que no se muestran en el dock aunque estén abiertas.
        readonly property var hiddenApps: ["kitty", "signal", "vesktop"]
    }

    // ── Iconos / .desktop ─────────────────────────────────────────────────────
    function entryFor(id) {
        if (!id) return null
        let e = null
        try { e = DesktopEntries.byId(id) } catch (err) { e = null }
        if (!e) { try { e = DesktopEntries.heuristicLookup(id) } catch (err2) { e = null } }
        return e
    }

    function iconSource(iconName, fallback) {
        let s = ""
        if (iconName) {
            if (iconName.startsWith("/")) s = "file://" + iconName
            else s = Quickshell.iconPath(iconName, true)
        }
        if (!s && fallback) s = Quickshell.iconPath(fallback, true)
        if (!s) s = Quickshell.iconPath("application-x-executable", true)
        return s
    }

    IpcHandler {
        target: "dock"

        function toggle(): void { dock.toggleDock() }
    }

    // ── Ventana ───────────────────────────────────────────────────────────────
    PanelWindow {
        id: win
        anchors.bottom: true
        margins.bottom: 0
        implicitHeight: cfg.windowHeight
        implicitWidth: dock.maxWindowWidth
        color: "transparent"
        exclusiveZone: 0
        WlrLayershell.layer: WlrLayer.Top
        WlrLayershell.namespace: "quickshell-dock"

        mask: Region { item: inputZoneItem }

        // Zona de entrada (máscara): el dock cuando está visible o un hotspot
        // en el borde inferior cuando está oculto.
        Item {
            id: inputZoneItem
            visible: false
            readonly property bool hotspot: cfg.autoHide && !dock.revealed && !dock.autoHideSuppressed
            x: hotspot ? (win.width - dock.hotspotWidth) / 2
               : dock.layout.start - cfg.paddingH - 2
            y: hotspot ? win.height - cfg.hotspotHeight : 0
            width: hotspot ? dock.hotspotWidth
                 : (dock.revealed ? dock.layout.total + 2 * cfg.paddingH + 4 : 0)
            height: hotspot ? cfg.hotspotHeight
                  : (dock.revealed ? win.height : 0)
        }

        Item {
            id: dock
            x: 0
            y: revealed ? 0 : cfg.windowHeight
            width: parent.width
            height: cfg.contentHeight
            Behavior on y { NumberAnimation { duration: cfg.revealAnimMs; easing.type: Easing.OutCubic } }

            // ── Estado ────────────────────────────────────────────────────────
            property bool revealed: true
            property bool autoHideSuppressed: false
            property bool pointerInside: false
            property real pointerX: width / 2
            property bool pointerActive: false
            property real zoom: pointerActive ? 1 : 0
            Behavior on zoom { NumberAnimation { duration: cfg.zoomAnimMs; easing.type: Easing.OutCubic } }

            readonly property real hotspotWidth: Math.min(width, Math.max(220, baseTotal + 2 * cfg.paddingH))

            Timer {
                id: hideTimer
                repeat: false
                onTriggered: {
                    if (cfg.autoHide && dock.revealed && !dock.pointerInside) dock.hideDock(false)
                }
            }

            function scheduleHide(delay) {
                if (!cfg.autoHide) return
                hideTimer.interval = delay
                hideTimer.restart()
            }

            function showDock() {
                hideTimer.stop()
                autoHideSuppressed = false
                revealed = true
                if (cfg.autoHide && !pointerInside) scheduleHide(cfg.showDelayMs)
            }

            function hideDock(suppressHotspot) {
                hideTimer.stop()
                if (suppressHotspot) autoHideSuppressed = true
                pointerInside = false
                pointerActive = false
                revealed = false
            }

            function toggleDock() {
                if (revealed) hideDock(true)
                else showDock()
            }

            Component.onCompleted: {
                if (cfg.autoHide && revealed && !pointerInside) scheduleHide(cfg.showDelayMs)
            }

            // Se lee la lista de .desktop para que la vinculación se recalcule al cargar.
            readonly property var desktopEntries: DesktopEntries.applications.values

            readonly property var running: {
                const list = ToplevelManager.toplevels.values || []
                const groups = ({})
                for (let i = 0; i < list.length; i++) {
                    const t = list[i]
                    const id = t.appId || ""
                    if (!id) continue
                    const key = id.toLowerCase()
                    if (!groups[key]) groups[key] = { appId: id, toplevels: [], active: false }
                    groups[key].toplevels.push(t)
                    if (t.activated) groups[key].active = true
                }
                return groups
            }

            function isPinnedApp(appId) {
                const k = (appId || "").toLowerCase()
                for (let i = 0; i < cfg.pinned.length; i++) {
                    const m = cfg.pinned[i].match
                    for (let j = 0; j < m.length; j++) if (m[j].toLowerCase() === k) return true
                }
                return false
            }

            function isHiddenApp(appId) {
                const k = (appId || "").toLowerCase()
                for (let i = 0; i < cfg.hiddenApps.length; i++) {
                    if (String(cfg.hiddenApps[i]).toLowerCase() === k) return true
                }
                return false
            }

            function runningForPinned(p) {
                for (let i = 0; i < p.match.length; i++) {
                    const g = running[p.match[i].toLowerCase()]
                    if (g) return g
                }
                return null
            }

            readonly property var slots: {
                void desktopEntries
                const out = []
                for (let i = 0; i < cfg.pinned.length; i++) {
                    const p = cfg.pinned[i]
                    const e = entryFor(p.id)
                    const g = runningForPinned(p)
                    out.push({
                        kind: "app",
                        key: "pin:" + p.id,
                        pinned: true,
                        desktopId: p.id,
                        appId: g ? g.appId : p.id,
                        match: p.match,
                        name: e ? e.name : p.id,
                        icon: iconSource(e ? e.icon : null, p.id),
                        running: g !== null,
                        active: g ? g.active : false,
                        count: g ? g.toplevels.length : 0
                    })
                    if (p.separatorAfter) {
                        out.push({ kind: "sep", key: "sep:pin:" + p.id })
                    }
                }

                // Lanzador en medio: apps fijas a la izquierda y no fijas a la derecha.
                if (cfg.launcherCommand !== "") {
                    out.push({
                        kind: "launcher",
                        key: "launcher",
                        pinned: false,
                        name: "Aplicaciones",
                        icon: cfg.launcherIcon,
                        running: false,
                        active: false,
                        count: 0
                    })
                }

                const unpinned = []
                for (const k in running) if (!isPinnedApp(k) && !isHiddenApp(k)) unpinned.push(running[k])
                unpinned.sort((a, b) => a.appId.localeCompare(b.appId))

                if (unpinned.length > 0 && out.length > 0) out.push({ kind: "sep", key: "sep:run" })

                for (let i = 0; i < unpinned.length; i++) {
                    const g = unpinned[i]
                    const e = entryFor(g.appId)
                    out.push({
                        kind: "app",
                        key: "run:" + g.appId,
                        pinned: false,
                        desktopId: g.appId,
                        appId: g.appId,
                        match: [g.appId],
                        name: e ? e.name : g.appId,
                        icon: iconSource(e ? e.icon : null, g.appId),
                        running: true,
                        active: g.active,
                        count: g.toplevels.length
                    })
                }
                return out
            }

            // ── Layout con magnificación ──────────────────────────────────────
            readonly property real baseTotal: {
                let t = 0
                for (let i = 0; i < slots.length; i++) {
                    const s = slots[i]
                    t += s.kind === "sep" ? cfg.separatorWidth : cfg.slotSize
                }
                return t
            }
            readonly property real maxWindowWidth: baseTotal + Math.ceil(cfg.slotSize * (cfg.maxScale - 1) * 4)

            function baseWidthAt(i) { return slots[i].kind === "sep" ? cfg.separatorWidth : cfg.slotSize }

            function computeLayout(mx, amount) {
                const its = slots
                const n = its.length
                const cw = width
                if (n === 0) return { items: [], start: cw / 2, total: 0 }

                const base = []
                let totalBase = 0
                for (let i = 0; i < n; i++) {
                    const b = baseWidthAt(i)
                    base.push(b)
                    totalBase += b
                }

                if (amount < 0.001) {
                    const start = cw / 2 - totalBase / 2
                    const items = []
                    let x = start
                    for (let i = 0; i < n; i++) {
                        items.push({ x: x, width: base[i], scale: 1 })
                        x += base[i]
                    }
                    return {
                        items: items,
                        start: start,
                        total: totalBase
                    }
                }

                function evaluate(p) {
                    const sc = []
                    const w = []
                    let total = 0
                    for (let i = 0; i < n; i++) {
                        let s = 1
                        if (its[i].kind !== "sep") {
                            const d = Math.abs((i + 0.5) - p)
                            const t = Math.min(1, d / cfg.zoomRadius)
                            const f = Math.cos(t * Math.PI / 2)
                            s = 1 + (cfg.maxScale - 1) * amount * f * f
                        }
                        sc.push(s)
                        const wi = base[i] * s
                        w.push(wi)
                        total += wi
                    }
                    return { sc: sc, w: w, total: total, start: cw / 2 - total / 2 }
                }

                // Índice continuo inicial (layout sin zoom)
                let p = n / 2
                {
                    const start = cw / 2 - totalBase / 2
                    if (mx <= start) p = 0
                    else if (mx >= start + totalBase) p = n
                    else {
                        let acc = start
                        for (let i = 0; i < n; i++) {
                            if (mx < acc + base[i]) { p = i + (mx - acc) / base[i]; break }
                            acc += base[i]
                        }
                    }
                }

                let res = evaluate(p)
                for (let iter = 0; iter < 4; iter++) {
                    if (mx <= res.start) p = 0
                    else if (mx >= res.start + res.total) p = n
                    else {
                        let acc = res.start
                        for (let i = 0; i < n; i++) {
                            if (mx < acc + res.w[i] || i === n - 1) { p = i + (mx - acc) / res.w[i]; break }
                            acc += res.w[i]
                        }
                    }
                    res = evaluate(p)
                }

                const items = []
                let x = res.start
                for (let i = 0; i < n; i++) {
                    items.push({ x: x, width: res.w[i], scale: res.sc[i] })
                    x += res.w[i]
                }
                return {
                    items: items,
                    start: res.start,
                    total: res.total
                }
            }

            readonly property var layout: computeLayout(pointerX, Math.max(0, Math.min(1, zoom)))

            function hitTest(mx) {
                const items = layout.items
                for (let i = 0; i < items.length; i++) {
                    if (mx >= items[i].x && mx < items[i].x + items[i].width) return i
                }
                return -1
            }

            readonly property int hoverIndex: {
                if (!pointerActive) return -1
                const i = hitTest(pointerX)
                return i >= 0 && slots[i].kind !== "sep" ? i : -1
            }

            function inDockZone(mx) {
                const L = layout
                return mx >= L.start - cfg.paddingH && mx <= L.start + L.total + cfg.paddingH
            }

            function updatePointer(mx, my) {
                pointerX = mx
                const localY = my - y
                pointerActive = revealed && localY >= 0 && localY <= height && inDockZone(mx)
            }

            // ── Acciones ──────────────────────────────────────────────────────
            function toplevelsFor(slot) {
                const res = []
                const list = ToplevelManager.toplevels.values || []
                for (let i = 0; i < list.length; i++) {
                    const t = list[i]
                    const id = (t.appId || "").toLowerCase()
                    if (slot.pinned) {
                        for (let j = 0; j < slot.match.length; j++) {
                            if (slot.match[j].toLowerCase() === id) { res.push(t); break }
                        }
                    } else if (id === (slot.appId || "").toLowerCase()) {
                        res.push(t)
                    }
                }
                return res
            }

            function launchSlot(slot) {
                const e = entryFor(slot.desktopId) || entryFor(slot.appId)
                if (e) {
                    e.execute()
                } else {
                    Quickshell.execDetached({ command: [slot.appId || slot.desktopId] })
                }
            }

            function cycleOrLaunch(slot) {
                const wins = toplevelsFor(slot)
                if (wins.length === 0) { launchSlot(slot); return }
                if (wins.length === 1) { wins[0].activate(); return }
                let idx = -1
                for (let i = 0; i < wins.length; i++) if (wins[i].activated) { idx = i; break }
                const next = wins[(idx + 1) % wins.length]
                if (next) next.activate()
            }

            function activateSlot(slot) {
                if (slot.kind === "launcher") {
                    const parts = cfg.launcherCommand.split(" ")
                    Quickshell.execDetached({ command: parts })
                } else if (slot.kind === "app") {
                    cycleOrLaunch(slot)
                }
            }

            // ── Línea inferior (sin fondo) ────────────────────────────────────
            Rectangle {
                id: bottomLine
                x: dock.layout.start - cfg.paddingH
                y: dock.height - cfg.lineHeight
                width: Math.max(0, dock.layout.total + 2 * cfg.paddingH)
                height: cfg.lineHeight
                radius: cfg.lineHeight / 2
                color: cfg.blue
            }

            // ── Iconos ────────────────────────────────────────────────────────
            Repeater {
                model: dock.slots
                delegate: Item {
                    id: slotItem
                    required property var modelData
                    required property int index
                    readonly property var lay: dock.layout.items[index] || { x: 0, width: 0, scale: 1 }
                    readonly property bool isSep: modelData.kind === "sep"
                    readonly property real s: lay.scale

                    x: lay.x
                    width: lay.width
                    height: dock.height
                    z: s

                    // Separador
                    Rectangle {
                        visible: slotItem.isSep
                        width: 1
                        height: 26
                        radius: 0.5
                        x: slotItem.width / 2 - width / 2
                        y: dock.height - cfg.paddingV - cfg.iconSize / 2 - height / 2
                        color: Qt.rgba(cfg.fg.r, cfg.fg.g, cfg.fg.b, 0.22)
                    }

                    // Icono
                    Image {
                        id: icon
                        visible: !slotItem.isSep
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: cfg.paddingV
                        width: cfg.iconSize
                        height: cfg.iconSize
                        source: slotItem.isSep ? "" : slotItem.modelData.icon
                        sourceSize.width: Math.ceil(cfg.iconSize * cfg.maxScale * 2)
                        sourceSize.height: Math.ceil(cfg.iconSize * cfg.maxScale * 2)
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        mipmap: true
                        cache: true
                        scale: slotItem.s
                        transformOrigin: Item.Bottom
                    }

                    // Indicador de ventana abierta / activa (morado)
                    Rectangle {
                        visible: slotItem.modelData.running === true
                        width: slotItem.modelData.active ? 14 : 4
                        height: cfg.indicatorH
                        radius: cfg.indicatorH / 2
                        color: slotItem.modelData.active
                               ? cfg.magenta
                               : Qt.rgba(cfg.magenta.r, cfg.magenta.g, cfg.magenta.b, 0.65)
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: dock.height - cfg.indicatorY - height
                        Behavior on width { NumberAnimation { duration: 130; easing.type: Easing.OutCubic } }
                    }
                }
            }
        }

        // ── Ratón (toda la ventana, según la máscara) ─────────────────────
        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.LeftButton | Qt.MiddleButton
            cursorShape: dock.revealed && dock.hoverIndex >= 0 ? Qt.PointingHandCursor : Qt.ArrowCursor

            onEntered: {
                dock.pointerInside = true
                hideTimer.stop()
                if (!dock.revealed && !dock.autoHideSuppressed) dock.showDock()
                dock.updatePointer(mouseArea.mouseX, mouseArea.mouseY)
            }
            onPositionChanged: (mouse) => {
                if (!dock.revealed && !dock.autoHideSuppressed && cfg.autoHide) dock.showDock()
                dock.updatePointer(mouse.x, mouse.y)
            }
            onExited: {
                dock.pointerInside = false
                dock.pointerActive = false
                if (cfg.autoHide && dock.revealed) dock.scheduleHide(cfg.hideDelayMs)
            }
            onClicked: (mouse) => {
                if (!dock.revealed) {
                    if (!dock.autoHideSuppressed) dock.showDock()
                    return
                }
                if (mouse.y >= cfg.contentHeight) return
                const idx = dock.hitTest(mouse.x)
                if (idx < 0) return
                const slot = dock.slots[idx]
                if (mouse.button === Qt.MiddleButton && slot.kind === "app") dock.launchSlot(slot)
                else dock.activateSlot(slot)
            }
        }
    }
}
