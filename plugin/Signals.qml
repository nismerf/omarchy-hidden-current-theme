import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons as Commons
import "Arrival.js" as Arrival

Item {
    id: root
    property var shell: null
    readonly property string dir: Quickshell.env("HOME") + "/.local/state/omarchy/current/"
    readonly property string still: dir + "theme/backgrounds/1-hidden-current.png"
    readonly property var names: ["violet","amber","teal"]
    property var states: [-1,-1,-1]
    property bool selected: false
    readonly property bool activeTheme: selected && !(shell && shell.sessionLocked)
    property int generation: 0
    property int settled: 0
    readonly property bool showFlags: activeTheme && settled === 3

    function reset() {
        generation++
        settled = 0
        states = [-1,-1,-1]
    }
    onActiveThemeChanged: reset()
    FileView {
        path: root.dir + "theme.name"
        watchChanges: true
        onFileChanged: { root.selected = false; reload() }
        onLoaded: root.selected = text().trim() === "hidden-current"
        onLoadFailed: root.selected = false
    }
    FileView {
        path: root.dir + "theme.generation"
        watchChanges: true
        onFileChanged: { root.reset(); reload() }
    }

    // Sample quickly during transitions, slowly on a stable desktop.
    // A losing process can never release a newer activation.
    Process {
        id: check
        property int started: -1
        command: ["timeout","2","bash","-c","omarchy-shell shell themeIntroBusy && omarchy-shell shell selectedBackground && owe status && owe render-status"]
        stdout: StdioCollector {
            onStreamFinished: root.settled = Arrival.next(root.settled,root.generation,check.started,
                                                         root.activeTheme,Arrival.matches(text,root.still))
        }
        onExited: function(code, status) {
            if (code !== 0 && started === root.generation) root.settled = 0
        }
    }
    Timer {
        running: root.activeTheme
        interval: root.showFlags ? 3000 : 120
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!check.running) {
            check.started = root.generation
            check.running = true
        }
    }
    Repeater {
        model: root.names
        delegate: Item {
            id: probe
            required property string modelData
            required property int index
            function setStatus(value) {
                if (root.states[index] === value) return
                const next = root.states.slice()
                next[index] = value
                root.states = next
            }
            // Jobs share the lock. Only an exclusive probe can see them all finish.
            readonly property string runtime: Quickshell.env("XDG_RUNTIME_DIR") || ""
            Process {
                id: request
                property int started: -1
                command: ["flock", "-n", "-E", "77", "--",
                          probe.runtime + "/omarchy-job-" + probe.modelData + ".lock", "/usr/bin/true"]
                onExited: function(code, status) {
                    if (started === root.generation && root.showFlags)
                        probe.setStatus(code === 77 ? 1 : (code === 0 ? 0 : -1))
                }
            }
            Timer {
                interval: 1200
                repeat: true
                triggeredOnStart: true
                running: root.showFlags && probe.runtime.length > 0
                onTriggered: if (!request.running) {
                    request.started = root.generation
                    request.running = true
                }
            }
        }
    }
    Variants {
        model: Quickshell.screens
        delegate: PanelWindow {
            id: win
            required property var modelData
            screen: modelData
            anchors { top:true; left:true; bottom:true; right:true }
            color: "transparent"
            exclusionMode: ExclusionMode.Ignore
            mask: Region {}
            visible: root.showFlags && (root.states.indexOf(1)>=0 || tail.running)
            WlrLayershell.namespace: "hidden-current-signs"
            WlrLayershell.layer: WlrLayer.Bottom
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
            readonly property bool lit: root.states.indexOf(1)>=0
            onLitChanged: if (!lit) tail.restart()
            Timer { id:tail; interval:700 }
            Repeater {
                model:root.names
                delegate: Image {
                    required property string modelData
                    required property int index
                    anchors.fill:parent
                    source: Qt.resolvedUrl(modelData+".png")
                    fillMode:Image.PreserveAspectCrop
                    opacity: root.showFlags && root.states[index]===1 ? 1 : 0
                    Behavior on opacity { NumberAnimation { duration: Commons.Style.duration(410) } }
                }
            }
            Item {
                id: garden
                anchors.fill: parent
                readonly property real fit: Math.max(width/1536,height/1024)
                readonly property real ox: (width-1536*fit)/2
                readonly property real oy: (height-1024*fit)/2
                readonly property bool working: win.lit
                readonly property bool motionEnabled: Commons.Style.duration(180)>0
                property real seconds:0
                opacity: working ? 1:0
                Behavior on opacity { NumberAnimation { duration: Commons.Style.duration(500) } }
                Timer {
                    interval: 67; repeat: true
                    running: win.visible && garden.motionEnabled && garden.working
                    onTriggered: { garden.seconds += .067; petals.requestPaint() }
                }
                onWorkingChanged: petals.requestPaint()
                Canvas {
                    id: petals
                    anchors.fill: parent
                    renderStrategy: Canvas.Threaded
                    onPaint: {
                        const c=getContext("2d");c.reset();c.clearRect(0,0,width,height)
                        if (!garden.motionEnabled || !garden.working) return
                        c.save();c.translate(garden.ox,garden.oy);c.scale(garden.fit,garden.fit)
                        for(let i=0;i<32;i++) {
                            const p=(garden.seconds/(19+i%8)+i*.618034)%1
                            const x=770+(i*97)%600-p*225+Math.sin(p*8+i)*26
                            const y=180+(i*53)%230+p*490
                            c.save();c.translate(x,y);c.rotate(garden.seconds*.35+i)
                            c.scale(.5+.5*Math.abs(Math.sin(garden.seconds*.7+i)),1)
                            c.globalAlpha=Math.sin(p*Math.PI)*.76;c.fillStyle=i%3?"#edb5d9":"#f6d1e2"
                            c.beginPath();c.moveTo(0,-3);c.bezierCurveTo(5,-4,6,2,0,5);c.bezierCurveTo(-3,1,-3,-2,0,-3);c.fill();c.restore()
                        }
                        c.restore()
                    }
    }
}
        }
    }
}
