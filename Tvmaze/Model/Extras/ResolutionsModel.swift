//
//  ResolutionsModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 26.05.26.
//

import Foundation

struct ResolutionsModel: Codable , Hashable {
    let original: ResolutionOriginalModel?
    let medium: ResolutionMediumModel?
}
