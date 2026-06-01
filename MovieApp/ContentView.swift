//
//  ContentView.swift
//  MovieApp
//
//  Created by Zawad on 1/6/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    var body: some View {
        TabView{
            
            Tab(Constants.homeString, systemImage: Constants.homeIconString){
                Text(Constants.homeString)
            }
            
            Tab(Constants.UpcomingString, systemImage: Constants.upcomingIconString){
                Text(Constants.UpcomingString)
            }
            
            Tab(Constants.searchString, systemImage: Constants.searchIconString){
                Text(Constants.searchString)
            }
            
            Tab(Constants.downloadString, systemImage: Constants.downloadIconString){
                Text(Constants.downloadString)
            }
            
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
