import SwiftUI

struct CustomTabBar: View {

    @Binding var activeTab: AppTab

    // Detents are iOS 16+
    @Binding var currentDetent: PresentationDetent

    var isiOS26: Bool {
        if #available(iOS 26.0, *) {
            return true
        }
        return false
    }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases, id: \.rawValue) { tab in
                VStack(spacing: 6) {
                    Image(systemName: tab.symbolImage)
                        .font(.title3)
                        .symbolVariant(.fill)

                    Text(tab.rawValue)
                        .font(.caption2)
                        .fontWeight(.semibold)
                }
                .foregroundStyle(
                    activeTab == tab ? Color.primary : Color.gray
                )
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
                .onTapGesture {
                    activeTab = tab

                    // iOS 16+ safe
                    if currentDetent == .fraction(0.25) {
                        withAnimation(.spring()) {
                            currentDetent = .medium
                        }
                    }
                }
            }
        }
        .padding(.horizontal, isiOS26 ? 10 : 16)
        .padding(.top, 15)
        .padding(.bottom, isiOS26 ? 12 : 6)
//        .background(.ultraThinMaterial)
        .overlay(alignment: .top) {
            if !isiOS26 {
//                Divider()
                
            }
        }
    }
}


