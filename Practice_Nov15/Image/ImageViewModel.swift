//
//  ImageViewModel.swift
//  Practice_Nov15
//
//  Created by Koushik Reddy Kambham on 11/15/25.
//
import UIKit

class ImageViewModel {
    private let networkObj : NetworkImage
    init(networkObj: NetworkImage) {
        self.networkObj = networkObj
    }
    
    func getImage() async -> UIImage? {
        return await networkObj.fetchImage(urlString: "https://picsum.photos/seed/picsum/200/300")
    }
}
