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
        GeometryReader { geo in
            
            ScrollView {
                
                LazyVStack {
                    
                    AsyncImage(url: URL(string: heroTestTitle)){ image in
                        image
                            .resizable()
                            .scaledToFill()
                            .clipped()
                            .overlay{
                                LinearGradient(
                                    stops: [Gradient.Stop(color: .clear, location: 0.8),
                                            Gradient.Stop(color: .gradient, location: 1)],
                                    startPoint: .top,
                                    endPoint: .bottom)
                            }
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: geo.size.width, height: geo.size.height * 0.85)
                    
                    
                    HStack(spacing: 24){
                        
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
                    
                    HorizontalListView(header: Constants.trendingMovieString)
                    HorizontalListView(header: Constants.trendingTVString)
                    HorizontalListView(header: Constants.popularString)
                    
                }
            }
            .ignoresSafeArea(edges: .top)
        }
        
    }
}

#Preview {
    HomeView()
}
