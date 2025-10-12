import SwiftUI

struct BackButton: View {
    var text = "Cancel"
    let onTap: () -> Void
    @State private var isRed = true
    
    var body: some View {
        Button(action: {
            /// Flash gray for feedback, then back to red
            isRed = false
            Timer.scheduledTimer(withTimeInterval: 0, repeats: false) { _ in
                isRed = true
            }
            onTap()
        }) {
            HStack {
                Spacer()
                Text(text)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                Spacer()
            }
            .frame(maxWidth: .infinity, minHeight: 50) /// full width like AccountScreen buttons
            .background(isRed ? Color.red : Color.gray)
            .cornerRadius(8)
            .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
        }
        /// The color flashing to make button press visual.
        .animation(.linear(duration: isRed ? 0.2 : 0), value: isRed)
    }
}

#Preview {
    BackButton(onTap: {})
}
