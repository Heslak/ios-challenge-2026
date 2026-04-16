import ProjectDescription

let project = Project(
    name: "ApplaudoChallenge",
    targets: [
        .target(
            name: "ApplaudoChallenge",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.ApplaudoChallenge",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            buildableFolders: [
                "ApplaudoChallenge/Sources",
                "ApplaudoChallenge/Resources",
            ],
            dependencies: [
                .target(name: "NetworkLayer"),
                .target(name: "LocalDataLayer"),
            ]
        ),
        .target(
            name: "ApplaudoChallengeTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.ApplaudoChallengeTests",
            infoPlist: .default,
            buildableFolders: [
                "ApplaudoChallenge/Tests"
            ],
            dependencies: [.target(name: "ApplaudoChallenge")]
        ),
        .target(
            name: "NetworkLayer",
            destinations: .iOS,
            product: .staticFramework,
            bundleId: "dev.tuist.NetworkLayer",
            infoPlist: .default,
            buildableFolders: [
                "modules/NetworkLayer/Sources",
            ],
            dependencies: [
                .external(name: "Moya"),
            ]
        ),
        .target(
            name: "NetworkLayerTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.NetworkLayerTests",
            infoPlist: .default,
            buildableFolders: [
                "modules/NetworkLayer/NetworkLayerTest",
            ],
            dependencies: [.target(name: "NetworkLayer")]
        ),
        .target(
            name: "LocalDataLayer",
            destinations: .iOS,
            product: .staticFramework,
            bundleId: "dev.tuist.LocalDataLayer",
            infoPlist: .default,
            buildableFolders: [
                "modules/LocalDataLayer/Sources",
            ],
            dependencies: [
                .target(name: "NetworkLayer"),
            ]
        ),
        .target(
            name: "LocalDataLayerTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.LocalDataLayerTests",
            infoPlist: .default,
            buildableFolders: [
                "modules/LocalDataLayer/LocalDataLayerTest",
            ],
            dependencies: [.target(name: "LocalDataLayer")]
        ),
    ]
)
