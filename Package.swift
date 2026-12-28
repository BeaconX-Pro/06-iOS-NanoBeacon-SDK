// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKNanoBeacon",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "MKNanoBeacon",
            targets: ["MKNanoBeacon"]
        ),
        .library(
            name: "MKNanoBeaconSDK",
            targets: ["MKNanoBeaconSDK"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.21"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.14"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBeaconXCustomUI.git", from: "1.0.13"),
    ],
    targets: [
        .target(
            name: "MKNanoBeacon",
            dependencies: [
                "MKNanoBeaconSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                "MKBeaconXCustomUI",
            ],
            path: "MKNanoBeacon",
            sources: ["Classes/Functions", "Classes/Target"],
            resources: [.process("Assets")],
            cSettings: [
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/AboutPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Adopter"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        ),
        .target(
            name: "MKNanoBeaconSDK",
            dependencies: [
                "MKBaseBleModule"
            ],
            path: "MKNanoBeacon",
            sources: ["Classes/SDK"],
            publicHeadersPath: "Classes/SDK",
            cSettings: [
                .headerSearchPath("Classes/SDK"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
