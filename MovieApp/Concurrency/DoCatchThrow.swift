//
//  DoCatchThrow.swift
//  MovieApp
//
//  Created by Zawad on 3/6/26.
//

import SwiftUI
internal import Combine


enum DivisionError: Error {
    case divideByZero
}

class DoCatchThrowViewModel: ObservableObject{
    @Published var text: String = "Tab to fetch data"
    
    func divide(_ a: Int, _ b: Int) throws -> Int {
        guard b != 0 else{
            throw DivisionError.divideByZero
        }
        
        return a/b
    }
    
    func fetchData() {
        
        do {
            let result = try divide(10, 0)
            
            DispatchQueue.main.async{
                self.text = "\(result)"
            }
            
        } catch {
            DispatchQueue.main.async{
                self.text = "No possible to divide by 0"
            }
        }
        
    }
}

struct DoCatchThrow: View {
    
    @StateObject private var viewModel: DoCatchThrowViewModel = DoCatchThrowViewModel()
    
    var body: some View {
        Text(viewModel.text)
            .frame(width: 200, height: 200)
            .background(Color.purple)
            .background(Color.purple)
            .font(Font.system(size: 24))
            .cornerRadius(13)
            .onTapGesture {
                viewModel.fetchData()
            }
    }
}

#Preview {
    DoCatchThrow()
}
