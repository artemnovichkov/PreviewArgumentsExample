import SwiftUI

// Before Xcode 27, each item often needed its own preview declaration.
#Preview("Waiting", traits: .sizeThatFitsLayout) {
    DownloadCard(item: DownloadItem.previewItems[0])
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}

#Preview("Downloading 42%", traits: .sizeThatFitsLayout) {
    DownloadCard(item: DownloadItem.previewItems[1])
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}

#Preview("Downloading 98%", traits: .sizeThatFitsLayout) {
    DownloadCard(item: DownloadItem.previewItems[2])
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}

#Preview("Completed", traits: .sizeThatFitsLayout) {
    DownloadCard(item: DownloadItem.previewItems[3])
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}

#Preview("Failed", traits: .sizeThatFitsLayout) {
    DownloadCard(item: DownloadItem.previewItems[4])
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}
