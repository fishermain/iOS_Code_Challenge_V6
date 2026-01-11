//
//  List.swift
//  iOSCodingChallengeV6
//
//  Created by Edgar Jr on 1/10/26.
//

import SwiftUI

struct List: View {
    var body: some View {
        List {
            ListRow(name: "", species: "")
        }
    }
}

struct List_Previews: PreviewProvider {
    static var previews: some View {
        List()
    }
}
