//
//  FishTankView.swift
//  Fish_Aquarium
//
//  Created by Tanmay Gandhi on 15/12/25.
//

import SwiftUI

struct FishTankView: View {
    @StateObject private var fishViewModel = FishViewModel()
    
    var body: some View {
            
        NavigationView {
            ZStack {
                
//                Image("sea_wallpaper")
//                    .resizable()
//                    .scaledToFill()
//                    .ignoresSafeArea()

                GeometryReader { geo in
                    
                    VStack(alignment: .center,spacing: 16) {

                        Image("Tank2")
                            .resizable()
                            .scaledToFit()
                            .overlay {
                                ForEach(fishViewModel.fishList) { fish in
                                    if fish.id > 22 {
                                        Image("neon-tetra")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(
                                                width: geo.size.width * 0.3,
                                                height: geo.size.height * 0.1
                                            )
                                            .shadow(color: .white, radius: 3)
                                            .position(
                                                x: CGFloat.random(in: 80...geo.size.width - 80),
                                                y: fish.tankLevel.yPosition - 57
                                            )
                                    }
                                }
                            }
                            .frame(maxHeight: .infinity, alignment: .top)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.vertical, 32)
                }
            }
            .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Tank")
                            .font(.system(size: 33, weight: .bold))
                            .foregroundColor(.blue)
                    }
                }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    FishTankView()
}
