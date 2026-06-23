//
//  NetWorkModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 06.05.26.
//

import Foundation

struct NetWorkModel: Codable , Hashable , Identifiable {
    let id: Int
    let name: String?
    let country: CountryModel?
    let officialSite: String?
}
