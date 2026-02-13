import SwiftUI

struct LoadTasksBanner: View {
    let remainingTaskCount: Int
    let onLoadTasks: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Image(systemName: "checkmark.circle.fill")
                    .font(.title2)
                    .foregroundColor(.green)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Great job!")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    if remainingTaskCount > 0 {
                        Text("\(remainingTaskCount) task\(remainingTaskCount == 1 ? "" : "s") waiting")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    } else {
                        Text("All tasks completed!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                if remainingTaskCount > 0 {
                    Button(action: onLoadTasks) {
                        HStack(spacing: 6) {
                            Image(systemName: "arrow.clockwise")
                            Text("Load Next")
                        }
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .cornerRadius(20)
                    }
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -2)
        )
        .padding(.horizontal, Theme.Spacing.md)
    }
}

#Preview {
    VStack {
        Spacer()
        LoadTasksBanner(remainingTaskCount: 7, onLoadTasks: {})
    }
    .background(Color.gray.opacity(0.1))
}
