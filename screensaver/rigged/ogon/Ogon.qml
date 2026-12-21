import QtQuick
import QtQuick3D



Node {
    id: root
    property real swimPhase: 0
    property real turnBend: 0
    property real effort: .5
    property real waterDepth: 0
    readonly property color waterTint: Qt.rgba(1-.50*Math.min(1,waterDepth),1-.32*Math.min(1,waterDepth),1-.22*Math.min(1,waterDepth),1)
    function product(a,b) {
        return Qt.quaternion(a.scalar*b.scalar-a.x*b.x-a.y*b.y-a.z*b.z,
            a.scalar*b.x+a.x*b.scalar+a.y*b.z-a.z*b.y,
            a.scalar*b.y-a.x*b.z+a.y*b.scalar+a.z*b.x,
            a.scalar*b.z+a.x*b.y-a.y*b.x+a.z*b.scalar)
    }
    function joint(i) {
        // These are ABSOLUTE tangent angles. Bone rotations are their differences,
        // otherwise parent transforms compound the wave into a snake-like curl.
        const envelope=[0,.012,.045,.11,.21,.34,.48]
        function tangent(k) {
            const bend=[0,.02,.09,.19,.32,.46,.59]
            return Math.sin(swimPhase-k*.72)*envelope[k]*(.07+.93*effort)
                   +turnBend*bend[k]
        }
        const a=tangent(i)-(i>0?tangent(i-1):0)
        return Qt.quaternion(Math.cos(a/2),0,0,Math.sin(a/2))
    }

    objectName: "Root"

    // Resources
    Skin {
        id: skin
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: gill_fold_material
        objectName: "Gill fold"
        baseColor: "#ff99a099"
        roughness: 0.4000000059604645
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin38
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: gill_fold_001_material
        objectName: "Gill fold.001"
        baseColor: "#ff99a099"
        roughness: 0.4000000059604645
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin42
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: pearlescent_skin_material
        objectName: "Pearlescent skin"
        vertexColorsEnabled: true
        baseColor: root.waterTint
        specularAmount: 0.35
        roughness: 0.38
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        clearcoatAmount: 0.12
        clearcoatRoughnessAmount: 0.30
    }
    Skin {
        id: skin46
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin49
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin52
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin55
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin58
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: soft_mouth_material
        objectName: "Soft mouth"
        baseColor: "#ffbfafa0"
        roughness: 0.4000000059604645
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin62
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin17
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: translucent_ivory_fins_material
        objectName: "Translucent ivory fins"
        baseColor: "#94e4e8de"
        roughness: 0.36000001430511475
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
        opacity: 0.5799999833106995
    }
    Skin {
        id: skin5
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: barbel_material
        objectName: "Barbel"
        baseColor: "#ffd3cdb8"
        roughness: 0.4000000059604645
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin9
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: barbel_001_material
        objectName: "Barbel.001"
        baseColor: "#ffd3cdb8"
        roughness: 0.4000000059604645
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin13
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: cycloid_scale_sheen_material
        objectName: "Cycloid scale sheen"
        vertexColorsEnabled: true
        baseColor: root.waterTint
        specularAmount: 0.35
        metalness: 0.2800000011920929
        roughness: 0.38
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        clearcoatAmount: 0.12
        clearcoatRoughnessAmount: 0.30
    }
    Skin {
        id: skin20
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: eyes_material
        objectName: "Eyes"
        baseColor: "#ff161c1f"
        roughness: 0.11999999731779099
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin24
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin27
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }
    PrincipledMaterial {
        id: subtle_fin_ray_highlights_material
        objectName: "Subtle fin ray highlights"
        baseColor: "#ffb1baaf"
        roughness: 0.44999998807907104
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin31
        joints: [
            spine_0,
            spine_1,
            spine_2,
            spine_3,
            spine_4,
            spine_5,
            spine_6,
            pectoral__1,
            pectoral_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 1.05, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.7, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.35, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.65, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.91, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.775365, -0.190218, -0.602185, 0.405224, -0.602185, -0.0645199, 0.795745, 0.0931236, -0.190218, 0.97962, -0.0645199, 0.156274, 0, 0, 0, 1),
            Qt.matrix4x4(0.798063, -0.0216361, -0.602185, -0.429133, -0.602185, -0.0645199, -0.795745, 0.0931237, -0.0216361, 0.997682, -0.0645199, 0.0668786, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: koiRig
        objectName: "KoiRig"
        Model {
            id: anal_fin
            objectName: "Anal fin"
            source: "meshes/anal_fin_mesh.mesh"
            skin: skin5
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: barbel
            objectName: "Barbel"
            source: "meshes/barbel_mesh.mesh"
            skin: skin9
            materials: [
                barbel_material
            ]
        }
        Model {
            id: barbel_001
            objectName: "Barbel.001"
            source: "meshes/barbel_001_mesh.mesh"
            skin: skin13
            materials: [
                barbel_001_material
            ]
        }
        Model {
            id: body_scales
            objectName: "Body scales"
            source: "meshes/overlapping_cycloid_scales_mesh.mesh"
            skin: skin17
            materials: [
                cycloid_scale_sheen_material
            ]
        }
        Model {
            id: dorsal_fin
            objectName: "Dorsal fin"
            source: "meshes/dorsal_fin_mesh.mesh"
            skin: skin20
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: eye
            objectName: "Eye"
            source: "meshes/sphere_mesh.mesh"
            skin: skin24
            materials: [
                eyes_material
            ]
        }
        Model {
            id: eye_001
            objectName: "Eye.001"
            source: "meshes/sphere_001_mesh.mesh"
            skin: skin27
            materials: [
                eyes_material
            ]
        }
        Model {
            id: fine_fin_rays
            objectName: "Fine fin rays"
            source: "meshes/fine_fin_rays_mesh.mesh"
            skin: skin31
            materials: [
                subtle_fin_ray_highlights_material
            ]
        }
        Model {
            id: forked_caudal
            objectName: "Forked caudal"
            source: "meshes/forked_caudal_mesh.mesh"
            skin: skin
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: gill_fold
            objectName: "Gill fold"
            source: "meshes/gill_fold_mesh.mesh"
            skin: skin38
            materials: [
                gill_fold_material
            ]
        }
        Model {
            id: gill_fold_001
            objectName: "Gill fold.001"
            source: "meshes/gill_fold_001_mesh.mesh"
            skin: skin42
            materials: [
                gill_fold_001_material
            ]
        }
        Model {
            id: koi_body
            objectName: "Koi body"
            source: "meshes/smooth_koi_skin_mesh.mesh"
            skin: skin46
            materials: [
                pearlescent_skin_material
            ]
        }
        Model {
            id: pectoral__147
            objectName: "Pectoral -1"
            source: "meshes/pectoral__1_mesh.mesh"
            skin: skin49
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: pectoral_150
            objectName: "Pectoral 1"
            source: "meshes/pectoral_1_mesh.mesh"
            skin: skin52
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: pelvic__1
            objectName: "Pelvic -1"
            source: "meshes/pelvic__1_mesh.mesh"
            skin: skin55
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: pelvic_1
            objectName: "Pelvic 1"
            source: "meshes/pelvic_1_mesh.mesh"
            skin: skin58
            materials: [
                translucent_ivory_fins_material
            ]
        }
        Model {
            id: soft_mouth
            objectName: "Soft mouth"
            source: "meshes/soft_mouth_mesh.mesh"
            skin: skin62
            materials: [
                soft_mouth_material
            ]
        }
        Node {
            id: spine_0
            objectName: "spine_0"
            position: Qt.vector3d(1.05, 0, 0)
            rotation: root.product(Qt.quaternion(0.5, -0.5, 0.5, 0.5),root.joint(0))
            Node {
                id: spine_1
                objectName: "spine_1"
                rotation: root.joint(1)
                position: Qt.vector3d(0, 0.35, 0)
                Node {
                    id: spine_2
                    objectName: "spine_2"
                rotation: root.joint(2)
                    position: Qt.vector3d(0, 0.35, 0)
                    Node {
                        id: spine_3
                        objectName: "spine_3"
                rotation: root.joint(3)
                        position: Qt.vector3d(0, 0.35, 0)
                        Node {
                            id: spine_4
                            objectName: "spine_4"
                rotation: root.joint(4)
                            position: Qt.vector3d(0, 0.35, 0)
                            Node {
                                id: spine_5
                                objectName: "spine_5"
                rotation: root.joint(5)
                                position: Qt.vector3d(0, 0.3, 0)
                                Node {
                                    id: spine_6
                                    objectName: "spine_6"
                rotation: root.joint(6)
                                    position: Qt.vector3d(0, 0.26, 0)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: pectoral__1
                    objectName: "pectoral_-1"
                    position: Qt.vector3d(-0.18, 0.3, -0.07)
                    rotation: root.product(Qt.quaternion(0.892187, -0.0713801, 0.0713801, 0.440241),Qt.quaternion(Math.cos((-1*(.08+.14*Math.sin(root.swimPhase*.5+-1*.4))+.1*root.turnBend)/2),0,Math.sin((-1*(.08+.14*Math.sin(root.swimPhase*.5+-1*.4))+.1*root.turnBend)/2),0))
                    scale: Qt.vector3d(1, 1, 1)
                }
                Node {
                    id: pectoral_1
                    objectName: "pectoral_1"
                    position: Qt.vector3d(0.18, 0.3, -0.07)
                    rotation: root.product(Qt.quaternion(0.894714, -0.0240736, 0.0240736, -0.44534),Qt.quaternion(Math.cos((1*(.08+.14*Math.sin(root.swimPhase*.5+1*.4))+.1*root.turnBend)/2),0,Math.sin((1*(.08+.14*Math.sin(root.swimPhase*.5+1*.4))+.1*root.turnBend)/2),0))
                    scale: Qt.vector3d(1, 1, 1)
                }
            }
        }
    }

    // Animations:
}
