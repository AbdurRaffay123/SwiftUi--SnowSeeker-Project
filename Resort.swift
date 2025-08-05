//
//  Resort.swift
//  SnowSeeker
//
//  Created by hst on 04/08/2025.
//

import Foundation

struct Resort: Codable, Hashable, Identifiable {
    var id: String
    var name: String
    var country: String
    var description: String
    var imageCredit: String
    var size: Int
    var snowDepth: Int
    var price: Int
    var elevation: Int
    var runs: Int
    var facilities: [String]
    
    
    static let allResources: [Resort] = Bundle.main.decode("resorts.json")
    static let example = allResources[0]
    
}
