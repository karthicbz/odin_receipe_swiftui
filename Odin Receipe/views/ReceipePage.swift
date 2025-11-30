//
//  ReceipePage.swift
//  Odin Receipe
//
//  Created by Karthick P on 29/11/25.
//

import SwiftUI

struct Subtitle: View {
    let text: String
    var body: some View {
        Text(text)
            .fontWeight(.bold)
            .font(.title3)
    }
}

struct ReceipePage: View {
    let receipeTitle: String
    let description:String
    let ingredients:[String]
    let steps:[String]
    
    var body: some View {
        VStack(alignment: .leading, ) {
            AsyncImage(url: URL(string: Constants.spaghettiUrlString)) {
                result in
                result.image?.resizable()
                    .frame(height: 300)
                    .scaledToFit()
            }.clipShape(.rect(cornerRadius: 16))

            ScrollView {
                VStack(alignment: .leading) {
                    Subtitle(text: Constants.descriptionString)
                    if receipeTitle == "Spaghetti" {
                        Text(Constants.spaghettiDescriptionString)
                    }
                }
                Spacer()
                VStack(alignment: .leading) {
                    Subtitle(text: Constants.ingredientsString)
                    if receipeTitle == "Spaghetti" {
                        ForEach(
                            Constants.spaghettiIngredientsString,
                            id: \.self
                        ) { result in
                            Text("\u{2022} " + result)

                        }
                    }
                }
                Spacer()
                VStack(alignment: .leading) {
                    Subtitle(text: Constants.stepsString)
                    if receipeTitle == "Spaghetti" {
                        ForEach(Constants.spaghettiStepsString, id: \.self) {
                            result in
                            Text("\u{2022} " + result)

                        }
                    }
                }
            }

        }
        .navigationTitle(receipeTitle)
        .padding()
        .containerRelativeFrame([.horizontal, .vertical])
        .background(.creemGreen)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ReceipePage(
        receipeTitle: "Spaghetti", description: "Description Here", ingredients: ["1", "2"], steps: ["1", "2", "3"]
    )
}
