//
//  ReceipeMainTitle.swift
//  Odin Receipe
//
//  Created by Karthick P on 29/11/25.
//

import SwiftUI

struct ReceipeMainTitle: View {
    
    var body: some View {
        Text("Odin Receipes")
            .foregroundStyle(Color.firebrick)
            .font(.title)
            .fontWeight(.semibold)
            .shadow(color: Color.gray, radius: 1, x:2, y:3)
    }
}

#Preview {
    ReceipeMainTitle()
}
