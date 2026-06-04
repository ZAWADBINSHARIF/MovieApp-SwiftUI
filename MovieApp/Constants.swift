//
//  Constants.swift
//  MovieApp
//
//  Created by Zawad on 1/6/26.
//

import Foundation
import SwiftUI


struct Constants{
    static let homeString = "Home"
    static let UpcomingString = "Upcoming"
    static let searchString = "Search"
    static let downloadString = "Download"
    static let playString = "Play"
    static let trendingMovieString = "Trending Movie"
    static let trendingTVString = "Trending TV"
    static let popularString = "Popular"
    
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "arrow.down.circle"
    
    static let testTitleURL = "https://www.themoviedb.org/t/p/w1280/oD8WSVqz84ZRfelkr7JPeJwR9Iv.jpg"
    static let testTitleURL2 = "https://www.themoviedb.org/t/p/w1280/2OHkZEqQL4OjYXIqWopJu0BijTD.jpg"
    static let testTitleURL3 = "https://www.themoviedb.org/t/p/w1280/8XF5EIDUOZv1p9orukdyERvv2Qn.jpg"
}


extension Text{
    func ghostButton() -> some View{
        self
            .frame(width: 100, height: 50)
            .foregroundStyle(.buttonText)
            .bold()
            .background{
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(.buttonBorder,lineWidth: 5)
            }
    }
}
