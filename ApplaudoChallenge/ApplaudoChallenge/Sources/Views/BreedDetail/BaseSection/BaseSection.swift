//
//  BaseSection.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 15/04/26.
//

import SwiftUI

struct BaseSection<Content: View>: View {
    let title: String
    let systemImage: String
    let content: () -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeader(
                title: title,
                systemImage: systemImage
            )
            
            content()
        }
    }
}

#Preview {
    BaseSection(
        title: "Base Section",
        systemImage: "applelogo",
        content: {
            Text("This is the content of the base section. It can be any view you want to include here.")
        }
    ).padding()
}
