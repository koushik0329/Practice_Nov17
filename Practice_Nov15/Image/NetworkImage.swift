//
//  NetworkImage.swift
//  Practice_Nov15
//
//  Created by Koushik Reddy Kambham on 11/15/25.
//

import UIKit

class NetworkImage {
    static let shared = NetworkImage()
    
    private init() {}
    
    func fetchImage(urlString : String) async -> UIImage? {
        guard let url = URL(string: urlString) else {
            return nil
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return UIImage(data: data)
        }
        catch {
            return nil
        }
    }
}
