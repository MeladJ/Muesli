# MuesliApp

A native macOS application built with Swift and SwiftUI.

## Overview

MuesliApp is a modern macOS application that demonstrates best practices for building native Mac apps using Swift 5.9+ and SwiftUI. The app features a clean, native macOS interface with a sidebar navigation, content views, and settings management.

## Features

- 🎨 Native macOS design with SwiftUI
- 📱 Responsive layout with split view navigation
- 🌓 Dark mode support
- ⚙️ Settings management with UserDefaults
- 🔍 Integrated search functionality
- 📦 Swift Package Manager for dependency management

## Requirements

- macOS 13.0 (Ventura) or later
- Xcode 15.0 or later
- Swift 5.9 or later

## Getting Started

### Using Xcode

1. Clone the repository:
   ```bash
   git clone [your-repo-url]
   cd MuesliApp
   ```

2. Open the project in Xcode:
   ```bash
   open Package.swift
   ```
   
   Or double-click on `Package.swift` in Finder.

3. Wait for Xcode to resolve package dependencies.

4. Select the "MuesliApp" scheme and your target Mac from the toolbar.

5. Press `⌘R` to build and run the application.

### Using Command Line

1. Clone the repository:
   ```bash
   git clone [your-repo-url]
   cd MuesliApp
   ```

2. Build the project:
   ```bash
   swift build
   ```

3. Run the application:
   ```bash
   swift run
   ```

### Running Tests

To run the test suite:

```bash
swift test
```

Or in Xcode, press `⌘U`.

## Project Structure

```
MuesliApp/
├── Package.swift           # Swift Package Manager configuration
├── Sources/
│   └── MuesliApp/
│       ├── MuesliApp.swift # Main app entry point
│       └── ContentView.swift # Main UI view
├── Tests/
│   └── MuesliAppTests/    # Unit tests
├── README.md
└── .gitignore
```

## Architecture

The app follows SwiftUI's declarative paradigm:

- **MuesliApp.swift**: The main app structure using the `@main` attribute
- **ContentView.swift**: The primary view containing navigation and content
- **Views**: Modular views for different sections (Home, Documents, Settings)

## Customization

### Adding New Views

1. Create a new Swift file in `Sources/MuesliApp/`
2. Define your view structure:
   ```swift
   struct MyNewView: View {
       var body: some View {
           // Your view content
       }
   }
   ```
3. Add navigation to your view in `ContentView.swift`

### Adding Dependencies

Add dependencies to `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/example/package", from: "1.0.0")
]
```

Then add to your target:

```swift
.executableTarget(
    name: "MuesliApp",
    dependencies: [
        .product(name: "PackageName", package: "package")
    ]
)
```

## Building for Distribution

### Debug Build

```bash
swift build -c debug
```

### Release Build

```bash
swift build -c release
```

The built executable will be in `.build/release/MuesliApp`.

### Creating an App Bundle

For distribution, you'll need to create a proper `.app` bundle. This can be done through Xcode:

1. Open the project in Xcode
2. Select Product → Archive
3. Follow the distribution wizard

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is available under the MIT License. See the LICENSE file for more info.

## Acknowledgments

- Built with Swift and SwiftUI
- Uses Swift Package Manager for dependency management
