import SwiftUI

enum DownloadState {
    case waiting
    case downloading(progress: Double)
    case completed
    case failed(message: String)
}

struct DownloadItem {
    let fileName: String
    let fileSize: String
    let state: DownloadState
}

extension DownloadItem {
    static let previewItems: [Self] = [
        .init(
            fileName: "WWDC sessions.zip",
            fileSize: "2.4 GB",
            state: .waiting
        ),
        .init(
            fileName: "WWDC sessions.zip",
            fileSize: "2.4 GB",
            state: .downloading(progress: 0.42)
        ),
        .init(
            fileName: "WWDC sessions.zip",
            fileSize: "2.4 GB",
            state: .downloading(progress: 0.98)
        ),
        .init(
            fileName: "WWDC sessions.zip",
            fileSize: "2.4 GB",
            state: .completed
        ),
        .init(
            fileName: "WWDC sessions.zip",
            fileSize: "2.4 GB",
            state: .failed(message: "The connection was lost.")
        ),
    ]
}

extension DownloadItem: CustomStringConvertible {
    var description: String {
        switch state {
        case .waiting:
            "Waiting"
        case let .downloading(progress):
            "Downloading \(progress.formatted(.percent.precision(.fractionLength(0))))"
        case .completed:
            "Completed"
        case .failed:
            "Failed"
        }
    }
}

struct DownloadCard: View {
    let item: DownloadItem

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: iconName)
                .font(.title2)
                .foregroundStyle(iconColor)
                .frame(width: 40, height: 40)
                .background(iconColor.opacity(0.12), in: .rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 8) {
                Text(item.fileName)
                    .font(.headline)
                    .lineLimit(2)

                Text(item.fileSize)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                statusView
            }

            Spacer(minLength: 0)
        }
        .padding()
        .frame(maxWidth: 360, alignment: .leading)
        .background(.background, in: .rect(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(.separator.opacity(0.5), lineWidth: 1)
        }
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var statusView: some View {
        switch item.state {
        case .waiting:
            Label("Waiting to download", systemImage: "clock")
                .foregroundStyle(.secondary)
        case let .downloading(progress):
            VStack(alignment: .leading, spacing: 5) {
                ProgressView(value: progress)
                    .tint(.blue)

                Text("Downloading \(progress, format: .percent.precision(.fractionLength(0)))")
                    .foregroundStyle(.secondary)
            }
        case .completed:
            Label("Ready to open", systemImage: "checkmark.circle.fill")
                .foregroundStyle(.green)
        case let .failed(message):
            Label(message, systemImage: "exclamationmark.triangle.fill")
                .foregroundStyle(.red)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var iconName: String {
        switch item.state {
        case .waiting, .downloading:
            "arrow.down.circle.fill"
        case .completed:
            "checkmark.circle.fill"
        case .failed:
            "exclamationmark.triangle.fill"
        }
    }

    private var iconColor: Color {
        switch item.state {
        case .waiting:
            .secondary
        case .downloading:
            .blue
        case .completed:
            .green
        case .failed:
            .red
        }
    }
}

@available(iOS 26.0, *)
#Preview(
    "Download states",
    traits: .sizeThatFitsLayout,
    arguments: DownloadItem.previewItems
) { item in
    DownloadCard(item: item)
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}
