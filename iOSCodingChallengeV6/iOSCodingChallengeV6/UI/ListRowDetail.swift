//
//  ListRowDetail.swift
//  iOSCodingChallengeV6
//
//  Created by Edgar Jr on 1/10/26.
//

import SwiftUI

struct ListRowDetail: View {
    let listRowModel: ListRowModel
    @State private var name: String = ""
    //@State private var image: URL
    @State private var species: String = ""
    @State private var status: String = ""
    @State private var origin: String = ""
    @State private var type: String = ""
    @State private var createdDate: String = ""
    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            //insert image here
            Text("Name: \(listRowModel.name)")
            Text("Species: \(listRowModel.species)")
            Text("Status: \(listRowModel.status)")
            Text("Origin: \(listRowModel.origin)")
            if listRowModel.showType == true {
                Text("Type: \(listRowModel.type)")
            }
            Text("Create date: \(listRowModel.createdDate)")
        }
    }
}

struct ListRowDetail_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            ListRowDetail(
                listRowModel:
                    ListRowModel(
                        name: "Name",
                        species: "Species",
                        status: "Status",
                        origin: "Origin",
                        type: "Type",
                        createdDate: "1/1/2026"
                    )
            )
            
            ListRowDetail(
                listRowModel:
                    ListRowModel(
                        name: "Name",
                        species: "Species",
                        status: "Status",
                        origin: "Origin",
                        type: "",
                        createdDate: "1/1/2026"
                    )
            )
        }
    }
}
