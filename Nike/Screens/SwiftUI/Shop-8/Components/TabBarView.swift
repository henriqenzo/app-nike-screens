//
//  TabBarView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 15/05/26.
//

import SwiftUI

struct TabOption: Hashable {
    let displayName: String
    let imageName: String
}

struct TabBarView: View {
    
    let tabOptions: [TabOption] = [
        TabOption(displayName: "Home", imageName: "house"),
        TabOption(displayName: "Shop", imageName: "search"),
        TabOption(displayName: "Favourites", imageName: "heart"),
        TabOption(displayName: "Bag", imageName: "bag"),
        TabOption(displayName: "Profile", imageName: "user"),
    ];
    
    @Binding var currentTab: String
    
    @ScaledMetric(relativeTo: .caption2) private var iconSize: CGFloat = 20
    
    var body: some View {
        HStack {
            ForEach(tabOptions, id: \.self) { tab in
                Spacer()
                
                Button {
                    withAnimation(.easeInOut(duration: 0.15)) {
                        currentTab = tab.displayName
                    }
                } label: {
                    VStack(spacing: 2) {
                        Image(tab.imageName)
                            .renderingMode(.template)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: min(iconSize, 28), height: min(iconSize, 28))
                            .foregroundStyle(currentTab == tab.displayName ? .black : .gray)
                        
                        Text(tab.displayName)
                            .font(.caption2.weight(.medium))
                            .foregroundStyle(currentTab == tab.displayName ? .black : .gray)
                            .dynamicTypeSize(...(.accessibility1))
                    }
                }
                
                Spacer()
            }
        }
        .padding(.vertical, 10)
        .background(
            Color.white
                .overlay(
                    Color.white
                        .frame(height: 4)
                        .shadow(color: Color.black.opacity(0.06), radius: 5, x: 0, y: -6),
                    alignment: .top
                )
        )
    }
}

#Preview {
    TabBarView(currentTab: .constant("Home"))
}
