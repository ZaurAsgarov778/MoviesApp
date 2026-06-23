//
//  SeasonModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 14.05.26.
//

import Foundation

struct SeasonModel: Codable , Hashable , Identifiable{
    let id: Int
    let number: Int?
    let episodeOrder: Int?
    let premiereDate: String?
    let endDate: String?
    let image: ImageModel?
}
