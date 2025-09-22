import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 40) {
                
                // --- FRANCÉS 🇫🇷 ---
                VStack(spacing: 16) {
                    Text("🇫🇷 Français")
                        .font(.title)
                        .bold()
                        .multilineTextAlignment(.center)
                    
                    Group {
                        Text("**Qui sommes-nous ?**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Radio Tele Potencia International est une station de radio en ligne basée à Santiago de los Caballeros qui partage le message des Trois Anges, en mettant en avant la foi chrétienne. Elle propose des programmes bibliques, des prédications, de la musique chrétienne et des messages inspirants.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("**Notre Mission**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Notre mission, enracinée dans la foi chrétienne, est de propager la Parole de Dieu dans le monde entier, en diffusant un message d’amour, d’espérance et de salut. Nous cherchons à édifier, inspirer et éduquer nos auditeurs à travers une programmation spirituelle et éducative.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("**Notre Vision**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Nous aspirons à devenir un phare mondial de la foi chrétienne, offrant des enseignements bibliques profonds, de la musique inspirante et des programmes éducatifs. Nous voulons toucher des millions de vies, favoriser l’unité, la prière et la communion fraternelle.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }
                
                // --- INGLÉS 🇬🇧 ---
                VStack(spacing: 16) {
                    Text("🇬🇧 English")
                        .font(.title)
                        .bold()
                        .multilineTextAlignment(.center)
                    
                    Group {
                        Text("**Who We Are**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Radio Tele Potencia International is an online radio station based in Santiago de los Caballeros that shares the Three Angels’ message, highlighting the Christian faith. We broadcast biblical teachings, sermons, inspiring messages, and Christian music.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("**Our Mission**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Our mission, rooted in the Christian faith, is to spread the Word of God throughout the world, delivering a message of love, hope, and salvation. We are committed to inspiring, educating, and spiritually uplifting our listeners.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("**Our Vision**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("We aim to become a global beacon of Christian faith, known for quality, impact, and diversity. Our vision is to inspire spiritual growth, unity, and fellowship by reaching millions of people with biblical teachings, uplifting music, and Christian education.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }
                
                // --- ESPAÑOL 🇪🇸 ---
                VStack(spacing: 16) {
                    Text("🇪🇸 Español")
                        .font(.title)
                        .bold()
                        .multilineTextAlignment(.center)
                    
                    Group {
                        Text("**Quiénes Somos**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Radio Tele Potencia International es una emisora en línea con sede en Santiago de los Caballeros que comparte el mensaje de los Tres Ángeles, resaltando la fe cristiana. Transmitimos enseñanzas bíblicas, prédicas, música cristiana y mensajes inspiradores.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("**Nuestra Misión**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Nuestra misión, arraigada en la fe cristiana, es proclamar la Palabra de Dios en todo el mundo, transmitiendo un mensaje de amor, esperanza y salvación. Nos esforzamos en inspirar, educar y fortalecer espiritualmente a nuestros oyentes.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("**Nuestra Visión**")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Text("Queremos ser un faro mundial de la fe cristiana, reconocido por la calidad y el impacto de nuestra programación. Buscamos inspirar el crecimiento espiritual, la unidad y la fraternidad a través de enseñanzas bíblicas, música cristiana y programas educativos.")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }
                
                // Footer
                Text("© 2025 Radio Tele Potencia International")
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .padding(.top, 20)
            }
            .padding(.vertical, 20)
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
        .foregroundColor(.white)
    }
}

#Preview {
    AboutView()
}

