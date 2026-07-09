//
//  EpisodeModel.swift
//  Tvmaze
// semender habil
//  Created by Zaur Asgarov on 19.05.26.
//

import Foundation

struct EpisodeModel: Codable ,Hashable, Identifiable{
    let id: Int
    let name: String?
    let season: Int?
    let number: Int?
    let airdate: String?
    let airtime: String?
    let rating: RatingModel?
    let image: ImageModel?
}
