//
//  ContentView.swift
//  Fish_Aquarium
//
//  Created by Tanmay Gandhi on 03/12/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var fishViewModel = FishViewModel()
   
    var body: some View {
       
        NavigationView {
            
            
            List(fishViewModel.filterFishList) { fish in
                
                NavigationLink {
                    
                    FishInfoView(fish: fish)
                    
                } label: {
                    
                    HStack(alignment: .center ,spacing: 5) {
                        
                        Image(fish.imgName)
                            .resizable()
                            .frame(height: 150)
                            .aspectRatio(contentMode: .fit)
                            .offset(y: -10)
                            .shadow(color: .white, radius: 3)
                        
                        VStack(alignment: .center) {
                            
                            Text(fish.nickName)
                                .font(.headline)
                                .foregroundStyle(Color.white)
                            
                            Text(fish.waterType.rawValue)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding(.vertical, 7)
                                .padding(.horizontal, 15)
                                .background(fish.waterType.backgroundColor)
                                .clipShape(.capsule)
                            
                        }
                       
                    }
                    
                }
                
            }
            .padding(.vertical)
            .navigationTitle("🐠 Fishes")
            .animation(.easeInOut(duration: 0.35), value: fishViewModel.alphabeticalOrder )
            
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        fishViewModel.alphabeticalOrder.toggle()
                    } label: {
                        
                        Image(systemName: fishViewModel.alphabeticalOrder ? "number" : "textformat")
                        
                    }
                }
               
            }
            
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu(fishViewModel.selectedOption?.rawValue ?? "Type") {
                        
                        ForEach(WaterType.allCases, id: \.self) { option in
                                Button {
                                    fishViewModel.selectedOption = option
                                } label: {
                                    HStack {
                                        Text(option.rawValue)
                                    }
                                }
                            }
                        
                         
                    }
                }
            }
            
        }
        .preferredColorScheme(.dark)
        
    }
 
}

#Preview {
    ContentView()
}
