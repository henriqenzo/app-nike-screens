//
//  MenuView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 15/05/26.
//

import SwiftUI

struct MenuOption: Hashable {
    let categoryName: String
    let displayName: String
}

struct MenuView: View {
    
    let menuOptions: [MenuOption] = [
        MenuOption(categoryName: "All", displayName: "All"),
        MenuOption(categoryName: "Shoes", displayName: "Shoes"),
        MenuOption(categoryName: "T-Shirts", displayName: "Top & T-Shirts"),
        MenuOption(categoryName: "Hoodies", displayName: "Hoodies"),
        MenuOption(categoryName: "Pants", displayName: "Pants"),
        MenuOption(categoryName: "Bags", displayName: "Bags"),
        MenuOption(categoryName: "Socks", displayName: "Socks"),
    ];
    
    @Binding var selectedMenuOption: String
    
    @ScaledMetric(relativeTo: .headline) private var textSize = 16
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 0) {
                ForEach(menuOptions, id: \.self) { menu in
                    var showingSelectedBar: Bool {
                        selectedMenuOption == menu.categoryName
                    }
                    
                    ZStack {
                        Text(menu.displayName)
                            .foregroundStyle(showingSelectedBar ? .black : .gray)
                            .font(.system(size: textSize))
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 20)
                    .overlay(
                        Rectangle()
                            .fill(showingSelectedBar ? Color.black : Color.clear)
                            .frame(height: 2), alignment: .bottom
                    )
                    .onTapGesture {
                        selectedMenuOption = menu.categoryName
                    }
                    .animation(.easeInOut(duration: 0.3), value: selectedMenuOption)
                }
            }
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var selectedMenuOption: String = "All"
        
        var body: some View {
            MenuView(selectedMenuOption: $selectedMenuOption)
        }
    }
    
    return PreviewWrapper()
}
