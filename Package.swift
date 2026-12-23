// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "SwiftUIGallery", platforms: [.macOS(.v14), .iOS(.v17)],
    products: [.library(name: "StudioKit", targets: ["StudioKit"]), .executable(name: "Gallery", targets: ["Gallery"])],
    targets: [.target(name: "StudioKit"), .executableTarget(name: "Gallery", dependencies: ["StudioKit"]),
              .testTarget(name: "StudioKitTests", dependencies: ["StudioKit"])])
