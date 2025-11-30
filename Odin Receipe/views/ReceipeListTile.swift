//
//  ReceipeListTile.swift
//  Odin Receipe
//
//  Created by Karthick P on 28/11/25.
//

import SwiftUI

struct ReceipeListTile: View {
    let receipeName:String
    var body: some View {
        Text(receipeName)
            .font(.title3)
            .frame(maxWidth:.infinity, alignment: .leading)
            .padding()
            .frame(height: 60)
            .background(Color.creemGreen)
            .overlay(RoundedRectangle(cornerRadius: 14).stroke())
            .cornerRadius(14)
    }
}

#Preview {
    ReceipeListTile(receipeName:"Lasagne")
}
