//
//  ContentView.swift
//  Diwali Animation 2025
//
//  Created by Sainath bamen on 21/10/25.
//

import SwiftUI
import Lottie

struct LottieView: UIViewRepresentable {
    var fileName: String

    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        
        let animationView = LottieAnimationView(name: fileName)
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        animationView.play()
        animationView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(animationView)
        NSLayoutConstraint.activate([
            animationView.heightAnchor.constraint(equalTo: view.heightAnchor),
            animationView.widthAnchor.constraint(equalTo: view.widthAnchor)
        ])
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
}

struct ContentView: View {
    var body: some View {
        ZStack {
            LottieView(fileName: "Season Fireworks")
                .frame(width: 500, height: 500)
            
            Text("🎆 Happy Diwali 🎆")
                .font(.largeTitle)
                .fontWeight(.bold)
                .shadow(radius: 3)
                .foregroundStyle(
                    LinearGradient(
                        colors: [.red, .orange, .yellow],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
    }
}
