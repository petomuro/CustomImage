import SwiftUI
import Testing
@testable import CustomImage

@Suite struct RenderingModeTests {
    @Test func colorProducesTintedTemplate() {
        guard case let .template(color) = CustomImageRenderingMode(color: .red) else {
            Issue.record("Expected .template")
            return
        }

        #expect(color == .red)
    }

    @Test func missingColorProducesOriginal() {
        guard case .original = CustomImageRenderingMode(color: nil) else {
            Issue.record("Expected .original")
            return
        }
    }
}

@MainActor
@Suite struct ViewBuildingTests {
    @Test func buildsViewForEveryCase() {
        let images: [CustomImage] = [
            .app(image: Image(systemName: "star"), color: nil),
            .app(image: Image(systemName: "star"), color: .yellow),
            .remote(url: URL(string: "https://example.invalid/image.png"), placeholder: Image(systemName: "photo")),
            .remote(url: nil, placeholder: nil, placeholderColor: .gray),
            .remoteIncludingRemotePlaceholder(
                url: nil,
                placeholderUrl: URL(string: "https://example.invalid/placeholder.png"),
                placeholder: Image(systemName: "photo")
            )
        ]

        for image in images {
            _ = AnyView(image.view())
            _ = AnyView(image.view(isResizable: false, mode: .template(color: .blue)))
        }
    }
}
