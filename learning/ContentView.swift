import SwiftUI

struct ContentView: View {
    @State private var display = "0"
    @State private var op: String? = nil
    @State private var stored = 0.0
    
    private func tapDigit(_ digit: String) {
        if digit == "." && display.contains(".") { return }

        if display == "0" {
            display = (digit == ".") ? "0." : digit
        } else {
            display += digit
        }
    }
    
    private func format(_ x: Double) -> String {
        if x.rounded() == x {
            return String(Int(x))
        } else {
            return String(x)
        }
    }
    
    private func clear() {
        display = "0"
    }
    
    private func plus() {
        stored = Double(display) ?? 0
        op = "+"
        display = "0"
    }

    private func equals() {
        guard op == "+" else { return }
        let right = Double(display) ?? 0
        let result = stored + right
        display = format(result)
        op = nil
    }
    var body: some View {
        VStack(spacing: 12) {
            Text(display)
            
            
            
            
                .font(.system(size: 48, weight: .semibold, design: .rounded))
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal, 16)

            VStack(spacing: 10) {
                HStack(spacing: 10) {
                    Button("7") { tapDigit("7") }
                    Button("8") { tapDigit("8") }
                    Button("9") { tapDigit("9") }
                }

                HStack(spacing: 10) {
                    Button("4") { tapDigit("4") }
                    Button("5") { tapDigit("5") }
                    Button("6") { tapDigit("6") }
                }

                HStack(spacing: 10) {
                    Button("1") { tapDigit("1") }
                    Button("2") { tapDigit("2") }
                    Button("3") { tapDigit("3") }
                }

                HStack(spacing: 10) {
                    Button("C") { clear() }
                    Button("0") { tapDigit("0") }
                    Button(".") { tapDigit(".") }
                }
                
                HStack(spacing: 10) {
                    Button("+") { plus() }
                    Button("=") { equals() }
                }
            }
            
        }
        .buttonStyle(.borderedProminent)
        .font(.system(size: 22, weight: .semibold))
        .padding(16)
        .frame(minWidth: 360, minHeight: 520)
        .padding()
    }
}

#Preview {
    ContentView()
}
