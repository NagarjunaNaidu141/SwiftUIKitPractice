//
//  NetworkLayer.swift
//  PracticeUIKit_1
//
//  Created by Nagarjuna Naidu on 14/10/25.
//
import Foundation
class NetworkLayer{
    static let shared = NetworkLayer()
    func apiRequest(completion: @escaping ([ProductModel]) -> Void){
        let urlString = "https://dummyjson.com/products"
        guard let url = URL(string: urlString) else{
            return
        }
        URLSession.shared.dataTask(with: url){ data, _, error in
            guard let data = data, error == nil else {return}
            
            do {
                let response = try JSONDecoder().decode(ProductResponse.self, from: data)
                DispatchQueue.main.async{
                    completion(response.products)
                }
                print(response.products)
            }
            catch{
                print("debugging error \(error)")
            }
        }.resume()
    }
}
