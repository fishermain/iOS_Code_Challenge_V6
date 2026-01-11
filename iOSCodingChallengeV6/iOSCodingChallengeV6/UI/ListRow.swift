//
//  ListRow.swift
//  iOSCodingChallengeV6
//
//  Created by Edgar Jr on 1/10/26.
//

import SwiftUI

struct ListRow: View {
    let id = UUID()
    let listRowModel: ListRowModel
    @State private var name: String = ""
    @State private var species: String = ""
    //@State var imageURL: URL
    var body: some View {
        HStack(spacing: 16) {
            //replace image
            Image(systemName: "star.fill")
            VStack(alignment: .leading, spacing: 0) {
                Text("Name: \(listRowModel.name)")
                Text("Species: \(listRowModel.species)")
            }
        }
    }
}

struct ListRow_Previews: PreviewProvider {
    static var previews: some View {
        ListRow(listRowModel: ListRowModel(name: "Name", species: "Species", status: "Status", origin: "Origin", type: "Type", createdDate: "CreatedDate"))
    }
}
