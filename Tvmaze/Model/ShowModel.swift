//
//  ShowsModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 06.05.26.
//

import Foundation

struct ShowModel: Codable , Hashable , Identifiable{
    let id: Int
    let url: String?
    let name: String?
    let type: String?
    let language: String?
    let genres: [String]?
    let status: String?
    let runtime: Int?
    let averageRuntime: Int?
    let premiered: String?
    let ended: String?
    let officialSite: String?
    let weight: Int?
    let summary: String?
    let updated: Int?
    let _links: LinksModel?
    let schedule: ScheduleModel?
    let rating: RatingModel
    let network: NetWorkModel?
    let externals: ExternalModel?
    let image: ImageModel?
}
