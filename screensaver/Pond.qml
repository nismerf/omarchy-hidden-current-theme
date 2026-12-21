import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
ShellRoot {
    id:root
    property int readyFish:0
    property var activePond:null
    IpcHandler {
        target:"riggedPond"
        function status():string {return JSON.stringify({renderer:"graceful-v13",rigs:root.readyFish,spineBones:7,varieties:["Kohaku","Sanke","Ogon","Shiro Utsuri","Showa","Asagi"],animation:root.activePond?root.activePond.evidence():null})}
        function hide():void {Qt.quit()}
    }
    IdleMonitor {
        timeout: 2
        respectInhibitors: false
        property bool ready: false
        onIsIdleChanged: {
            if (isIdle) ready = true
            else if (ready) Qt.quit()
        }
    }
    FileView {
        path: Quickshell.env("HOME") + "/.local/state/omarchy/current/theme.name"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: if (text().trim() !== "hidden-current") Qt.quit()
    }
    Process {
        id: lockCheck
        command: ["timeout", "2", "bash", "-c", '[[ $(cat "$HOME/.local/state/omarchy/current/theme.name") == hidden-current ]] && exec omarchy-shell lock isLocked']
        stdout: StdioCollector {
            onStreamFinished: if (text.trim() !== "false") Qt.quit()
        }
        onExited: function(code, status) { if (code !== 0) Qt.quit() }
    }
    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: if (!lockCheck.running) lockCheck.running = true
    }

    Variants {
        model:Quickshell.screens
        delegate:PanelWindow {
            required property var modelData
            screen:modelData
            anchors {left:true;right:true;top:true;bottom:true}
            exclusionMode:ExclusionMode.Ignore
            color:"#080e18"
            WlrLayershell.namespace:"hidden-current-rigged"
            WlrLayershell.layer:WlrLayer.Overlay
            WlrLayershell.keyboardFocus:WlrKeyboardFocus.Exclusive
            PondRigged {
                id:pond
                Component.onCompleted:root.activePond=pond
                anchors.fill:parent
                backgroundSource:Qt.resolvedUrl("pond-bed-base.png")
                branchSource:Qt.resolvedUrl("branch.png")
                motionEnabled:Quickshell.env("HIDDEN_CURRENT_MOTION")!=="0"
                onLoadedFishChanged:root.readyFish=loadedFish
                focus:true
                Keys.onPressed:function(event){event.accepted=true;Qt.quit()}
                MouseArea {
                    anchors.fill:parent;hoverEnabled:true;cursorShape:Qt.BlankCursor
                    property bool armed:false
                    property real lastX:-1
                    property real lastY:-1
                    Timer {interval:600;running:true;onTriggered:parent.armed=true}
                    onPositionChanged:function(mouse){
                        if(armed&&lastX>=0&&Math.abs(mouse.x-lastX)+Math.abs(mouse.y-lastY)>3)Qt.quit()
                        lastX=mouse.x;lastY=mouse.y
                    }
                    onPressed:Qt.quit()
                    onWheel:Qt.quit()
                }
            }
        }
    }
}
