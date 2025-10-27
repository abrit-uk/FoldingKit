import SwiftUI

public struct AdaptiveLogoView: View {
    let height: CGFloat
    @Environment(\.colorScheme) private var colorScheme

    public init(height: CGFloat) {
        self.height = height
    }

    private var imageName: String {
        colorScheme == .dark ? "AppLogoDark" : "AppLogoLight"
    }

    public var body: some View {
        Image(imageName)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(height: height)
    }
}
