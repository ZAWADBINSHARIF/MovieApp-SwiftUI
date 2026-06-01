//
//  HomeView.swift
//  MovieApp
//
//  Created by Zawad on 1/6/26.
//

import SwiftUI

struct HomeView: View {
    let heroTestTitle = Constants.testTitleURL
    
    var body: some View {
        VStack{
            AsyncImage(url: URL(string: heroTestTitle)){ image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
        }
        
        HStack{
            Button{
                
            } label: {
               Text(Constants.playString)
                    .ghostButton()
            }
            Button{
                
            } label: {
               Text(Constants.downloadString)
                    .ghostButton()
            }
        }
    }
}

#Preview {
    HomeView()
}
