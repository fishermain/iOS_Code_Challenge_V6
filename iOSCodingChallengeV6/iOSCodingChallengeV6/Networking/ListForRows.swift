//
//  ListForRows.swift
//  iOSCodingChallengeV6
//
//  Created by Edgar Jr on 1/10/26.
//

import SwiftUI

struct ListForRows: View {
    @State private var items = [ListRowModel(name: "Name", species: "Species", status: "Status", origin: "Origin", type: "Type", createdDate: "CreateDate")]
    @State var searchText: String
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                SearchBar(text: $searchText)
                List(items, id: \.self) { listRowModel in
                    NavigationLink(
                        destination: ListRowDetail(listRowModel: listRowModel)) {
                        ListRow(listRowModel: listRowModel)
                    }
                }
            }
            .navigationBarTitle("iOS Coding Challenge V6", displayMode: .inline)
        }
    }
}

struct ListForRows_Previews: PreviewProvider {
    static var previews: some View {
        ListForRows(searchText: "")
    }
}
