//
//  DownloadImageAsync.swift
//  MovieApp
//
//  Created by Zawad on 4/6/26.
//

import SwiftUI
internal import Combine


enum ImageLoader {
    case WithEscaping
}

class DownloadImageAsyncLoader {
    
    let url = URL(string: "https://fastly.picsum.photos/id/191/200/200.jpg?hmac=0yPY5OQGEF0XPPEkx05efIdXkcK3lfiDZgl-babckVM")
    
    func downloadImageWithEscaping(completionHandler: @escaping (_ image: UIImage?, _ error: Error?) -> Void){
        URLSession.shared.dataTask(with: url!) { data, response, error in
            guard
                let data = data,
                let image = UIImage(data: data),
                let respose = response as? HTTPURLResponse,
                respose.statusCode == 200
            else {
                completionHandler(nil, error)
                return
            }
            
            completionHandler(image, nil)
        }.resume()
    }
}

class DownloadImageAsyncViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    var loader = DownloadImageAsyncLoader()
    
    func fetchImage(ImageLoader: ImageLoader){
        
        if ImageLoader == .WithEscaping {
            
            loader.downloadImageWithEscaping {[weak self] image,error in
                
                if let image = image {
                    
                    DispatchQueue.main.async {
                        self?.image = image
                    }
                    
                } else if let error = error{
                    print(error)
                }
            }
        }
        
    }
    
    
}


struct DownloadImageAsync: View {
    
    @StateObject var viewModel = DownloadImageAsyncViewModel()
    
    var body: some View {
        ZStack {

            Text("Hello")
            
            if let image = viewModel.image{
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            }
        }
        .onAppear{
            viewModel.fetchImage(ImageLoader: .WithEscaping)
        }
    }
}

#Preview {
    DownloadImageAsync()
}
