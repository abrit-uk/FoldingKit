import SwiftUI

public struct FeedbackSectionView: View {
    let alignment: HorizontalAlignment

    public init(alignment: HorizontalAlignment = .leading) {
        self.alignment = alignment
    }

    public var body: some View {
        VStack(alignment: alignment, spacing: 8) {
            Link("Report an Issue", destination: URL(string: "https://folding-sky.com/support")!)
                .foregroundColor(.blue)

            Link("Email Support", destination: URL(string: "mailto:caldron.mounts-4s@icloud.com")!)
                .foregroundColor(.blue)
        }
    }
}
