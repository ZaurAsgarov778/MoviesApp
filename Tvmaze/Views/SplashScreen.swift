//
//  SplashScreen.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import SwiftUI

struct SplashScreen: View {
    @State private var isActive: Bool = false
    
    var body: some View {
        NavigationStack {
            if isActive {
                MainScreen()
            }else{
                VStack(spacing: 35){
                    Image(systemName: "camera.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.white)
                    Text("Filmler")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.red)
                .onAppear{
                    print("Splash Acildi")
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        isActive = true
                    }
                }
            }
        }
    }
}
