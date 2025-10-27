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

#Preview("Logo - Light Mode") {
    AdaptiveLogoView(height: 80)
        .preferredColorScheme(.light)
        .padding()
}

#Preview("Logo - Dark Mode") {
    AdaptiveLogoView(height: 80)
        .preferredColorScheme(.dark)
        .padding()
        .background(Color.black)
}
