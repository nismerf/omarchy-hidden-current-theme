import QtQuick
import QtQuick3D

Node {
    id: root
    objectName: "Root"

    // Resources
    property url textureData: "maps/textureData.png"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: root.textureData
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: buried_cable_jacket_material
        objectName: "Buried cable jacket"
        baseColor: "#ff242e31"
        roughness: 0.7200000286102295
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: oxidised_reinforcement_material
        objectName: "Oxidised reinforcement"
        baseColor: "#ff553d2b"
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: aged_ceramic_conduit_material
        objectName: "Aged ceramic conduit"
        baseColor: "#ff4d5854"
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: wet_basalt_gravel_material
        objectName: "Wet basalt gravel"
        baseColor: "#ff333c3c"
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: faded_district_teal_paint_material
        objectName: "Faded district teal paint"
        baseColor: "#ff375e61"
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: fractured_concrete_edge_material
        objectName: "Fractured concrete edge"
        baseColorMap: _0_texture
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: weathered_aggregate_material
        objectName: "Weathered aggregate"
        baseColorMap: _0_texture
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        vertexColorsEnabled: true
        id: blue_grey_sediment_material
        objectName: "Blue grey sediment"
        baseColor: "#ff1f2a2c"
        roughness: 0.9399999976158142
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }

    // Nodes:
    Node {
        id: root1
        objectName: "ROOT"
        Model {
            id: sediment_bed
            objectName: "Sediment bed"
            source: "meshes/sediment_bed_mesh.mesh"
            materials: [
                blue_grey_sediment_material
            ]
        }
        Model {
            id: broken_retaining_slab_00
            objectName: "Broken retaining slab 00"
            source: "meshes/broken_retaining_slab_00_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry
            objectName: "Spalled masonry"
            source: "meshes/spalled_masonry_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_001
            objectName: "Spalled masonry.001"
            source: "meshes/spalled_masonry_001_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_002
            objectName: "Spalled masonry.002"
            source: "meshes/spalled_masonry_002_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_003
            objectName: "Spalled masonry.003"
            source: "meshes/spalled_masonry_003_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_01
            objectName: "Broken retaining slab 01"
            source: "meshes/broken_retaining_slab_01_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_004
            objectName: "Spalled masonry.004"
            source: "meshes/spalled_masonry_004_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_005
            objectName: "Spalled masonry.005"
            source: "meshes/spalled_masonry_005_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_006
            objectName: "Spalled masonry.006"
            source: "meshes/spalled_masonry_006_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_007
            objectName: "Spalled masonry.007"
            source: "meshes/spalled_masonry_007_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_02
            objectName: "Broken retaining slab 02"
            source: "meshes/broken_retaining_slab_02_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_008
            objectName: "Spalled masonry.008"
            source: "meshes/spalled_masonry_008_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_009
            objectName: "Spalled masonry.009"
            source: "meshes/spalled_masonry_009_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_010
            objectName: "Spalled masonry.010"
            source: "meshes/spalled_masonry_010_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_011
            objectName: "Spalled masonry.011"
            source: "meshes/spalled_masonry_011_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_03
            objectName: "Broken retaining slab 03"
            source: "meshes/broken_retaining_slab_03_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_012
            objectName: "Spalled masonry.012"
            source: "meshes/spalled_masonry_012_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_013
            objectName: "Spalled masonry.013"
            source: "meshes/spalled_masonry_013_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_014
            objectName: "Spalled masonry.014"
            source: "meshes/spalled_masonry_014_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_015
            objectName: "Spalled masonry.015"
            source: "meshes/spalled_masonry_015_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_04
            objectName: "Broken retaining slab 04"
            source: "meshes/broken_retaining_slab_04_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_016
            objectName: "Spalled masonry.016"
            source: "meshes/spalled_masonry_016_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_017
            objectName: "Spalled masonry.017"
            source: "meshes/spalled_masonry_017_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_018
            objectName: "Spalled masonry.018"
            source: "meshes/spalled_masonry_018_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_019
            objectName: "Spalled masonry.019"
            source: "meshes/spalled_masonry_019_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_05
            objectName: "Broken retaining slab 05"
            source: "meshes/broken_retaining_slab_05_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_020
            objectName: "Spalled masonry.020"
            source: "meshes/spalled_masonry_020_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_021
            objectName: "Spalled masonry.021"
            source: "meshes/spalled_masonry_021_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_022
            objectName: "Spalled masonry.022"
            source: "meshes/spalled_masonry_022_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_023
            objectName: "Spalled masonry.023"
            source: "meshes/spalled_masonry_023_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_06
            objectName: "Broken retaining slab 06"
            source: "meshes/broken_retaining_slab_06_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_024
            objectName: "Spalled masonry.024"
            source: "meshes/spalled_masonry_024_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_025
            objectName: "Spalled masonry.025"
            source: "meshes/spalled_masonry_025_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_026
            objectName: "Spalled masonry.026"
            source: "meshes/spalled_masonry_026_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_027
            objectName: "Spalled masonry.027"
            source: "meshes/spalled_masonry_027_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_07
            objectName: "Broken retaining slab 07"
            source: "meshes/broken_retaining_slab_07_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_028
            objectName: "Spalled masonry.028"
            source: "meshes/spalled_masonry_028_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_029
            objectName: "Spalled masonry.029"
            source: "meshes/spalled_masonry_029_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_030
            objectName: "Spalled masonry.030"
            source: "meshes/spalled_masonry_030_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_031
            objectName: "Spalled masonry.031"
            source: "meshes/spalled_masonry_031_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_08
            objectName: "Broken retaining slab 08"
            source: "meshes/broken_retaining_slab_08_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_032
            objectName: "Spalled masonry.032"
            source: "meshes/spalled_masonry_032_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_033
            objectName: "Spalled masonry.033"
            source: "meshes/spalled_masonry_033_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_034
            objectName: "Spalled masonry.034"
            source: "meshes/spalled_masonry_034_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_035
            objectName: "Spalled masonry.035"
            source: "meshes/spalled_masonry_035_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_09
            objectName: "Broken retaining slab 09"
            source: "meshes/broken_retaining_slab_09_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_036
            objectName: "Spalled masonry.036"
            source: "meshes/spalled_masonry_036_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_037
            objectName: "Spalled masonry.037"
            source: "meshes/spalled_masonry_037_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_038
            objectName: "Spalled masonry.038"
            source: "meshes/spalled_masonry_038_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_039
            objectName: "Spalled masonry.039"
            source: "meshes/spalled_masonry_039_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_10
            objectName: "Broken retaining slab 10"
            source: "meshes/broken_retaining_slab_10_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_040
            objectName: "Spalled masonry.040"
            source: "meshes/spalled_masonry_040_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_041
            objectName: "Spalled masonry.041"
            source: "meshes/spalled_masonry_041_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_042
            objectName: "Spalled masonry.042"
            source: "meshes/spalled_masonry_042_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_043
            objectName: "Spalled masonry.043"
            source: "meshes/spalled_masonry_043_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: broken_retaining_slab_11
            objectName: "Broken retaining slab 11"
            source: "meshes/broken_retaining_slab_11_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_044
            objectName: "Spalled masonry.044"
            source: "meshes/spalled_masonry_044_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_045
            objectName: "Spalled masonry.045"
            source: "meshes/spalled_masonry_045_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_046
            objectName: "Spalled masonry.046"
            source: "meshes/spalled_masonry_046_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: spalled_masonry_047
            objectName: "Spalled masonry.047"
            source: "meshes/spalled_masonry_047_mesh.mesh"
            materials: [
                weathered_aggregate_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: exposed_bent_rebar
            objectName: "Exposed bent rebar"
            source: "meshes/exposed_bent_rebar_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_001
            objectName: "Exposed bent rebar.001"
            source: "meshes/exposed_bent_rebar_001_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_002
            objectName: "Exposed bent rebar.002"
            source: "meshes/exposed_bent_rebar_002_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: slack_service_cable
            objectName: "Slack service cable"
            source: "meshes/slack_service_cable_mesh.mesh"
            materials: [
                buried_cable_jacket_material
            ]
        }
        Model {
            id: exposed_bent_rebar_003
            objectName: "Exposed bent rebar.003"
            source: "meshes/exposed_bent_rebar_003_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_004
            objectName: "Exposed bent rebar.004"
            source: "meshes/exposed_bent_rebar_004_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_005
            objectName: "Exposed bent rebar.005"
            source: "meshes/exposed_bent_rebar_005_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_006
            objectName: "Exposed bent rebar.006"
            source: "meshes/exposed_bent_rebar_006_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: slack_service_cable_001
            objectName: "Slack service cable.001"
            source: "meshes/slack_service_cable_001_mesh.mesh"
            materials: [
                buried_cable_jacket_material
            ]
        }
        Model {
            id: exposed_bent_rebar_007
            objectName: "Exposed bent rebar.007"
            source: "meshes/exposed_bent_rebar_007_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_008
            objectName: "Exposed bent rebar.008"
            source: "meshes/exposed_bent_rebar_008_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_009
            objectName: "Exposed bent rebar.009"
            source: "meshes/exposed_bent_rebar_009_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_010
            objectName: "Exposed bent rebar.010"
            source: "meshes/exposed_bent_rebar_010_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: slack_service_cable_002
            objectName: "Slack service cable.002"
            source: "meshes/slack_service_cable_002_mesh.mesh"
            materials: [
                buried_cable_jacket_material
            ]
        }
        Model {
            id: exposed_bent_rebar_011
            objectName: "Exposed bent rebar.011"
            source: "meshes/exposed_bent_rebar_011_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_012
            objectName: "Exposed bent rebar.012"
            source: "meshes/exposed_bent_rebar_012_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: slack_service_cable_003
            objectName: "Slack service cable.003"
            source: "meshes/slack_service_cable_003_mesh.mesh"
            materials: [
                buried_cable_jacket_material
            ]
        }
        Model {
            id: exposed_bent_rebar_013
            objectName: "Exposed bent rebar.013"
            source: "meshes/exposed_bent_rebar_013_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: slack_service_cable_004
            objectName: "Slack service cable.004"
            source: "meshes/slack_service_cable_004_mesh.mesh"
            materials: [
                buried_cable_jacket_material
            ]
        }
        Model {
            id: exposed_bent_rebar_014
            objectName: "Exposed bent rebar.014"
            source: "meshes/exposed_bent_rebar_014_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: exposed_bent_rebar_015
            objectName: "Exposed bent rebar.015"
            source: "meshes/exposed_bent_rebar_015_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: slack_service_cable_005
            objectName: "Slack service cable.005"
            source: "meshes/slack_service_cable_005_mesh.mesh"
            materials: [
                buried_cable_jacket_material
            ]
        }
        Model {
            id: corroded_grille_rib
            objectName: "Corroded grille rib"
            source: "meshes/corroded_grille_rib_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_001
            objectName: "Corroded grille rib.001"
            source: "meshes/corroded_grille_rib_001_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_002
            objectName: "Corroded grille rib.002"
            source: "meshes/corroded_grille_rib_002_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_003
            objectName: "Corroded grille rib.003"
            source: "meshes/corroded_grille_rib_003_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_004
            objectName: "Corroded grille rib.004"
            source: "meshes/corroded_grille_rib_004_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_005
            objectName: "Corroded grille rib.005"
            source: "meshes/corroded_grille_rib_005_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_006
            objectName: "Corroded grille rib.006"
            source: "meshes/corroded_grille_rib_006_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: grille_cross_member
            objectName: "Grille cross member"
            source: "meshes/grille_cross_member_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: grille_cross_member_001
            objectName: "Grille cross member.001"
            source: "meshes/grille_cross_member_001_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: broken_painted_service_tile
            objectName: "Broken painted service tile"
            source: "meshes/broken_painted_service_tile_mesh.mesh"
            materials: [
                faded_district_teal_paint_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: corroded_grille_rib_007
            objectName: "Corroded grille rib.007"
            source: "meshes/corroded_grille_rib_007_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_008
            objectName: "Corroded grille rib.008"
            source: "meshes/corroded_grille_rib_008_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_009
            objectName: "Corroded grille rib.009"
            source: "meshes/corroded_grille_rib_009_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_010
            objectName: "Corroded grille rib.010"
            source: "meshes/corroded_grille_rib_010_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_011
            objectName: "Corroded grille rib.011"
            source: "meshes/corroded_grille_rib_011_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_012
            objectName: "Corroded grille rib.012"
            source: "meshes/corroded_grille_rib_012_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_013
            objectName: "Corroded grille rib.013"
            source: "meshes/corroded_grille_rib_013_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: grille_cross_member_002
            objectName: "Grille cross member.002"
            source: "meshes/grille_cross_member_002_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: grille_cross_member_003
            objectName: "Grille cross member.003"
            source: "meshes/grille_cross_member_003_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: broken_painted_service_tile_001
            objectName: "Broken painted service tile.001"
            source: "meshes/broken_painted_service_tile_001_mesh.mesh"
            materials: [
                faded_district_teal_paint_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: corroded_grille_rib_014
            objectName: "Corroded grille rib.014"
            source: "meshes/corroded_grille_rib_014_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_015
            objectName: "Corroded grille rib.015"
            source: "meshes/corroded_grille_rib_015_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_016
            objectName: "Corroded grille rib.016"
            source: "meshes/corroded_grille_rib_016_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_017
            objectName: "Corroded grille rib.017"
            source: "meshes/corroded_grille_rib_017_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_018
            objectName: "Corroded grille rib.018"
            source: "meshes/corroded_grille_rib_018_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_019
            objectName: "Corroded grille rib.019"
            source: "meshes/corroded_grille_rib_019_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: corroded_grille_rib_020
            objectName: "Corroded grille rib.020"
            source: "meshes/corroded_grille_rib_020_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: grille_cross_member_004
            objectName: "Grille cross member.004"
            source: "meshes/grille_cross_member_004_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: grille_cross_member_005
            objectName: "Grille cross member.005"
            source: "meshes/grille_cross_member_005_mesh.mesh"
            materials: [
                oxidised_reinforcement_material
            ]
        }
        Model {
            id: broken_painted_service_tile_002
            objectName: "Broken painted service tile.002"
            source: "meshes/broken_painted_service_tile_002_mesh.mesh"
            materials: [
                faded_district_teal_paint_material,
                fractured_concrete_edge_material
            ]
        }
        Model {
            id: gravel_and_broken_aggregate
            objectName: "Gravel and broken aggregate"
            source: "meshes/gravel_and_broken_aggregate_mesh.mesh"
            materials: [
                wet_basalt_gravel_material
            ]
        }
        Model {
            id: broken_open_conduit
            objectName: "Broken open conduit"
            source: "meshes/broken_open_conduit_mesh.mesh"
            materials: [
                aged_ceramic_conduit_material
            ]
        }
    }

    // Animations:
}
