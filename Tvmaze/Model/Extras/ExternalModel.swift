//
//  ExternalModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import Foundation

struct ExternalModel: Codable , Hashable {
    let tvrage: Int?
    let thetvdb: Int?
    let imdb: String?
}
