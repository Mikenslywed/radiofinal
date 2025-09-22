import SwiftUI

struct ContactView: View {
    @Environment(\.openURL) var openURL

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Encabezado
                VStack(spacing: 8) {
                    ZStack {
                        Circle()
                            .fill(Color.purple)
                            .frame(width: 70, height: 70)
                            .shadow(color: Color.purple.opacity(0.25), radius: 10, x: 0, y: 6)
                        Image(systemName: "envelope.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.white)
                    }

                    Text("Contact Us")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                        //.modifier(SoftGlowAnimation()) // 👈 descomenta si quieres glow suave

                    Text("We are here to listen to you")
                        .foregroundColor(Color.white.opacity(0.7))
                        .font(.subheadline)
                }
                .padding(.top, 18)

                // Sección: Información de Contacto
                VStack(alignment: .leading, spacing: 14) {
                    Text("Contact Information")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 4)

                    // Email
                    ContactRowView(
                        iconBackground: Color.purple.opacity(0.95),
                        iconSystem: "envelope.fill",
                        title: "Email",
                        value: "radiotelepotenciafm@gmail.com",
                        actionURL: URL(string: "mailto:radiotelepotenciafm@gmail.com")
                    )

                    // Teléfono
                    ContactRowView(
                        iconBackground: Color.purple.opacity(0.95),
                        iconSystem: "phone.fill",
                        title: "Teléfono",
                        value: "+1 (516) 924-5180",
                        actionURL: URL(string: "tel:+15169245180")
                    )

                    // WhatsApp
                    ContactRowView(
                        iconBackground: Color.green,
                        iconSystem: "message.fill",
                        title: "WhatsApp",
                        value: "Enviar mensaje",
                        actionURL: URL(string: "https://wa.me/15169245180")
                    )

                    // YouTube
                    ContactRowView(
                        iconBackground: Color.red,
                        iconSystem: "play.rectangle.fill",
                        title: "YouTube",
                        value: "Ir al canal",
                        actionURL: URL(string: "https://www.youtube.com/@radiotelepotenciainternational")
                    )

                    // Website
                    ContactRowView(
                        iconBackground: Color.blue,
                        iconSystem: "globe",
                        title: "Sitio Web",
                        value: "Abrir página",
                        actionURL: URL(string: "https://sites.google.com/view/radiotelepotenciafm/accueil")
                    )

                    // Facebook (vacío - muestra "Próximamente")
                    ContactRowView(
                        iconBackground: Color.gray.opacity(0.5),
                        iconSystem: "f.circle.fill",
                        title: "Facebook",
                        value: "we are working on it",
                        actionURL: nil
                    )

                    // Instagram (vacío)
                    ContactRowView(
                        iconBackground: Color.gray.opacity(0.5),
                        iconSystem: "camera.fill",
                        title: "Instagram",
                        value: "We are working on it",
                        actionURL: nil
                    )
                }
                .padding(.horizontal)
                .padding(.top, 6)

                // Horarios
                VStack(alignment: .leading, spacing: 12) {
                    Text("Opening Hours")
                        .font(.headline)
                        .foregroundColor(.white)

                    HStack {
                        Text("Monday to Friday:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text("8:00 AM - 6:00 PM")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                    }

                    HStack {
                        Text("Saturday:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text("Cerrado")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                    }

                    HStack {
                        Text("Sunday:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text("8:00 AM - 6:00 PM")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                    }
                }
                .padding()
                .background(Color.black.opacity(0.15))
                .cornerRadius(12)
                .padding(.horizontal)

                // Mensaje final con glow animado
                VStack {
                    Text("We look forward to hearing from you soon!")
                        .font(.headline)
                        .foregroundColor(Color.purple)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                        .background(Color.purple.opacity(0.12))
                        .cornerRadius(12)
                        .padding(.horizontal)
                        .padding(.bottom, 30)
                        .shadow(color: Color.purple.opacity(0.6), radius: 10, x: 0, y: 0) // glow inicial
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.purple.opacity(0.5), lineWidth: 1)
                        )
                        .modifier(GlowAnimation()) // 👈 animación aquí
                }
            }
            .padding(.top, 6)
        }
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(.sRGB, red: 9/255, green: 18/255, blue: 30/255, opacity: 1),
                    Color(.sRGB, red: 21/255, green: 25/255, blue: 40/255, opacity: 1)
                ]),
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}

// Reusable row view
struct ContactRowView: View {
    @Environment(\.openURL) var openURL

    var iconBackground: Color
    var iconSystem: String
    var title: String
    var value: String
    var actionURL: URL?

    var body: some View {
        Group {
            if let url = actionURL {
                Button {
                    openURL(url)
                } label: {
                    rowContent
                }
                .buttonStyle(PlainButtonStyle())
            } else {
                rowContent
            }
        }
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.02))
        .cornerRadius(14)
    }

    private var rowContent: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(iconBackground)
                    .frame(width: 52, height: 52)
                Image(systemName: iconSystem)
                    .foregroundColor(.white)
                    .font(.system(size: 22))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)
                Text(value)
                    .font(.headline)
                    .foregroundColor(.white)
                    .lineLimit(2)
            }
            Spacer()
            if actionURL != nil {
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
        }
        .padding()
    }
}

// Animación glow fuerte (para mensaje final)
struct GlowAnimation: ViewModifier {
    @State private var glow = false
    
    func body(content: Content) -> some View {
        content
            .shadow(color: Color.purple.opacity(glow ? 0.9 : 0.3), radius: glow ? 20 : 5)
            .scaleEffect(glow ? 1.08 : 1.0)
            .animation(
                Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true),
                value: glow
            )
            .onAppear { glow = true }
    }
}

// Animación glow suave (para títulos, opcional)
struct SoftGlowAnimation: ViewModifier {
    @State private var glow = false
    
    func body(content: Content) -> some View {
        content
            .shadow(color: Color.purple.opacity(glow ? 0.5 : 0.2), radius: glow ? 12 : 3)
            .animation(
                Animation.easeInOut(duration: 2).repeatForever(autoreverses: true),
                value: glow
            )
            .onAppear { glow = true }
    }
}

#Preview {
    ContactView()
}

