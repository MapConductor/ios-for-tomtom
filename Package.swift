// swift-tools-version: 5.9
import Foundation
import PackageDescription

let frameworkLibraryType: Product.Library.LibraryType? =
    ProcessInfo.processInfo.environment["MAPCONDUCTOR_BUILD_XCFRAMEWORK"] == "1" ? .dynamic : nil
let usingLocalCore = FileManager.default.fileExists(atPath: "../ios-sdk-core/Package.swift")
let coreDependency: Package.Dependency = usingLocalCore
    ? .package(path: "../ios-sdk-core")
    : .package(url: "https://github.com/MapConductor/ios-sdk-core", from: "1.5.0")

// TomTom Orbis Maps SDK, from TomTom's own Swift package. It declares every module as a
// binaryTarget on TomTom's SPM artifactory (with checksums) together with the dependency
// closure, so nothing has to be fetched by hand. TomTom recommends an exact version.
//
// CocoaPods is a separate path: podspecs/ stays on 0.75.5, the last version TomTom
// published to its CocoaPods artifactory.
let tomtomVersion: Version = "0.76.2"

let package = Package(
    name: "ios-for-tomtom",
    platforms: [
        .iOS(.v16),
    ],
    products: [
        .library(
            name: "MapConductorForTomTom",
            type: frameworkLibraryType,
            targets: ["MapConductorForTomTom"]
        ),
    ],
    dependencies: [
        coreDependency,
        .package(url: "https://github.com/tomtom-international/tomtom-sdk-spm-core", exact: tomtomVersion),
    ],
    targets: [
        .target(
            name: "MapConductorForTomTom",
            dependencies: [
                .product(name: "MapConductorCore", package: "ios-sdk-core"),
                .product(name: "TomTomSDKMapDisplay", package: "tomtom-sdk-spm-core"),
            ]
        ),
        .testTarget(
            name: "MapConductorForTomTomTests",
            dependencies: ["MapConductorForTomTom"]
        ),
    ]
)
