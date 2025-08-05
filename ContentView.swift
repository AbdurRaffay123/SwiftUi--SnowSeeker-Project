//
//  ContentView.swift
//  SnowSeeker
//
//  Created by hst on 04/08/2025.
//

import SwiftUI

struct ContentView: View {
    let resorts: [Resort] = Bundle.main.decode("resorts.json")
    @State private var searchText = ""
    @StateObject private var favorites = Favorites()
    
    var filteredResorts: [Resort] {
        if searchText.isEmpty {
            return resorts
        } else {
            return resorts.filter {
                $0.name.localizedStandardContains(searchText)
            }
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                // iOS 14.5 compatible search bar
                TextField("Search for a resort", text: $searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                List(filteredResorts) { resort in
                    NavigationLink(destination: ResortView(resort: resort)) {
                        HStack {
                            Image(resort.country)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 25)
                                .clipShape(RoundedRectangle(cornerRadius: 5))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 5)
                                        .stroke(Color.black, lineWidth: 1)
                                )

                            VStack(alignment: .leading) {
                                Text(resort.name)
                                    .font(.headline)

                                Text("\(resort.runs) runs")
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Resorts")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
