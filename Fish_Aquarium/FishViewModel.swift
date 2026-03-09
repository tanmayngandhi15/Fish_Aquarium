//
//  FishViewModel.swift
//  Fish_Aquarium
//
//  Created by Tanmay Gandhi on 03/12/25.
//



import Foundation

class FishViewModel: ObservableObject {
    @Published var fishList: [Fish] = []
    @Published var filterFishList: [Fish] = []
    @Published var selectedOption: WaterType?
    
    @Published var alphabeticalOrder: Bool = false {
            didSet {
                applyFilter()
            }
        }

    init() {
        loadFishes()
    }
    
    private func loadFishes() {
        fishList = JSONLoader.loadFish()
        applyFilter()
    }
    
    func applyFilter() {
        
        filterFishList = fishList.sorted { fish1, fish2 in
            
            if alphabeticalOrder {
                fish1.nickName < fish2.nickName
            } else {
                fish1.id < fish2.id
            }
            
        }
        
    }
    
}
