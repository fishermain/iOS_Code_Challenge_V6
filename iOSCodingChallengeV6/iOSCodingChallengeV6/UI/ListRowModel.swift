//
//  ListRowModel.swift
//  iOSCodingChallengeV6
//
//  Created by Edgar Jr on 1/10/26.
//
import Foundation

struct ListRowModel: Identifiable, Hashable, Equatable {
    let id = UUID()
    let name: String
    let species: String
    let status: String
    let origin: String
    let type: String
    var showType: Bool {
        return type.isEmpty == false
    }
    let createdDate: String
    //let imageURL: URL
    
    static func == (lhs: ListRowModel, rhs: ListRowModel) -> Bool {
        return lhs.id == rhs.id
    }
}
