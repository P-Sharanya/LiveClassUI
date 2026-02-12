//
//  ContentView.swift
//  LiveClassView
//
//  Created by next on 12/02/26.
//

import SwiftUI

struct LiveSessionCardView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .center) {
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    HStack(spacing: 6) {
                        Text("Live Now")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(Color(hex: "#FFFFFF"))
                        Image("Group 89927")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 10, height: 10)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .background(Color(hex: "#EF4949"))
                    .cornerRadius(18)
                    
                    
                    HStack(spacing: 8) {
                        
                        Image("Path 3")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 12, height: 12)
                        
                        Text("9:00 AM - 10:30 AM")
                            .font(.system(size: 10, weight: .regular))
                            .foregroundColor(Color(hex: "#55667E"))
                        
                        Image(systemName: "person.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 12, height: 12)
                            .foregroundColor(Color(hex: "#55667E"))
                        
                        Text("Naveen Kumar Poolambeti")
                            .font(.system(size: 10, weight: .regular)).lineLimit(1)
                            .foregroundColor(Color(hex: "#55667E"))
                    }
                }
                Spacer()
                
                Button(action: {}) {
                    Text("Join Now")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(hex: "#FFFFFF"))
                        .frame(width: 90, height: 36)
                        .background(Color(hex: "#30558E"))
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .stroke(Color(hex: "#1C456752").opacity(0.5), lineWidth: 0.5)
                        )
                        .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 5)
                }
                .padding(.top, 23)
            }
            Text("International Source of authority")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(hex: "#000000"))
                .padding(.top, 8)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#FFD192"),
                        Color(hex: "#FFF9F0"),
                        Color(hex: "#FFFFFF")
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                )
        .overlay(
                RoundedCorner(radius: 16, corners: [.topLeft, .topRight])
                    .stroke(Color(hex: "E2A654"), lineWidth: 1)

        )
        .cornerRadius(16, corners: [.topLeft, .topRight])
    }
}
extension Color {

    init(hex: String, opacity: Double = 1.0) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r, g, b: UInt64

        switch hex.count {
        case 6: // RGB (24-bit)
            (r, g, b) = (
                (int >> 16) & 0xFF,
                (int >> 8) & 0xFF,
                int & 0xFF
            )
        default:
            (r, g, b) = (0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: opacity
        )
    }
}
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(
            RoundedCorner(radius: radius, corners: corners)
        )
    }
}
struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
struct LiveSessionCardView_Previews: PreviewProvider {
    static var previews: some View {
        LiveSessionCardView()
    }
}

