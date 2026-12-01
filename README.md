# 📄 CustomImage

## 🔍 Overview

`CustomImage` is a versatile SwiftUI abstraction that unifies static and remote image rendering into a single interface. It supports image tinting, custom placeholders, and fallback options — and leverages [CachedAsyncImage](https://github.com/petomuro/CachedAsyncImage) for efficient remote image handling with memory and disk caching.

## 📋 Requirements

- iOS 15+
- Swift 6.1+ (Xcode 16.3+)

## 📦 Installation

### Xcode

1. **File → Add Package Dependencies…**
2. Enter `https://github.com/petomuro/CustomImage`
3. Choose **Up to Next Major Version** from `1.0.0`

### Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/petomuro/CustomImage", from: "1.0.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: ["CustomImage"]
    )
]
```

[CachedAsyncImage](https://github.com/petomuro/CachedAsyncImage) is resolved automatically as a dependency.

## 🚀 Quick Start

```swift
import CustomImage
import SwiftUI

struct AvatarView: View {
    let url: URL?

    var body: some View {
        CustomImage.remote(
            url: url,
            placeholder: Image(systemName: "person.crop.circle"),
            placeholderColor: .gray
        )
        .view()
        .scaledToFill()
        .frame(width: 48, height: 48)
        .clipShape(Circle())
    }
}
```

## 🧱 Enum Definition

```swift
public enum CustomImage {
    case app(image: Image, color: Color?)
    case remote(url: URL?, imageColor: Color? = nil, placeholder: Image?, placeholderColor: Color? = nil)
    case remoteIncludingRemotePlaceholder(
        url: URL?,
        imageColor: Color? = nil,
        placeholderUrl: URL?,
        placeholder: Image?,
        placeholderColor: Color? = nil
    )
}
```

## 🎨 Rendering Modes

```swift
public enum CustomImageRenderingMode {
    case original
    case template(color: Color? = nil)
}
```

- `.original` - renders the image as-is.
- `.template` - renders image as template with optional color tint.

## 🧩 View Builder API

```swift
func view(isResizable: Bool = true, mode: CustomImageRenderingMode = .original) -> some View
```

- Returns a SwiftUI View representation of the image.
- Automatically handles caching, placeholders, and rendering mode.
- Behavior adapts based on the enum case and image availability.

## ✅ Recommended Usage

Use `CustomImage` when rendering remote images (`.remote`, `.remoteIncludingRemotePlaceholder`), where it handles loading, caching, and fallback logic for you.

It also works well as the image type of your own reusable components, so a component can accept both local and remote images through one parameter:

```swift
struct IconButton: View {
    let icon: CustomImage
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            icon.view()
                .scaledToFit()
                .frame(width: 24, height: 24)
        }
    }
}

IconButton(icon: .app(image: Image(systemName: "star.fill"), color: .yellow)) { }
IconButton(icon: .remote(url: iconURL, placeholder: Image(systemName: "photo"))) { }
```

### ❌ Avoid using it for simple static images outside components

```swift
// Overkill:
CustomImage.app(image: Image("logo"), color: .accentColor)
    .view()
    .scaledToFit()
    .frame(width: 24, height: 24)

// Prefer:
Image("logo")
    .renderingMode(.template)
    .resizable()
    .scaledToFit()
    .frame(width: 24, height: 24)
    .foregroundColor(.accentColor)
```

## 🧠 Remote Handling Logic

When `.remote` or `.remoteIncludingRemotePlaceholder` is used, `CachedAsyncImage` handles loading, caching, and fallback logic.

If the main URL is missing or fails, fallback images (local or remote) are rendered.

Supports recursive placeholder fallback with nested `CachedAsyncImage` usage.

## 💡 Usage Examples

### Remote Image with Local Placeholder

```swift
CustomImage.remote(
    url: URL(string: "https://example.com/image.png"),
    imageColor: .blue,
    placeholder: Image(systemName: "photo"),
    placeholderColor: .gray
).view()
```

### Remote Image with Remote Placeholder

```swift
CustomImage.remoteIncludingRemotePlaceholder(
    url: URL(string: "https://example.com/image.png"),
    imageColor: .blue,
    placeholderUrl: URL(string: "https://example.com/placeholder.png"),
    placeholder: nil,
    placeholderColor: .gray
).view()
```

### Tinted Template Image

```swift
CustomImage.app(image: Image(systemName: "heart.fill"), color: nil)
    .view(mode: .template(color: .red))
```

## ⚙️ Dependencies

- 🔄 Uses `CachedAsyncImage` under the hood for all remote image handling
- 🧱 Relies on SwiftUI's `Image`, `Color`, and view builder APIs

## 🔗 Related Documentation

See also: [CachedAsyncImage](https://github.com/petomuro/CachedAsyncImage)

## 📄 License

MIT. See [LICENSE](LICENSE).
