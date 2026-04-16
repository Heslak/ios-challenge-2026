//
//  HeaderAsyncImage.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct HeaderAsyncImage: View {
    let url: String
    
    var body: some View {
        AsyncImage(url: URL(string: url)) { image in
            image
                .resizable()
        } placeholder: {
            Rectangle()
                .fill(
                    AppTheme.Colors.surface.opacity(0.3)
                )
        }
        .frame(height: 300)
        .clipped()
    }
}
