//
//  ContentView.swift
//  Localization
//
//  Created by Zubear Nassimi on 2024-01-12.
//

import SwiftUI

struct ContentView: View {
    //provide the current locale, and notify if it changes, so it can update view accordingly.
    @Environment(\.locale) var locale: Locale

    var body: some View {
        HStack {
            Text("Hello, world!")
                .padding()
            
            //selects an image to display based on the current language of the app's environment
            Image(locale.language.languageCode!.identifier == "fr" ? "FrenchFlag" : "EnglishFlag")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50)
                .padding()
        }
    }
}

#Preview {
    ContentView()
}
