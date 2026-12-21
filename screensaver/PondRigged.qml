import QtQuick
import QtQuick3D
import "rigged/kohaku"
import "rigged/sanke"
import "rigged/ogon"
import "rigged/shiroutsuri"
import "rigged/showa"
import "rigged/asagi"
import "substrate"
import "OpenWaterMotion.js" as School
import "BottomLayout.js" as Bottom
import "DepthFish.js" as Fish
import "WaterLife.js" as Life

// After the Rain: a separate overhead ink composition for Hidden Current.
Item {
    id: pond
    property var activity: [-1, -1, -1]
    property bool motionEnabled: true
    property url backgroundSource
    property url branchSource
    property url koiSource
    property real seconds: 0
    property int loadedFish: 0
    property var primaryRig: null
    function evidence() {
        const q=primaryRig?primaryRig.joint(6):Qt.quaternion(1,0,0,0)
        return {loaded:loadedFish,seconds:seconds,frames:frame,phase:school[0].phase,tailJoint:[q.scalar,q.x,q.y,q.z],speeds:school.map(function(f){return f.speed}),depths:school.map(function(f){return f.depth}),wind:life.wind,petals:life.petals.length,airborne:life.petals.filter(function(p){return !p.landed}).length,overhead:life.petals.filter(function(p){return p.origin==="above"}).length}
    }
    property var school: School.initial()
    readonly property real unit: Math.min(width / 1440, height / 960)
    readonly property var inks: ["#c8a0ff", "#6ce5dd", "#ffb876"]
    clip: true

    property var wakeHistory: []
    property var life: Life.initial()
    property int frame: 0
    function advance(frameTime) {
        // Follow display cadence, bounding a delayed frame after suspension.
        const dt=Math.min(.05,Math.max(0,frameTime))
        frame++
        seconds += dt
        const previous=school
        school = School.step(school,seconds,dt,Bottom.solids)
        life=Life.step(life,seconds,dt)
        let next = wakeHistory.filter(function(w){return seconds-w.born<4.5}).concat(life.splashes)
        school.forEach(function(f,i) {
            if(Math.floor(f.phase/Math.PI)===Math.floor(previous[i].phase/Math.PI)||f.effort<.25)return
            // Short waves are suppressed strongly by depth; longer pressure waves survive longer.
            const shallow=Math.exp(-7*f.depth)
            const broad=Math.exp(-3*f.depth)*.25
            if(shallow+broad<.025)return
            const s=1/(1+.65*f.depth)
            const x=720+(f.x-720-Math.cos(f.heading)*f.length*.34)*s
            const y=480+(f.y-480-Math.sin(f.heading)*f.length*.34)*s
            next.push({x:x,y:y,angle:f.heading,born:seconds,
                       strength:(shallow+broad)*Math.min(1,f.speed/50)*(.3+.7*f.effort),size:f.length*s,depth:f.depth,petal:false})
        })
        wakeHistory=next.slice(-240)
        wakeCanvas.requestPaint(); water.requestPaint()
    }

    Image { id:backdropTexture;source:pond.backgroundSource;visible:false }
    Image {id:branchTexture;source:pond.branchSource;visible:false}
    Item {
        id: submerged
        anchors.fill: parent
        Image { anchors.fill: parent; source:pond.backgroundSource; fillMode:Image.PreserveAspectCrop }
        View3D {
            id: fishView
            anchors.fill:parent
            environment:SceneEnvironment {
                backgroundMode:SceneEnvironment.Transparent
                antialiasingMode:SceneEnvironment.MSAA
                antialiasingQuality:SceneEnvironment.High
                specularAAEnabled:true
            }
            PerspectiveCamera { y:10;eulerRotation.x:-90;fieldOfView:51.282;clipNear:.1;clipFar:100 }
            DirectionalLight {eulerRotation:Qt.vector3d(-65,-30,0);brightness:1.22;color:"#e3e8df";castsShadow:true;shadowFactor:24;shadowMapFar:45;shadowBias:.005}
            DirectionalLight {eulerRotation:Qt.vector3d(-35,140,0);brightness:.5;color:"#6c9fb8"}
            Substrate {opacity:.84;scale.x:(fishView.width/fishView.height)/1.5}
            Component {id:kohaku;Kohaku {}}
            Component {id:sanke;Sanke {}}
            Component {id:ogon;Ogon {}}
            Component {id:shiroutsuri;Shiroutsuri {}}
            Component {id:showa;Showa {}}
            Component {id:asagi;Asagi {}}
            Repeater3D {
                model:pond.school.length
                delegate:Node {
                    id:fishNode
                    required property int index
                    readonly property var f:pond.school[index]
                    x:(f.x-720)/100*(fishView.width/fishView.height)/1.5
                    z:(f.y-480)/100
                    y:-f.depth*6.5
                    eulerRotation.y:-f.heading*180/Math.PI
                    // Parent opacity makes even Opaque skin/scales transparent and
                    // breaks ordering between their overlapping skinned surfaces.
                    opacity:1
                    Node {
                        eulerRotation.x:f.roll*180/Math.PI
                        eulerRotation.z:f.pitch*180/Math.PI
                        scale:Qt.vector3d(f.length/245,f.length/245*f.build,f.length/245*f.build)
                        Loader3D {
                            id:rig
                            sourceComponent:({kohaku:kohaku,sanke:sanke,ogon:ogon,shiroutsuri:shiroutsuri,showa:showa,asagi:asagi})[fishNode.f.variety]
                            onLoaded:{pond.loadedFish++;if(fishNode.index===0)pond.primaryRig=item}
                        }
                        Binding {target:rig.item;property:"swimPhase";value:fishNode.f.phase;when:rig.item!==null}
                        Binding {target:rig.item;property:"turnBend";value:fishNode.f.turn;when:rig.item!==null}
                        Binding {target:rig.item;property:"effort";value:fishNode.f.effort;when:rig.item!==null}
                        Binding {target:rig.item;property:"waterDepth";value:fishNode.f.depth;when:rig.item!==null}
                    }
                }
            }
        }
    }
    ShaderEffectSource { id: sceneTexture; sourceItem:submerged; hideSource:true; live:true }
    Canvas {
        id:wakeCanvas
        anchors.fill:parent
        renderStrategy:Canvas.Threaded
        onPaint: {
            const c=getContext("2d"); c.reset(); c.clearRect(0,0,width,height)
            pond.wakeHistory.forEach(function(w) {
                const age=pond.seconds-w.born
                c.save(); c.translate(w.x*width/1440,w.y*height/960);c.rotate(w.angle)
                c.scale(pond.unit,pond.unit)
                const spread=1+w.depth*3
                c.globalAlpha=w.strength*.35*Math.sin(Math.min(1,age/.25)*Math.PI/2)*Math.pow(1-age/4.5,2)
                c.strokeStyle="#c8e4de";c.lineWidth=1.2+w.depth*8+age*.25
                const span=(w.size*.045+age*17)*spread
                c.beginPath()
                if(w.petal)c.arc(0,0,2+age*16,0,Math.PI*2)
                else {
                    c.moveTo(-span*.5,-span)
                    c.quadraticCurveTo(-span*1.4,0,-span*.5,span)
                }
                c.stroke();c.restore()
            })
        }
    }
    ShaderEffectSource { id:wakeTexture;sourceItem:wakeCanvas;hideSource:true;live:true }
    ShaderEffect {
        anchors.fill:parent
        property variant source:sceneTexture
        property variant wakes:wakeTexture
        property variant backdrop:backdropTexture
        property variant branch:branchTexture
        property real windBend:pond.life.bend
        property real timeSeconds:pond.seconds
        property real motion:pond.motionEnabled?1:0
        property vector2d viewport:Qt.vector2d(width,height)
        fragmentShader:Qt.resolvedUrl("open-surface.frag.qsb")
    }
    function course(i) {
        const f=school[i]
        const perspective=1/(1+.65*f.depth)
        return {x: (720+(f.x-720)*perspective)*width/1440,
                y: (480+(f.y-480)*perspective)*height/960, angle:f.heading*180/Math.PI}
    }
    FrameAnimation {
        running: pond.visible && pond.motionEnabled
        onTriggered: pond.advance(frameTime)
    }
    onActivityChanged: water.requestPaint()
    onWidthChanged: water.requestPaint()
    onHeightChanged: water.requestPaint()

    Canvas {
        id: water
        anchors.fill: parent
        renderStrategy: Canvas.Threaded
        onPaint: {
            const c = getContext("2d")
            c.reset(); c.clearRect(0, 0, width, height)
            const t = pond.seconds
            const u = pond.unit
            pond.life.petals.forEach(function(p) {
                const projected=Life.project(p)
                const falling=!p.landed
                const fade=Math.min(1,(p.life-p.age)/8)
                // A very faint contact shadow closes the last gap to the water.
                if(falling&&p.height<.35) {
                    c.save();c.translate(p.x*width/1440,p.y*height/960)
                    const radius=(p.size+3+p.height*14)*u
                    const shade=c.createRadialGradient(0,0,0,0,0,radius)
                    shade.addColorStop(0,"rgba(4,10,14,"+(.13*(1-p.height/.35))+")")
                    shade.addColorStop(1,"rgba(4,10,14,0)")
                    c.fillStyle=shade;c.fillRect(-radius,-radius,radius*2,radius*2);c.restore()
                }
                c.save();c.translate(projected.x*width/1440,projected.y*height/960)
                c.rotate(p.spin)
                c.scale(u*projected.scale*Math.max(.10,Math.abs(Math.cos(p.tilt))),u*projected.scale)
                c.globalAlpha=fade*(falling?.96:.85)
                const size=p.size
                const wet=falling?0:Math.min(1,p.waterAge/2)
                const tone=c.createLinearGradient(0,size,0,-size)
                tone.addColorStop(0,wet>.5?"#ad738c":"#d98ba7")
                tone.addColorStop(.48,p.hue>.5?(wet>.5?"#d5a3b4":"#f1bed0"):(wet>.5?"#dcb0ba":"#f5d0d5"))
                tone.addColorStop(1,wet>.5?"#e2bac6":"#ffe5e9")
                c.fillStyle=tone
                // A single cupped cherry petal: narrow base, broad lobes and a small tip notch.
                c.beginPath();c.moveTo(0,size*1.15)
                c.bezierCurveTo(-size*.42,size*.58,-size*1.05,-size*.28,-size*.65,-size*.88)
                c.bezierCurveTo(-size*.43,-size*1.16,-size*.16,-size*.99,0,-size*.76)
                c.bezierCurveTo(size*.20,-size*1.09,size*.58,-size*1.12,size*.75,-size*.72)
                c.bezierCurveTo(size*.98,-size*.15,size*.44,size*.65,0,size*1.15)
                c.closePath();c.fill()
                c.globalAlpha*=.22;c.strokeStyle="#aa617f";c.lineWidth=.45
                c.beginPath();c.moveTo(0,size*.9);c.quadraticCurveTo(-size*.12,0,0,-size*.56);c.stroke()
                c.restore()
            })
        }
    }


}
