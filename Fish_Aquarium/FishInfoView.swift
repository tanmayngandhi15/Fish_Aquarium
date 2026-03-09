//
//  FishInfoView.swift
//  Fish_Aquarium
//
//  Created by Tanmay Gandhi on 07/02/26.
//

import SwiftUI

struct FishInfoView: View {
    
    let fish: Fish
    
    var body: some View {

        ZStack {
            
            NavigationStack {
                
                GeometryReader { geo in
                    
                    VStack(alignment: .leading) {
                        
                        Image( fish.waterType.wallpaperType)
                            .resizable()
                            .frame(height: 300)
                            .scaledToFit()
                            .shadow(color: .black, radius: 7, y: 20)
                            .ignoresSafeArea()
                            
                            .overlay() {
                                
                                Image(fish.imgName)
                                    .resizable()
                                    .frame(
                                        width: geo.size.width * 0.7,
                                        height: geo.size.height * 0.3
                                    )
                                    .scaledToFit()
                                    .shadow(color: .white, radius: 3)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                                    .offset(x: 12, y: -50)
                                    
                                
                            }
                        
                        
                        
                    }
                }
             
            }
            .preferredColorScheme(.dark)
        }
        
    }
}

#Preview {
    FishInfoView(fish: Fish(id: 24, nickName: "Fiddler Crab", realName: "Uca spp", imgName: "Uca-spp", area: "Brackish coastal marshes and estuaries", eating: "Omnivore", mood: "Peaceful", waterType: .brackish, careLevel: .intermediate, compatibleWith: "Separate paludarium setups or very robust brackish fish; not ideal with small fish", priceRange: "₹100–₹500", tankLevel: .BottomLand, compatibilityWarning: "Semi-terrestrial; requires land and shallow brackish water; will burrow and climb; not suitable with most aquarium fish."))
}
