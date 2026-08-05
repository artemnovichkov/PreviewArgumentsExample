import SwiftUI

struct ContentView: View {
    @State private var selectedIndex = 0

    private var item: DownloadItem {
        DownloadItem.previewItems[selectedIndex]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                DownloadCard(item: item)

                HStack {
                    Button("Previous", systemImage: "chevron.left") {
                        selectedIndex = max(selectedIndex - 1, 0)
                    }
                    .disabled(selectedIndex == 0)

                    Spacer()

                    Text(
                        "State \(selectedIndex + 1) of "
                            + "\(DownloadItem.previewItems.count)"
                    )
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Spacer()

                    Button("Next", systemImage: "chevron.right") {
                        selectedIndex = min(
                            selectedIndex + 1,
                            DownloadItem.previewItems.count - 1
                        )
                    }
                    .disabled(
                        selectedIndex == DownloadItem.previewItems.count - 1
                    )
                    .labelStyle(.iconOnly)
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .frame(maxHeight: .infinity, alignment: .top)
            .navigationTitle("Download states")
        }
    }
}

#Preview {
    ContentView()
}
