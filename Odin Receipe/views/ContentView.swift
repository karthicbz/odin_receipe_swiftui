//
//  ContentView.swift
//  Odin Receipe
//
//  Created by Karthick P on 28/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                ReceipeMainTitle()
                VStack {
                    NavigationLink(
                        destination: ReceipePage(
                            receipeTitle: Constants.spaghettiString,
                            description: Constants.spaghettiDescriptionString,
                            ingredients: Constants.spaghettiIngredientsString,
                            steps: Constants.spaghettiStepsString
                        )
                    ) {
                        ReceipeListTile(receipeName: Constants.spaghettiString)
                    }.foregroundStyle(.black)
                    ReceipeListTile(receipeName: Constants.rasbberryString)
                    ReceipeListTile(receipeName: Constants.Mac_n_Cheese)
                }
                .padding()
                .border(.firebrick, width: 2)
                .overlay(
                    RoundedRectangle(cornerRadius: 14).stroke(
                        .firebrick,
                        lineWidth: 4
                    )
                )
                .cornerRadius(14)
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
