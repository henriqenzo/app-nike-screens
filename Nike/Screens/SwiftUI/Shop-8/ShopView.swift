//
//  ShopView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 14/05/26.
//

import SwiftUI

struct ShopView: View {
    
    @State private var selectedMenuOption: String = "All"
    @State private var selectedTabOption: String = "Home"
    
    var onDismiss: () -> Void
    
    var body: some View {
        GeometryReader { geometry in
            let isLandscape = geometry.size.width > geometry.size.height
            
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    ZStack {
                        Text("Best Sellers")
                            .font(.body.weight(.medium))
                            .foregroundStyle(.black)
                            .dynamicTypeSize(...(.accessibility1))
                        
                        HStack(spacing: 20) {
                            Button {
                                onDismiss()
                            } label: {
                                Image(systemName: "chevron.left")
                            }
                            .font(.body)
                            .foregroundStyle(.black)
                            .dynamicTypeSize(...(.accessibility1))

                            Spacer()
                            
                            Button {
                                //
                            } label: {
                                Image(systemName: "slider.horizontal.3")
                            }
                            .font(.body)
                            .foregroundStyle(.black)
                            .dynamicTypeSize(...(.accessibility1))
                            
                            Button {
                                //
                            } label: {
                                Image(systemName: "magnifyingglass")
                            }
                            .font(.body)
                            .foregroundStyle(.black)
                            .dynamicTypeSize(...(.accessibility1))
                        }
                    }
                    .padding()
                    
                    MenuView(selectedMenuOption: $selectedMenuOption)
                    
                    ProductGridView(selectedMenuOption: $selectedMenuOption, isLandscape: isLandscape)
                    
                    TabBarView(currentTab: $selectedTabOption)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.white)
            }
        }
    }
}

#Preview {
    ShopView(onDismiss: {})
}
