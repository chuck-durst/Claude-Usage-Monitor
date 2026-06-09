import SwiftUI

struct TipRowView: View {
    let tip: UsageData.UsageTip

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: tip.icon)
                    .foregroundColor(.orange)
                    .font(.system(size: 11))
                    .padding(.top, 1)
                Text(tip.message)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer()
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(Color.orange.opacity(0.07))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.orange.opacity(0.20), lineWidth: 1)
        )
        .cornerRadius(8)
    }
}
