//
//  ProductCardView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 15/05/26.
//

import SwiftUI

struct ProductCardView: View {
        
    var isLandscape: Bool
    var product: Product
    var onFavoriteTap: () -> Void
    
    @ScaledMetric(relativeTo: .body) private var iconSizePortrait = 18
    @ScaledMetric(relativeTo: .body) private var iconSizeLandscape = 14

    @ScaledMetric(relativeTo: .body) private var framePortrait = 34
    @ScaledMetric(relativeTo: .body) private var frameLandscape = 28
    
    @ScaledMetric(relativeTo: .body) private var textSizePortrait = 16
    @ScaledMetric(relativeTo: .body) private var textSizeLandscape = 13
    
    var body: some View {
        VStack {
            ZStack {
                Image(product.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                
                Button {
                    onFavoriteTap()
                } label: {
                    Image(systemName: product.isfavorite ? "heart.fill" : "heart")
                        .foregroundStyle(Color.black)
                        .font(.system(size: isLandscape ? iconSizeLandscape : iconSizePortrait))
                        .frame(
                            width: isLandscape ? frameLandscape : framePortrait,
                            height: isLandscape ? frameLandscape : framePortrait
                        )
                        .background(.white)
                        .clipShape(Circle())
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .padding(isLandscape ? 6 : 12)
            }
            
            VStack(alignment: .leading, spacing: 5) {
                Text("BestSeller")
                    .font(.system(size: isLandscape ? textSizeLandscape : textSizePortrait, weight: .medium))
                    .foregroundColor(.orange)
                
                Text(product.title)
                    .font(.system(size: isLandscape ? textSizeLandscape : textSizePortrait, weight: .medium))
                    .foregroundColor(.black)
                
                Text(product.category)
                    .font(.system(size: isLandscape ? textSizeLandscape : textSizePortrait, weight: .medium))
                    .foregroundColor(.gray)
                
                if product.colorsQuantity != 1 {
                    Text("\(product.colorsQuantity) colors")
                        .font(.system(size: isLandscape ? textSizeLandscape : textSizePortrait, weight: .medium))
                        .foregroundColor(.gray)
                }
                
                Text("US\(product.value)")
                    .font(.system(size: isLandscape ? textSizeLandscape : textSizePortrait, weight: .medium))
                    .foregroundColor(.black)
            }
            .frame(maxWidth: .infinity, minHeight: 144, alignment: .topLeading)
            .padding(isLandscape ? 8 : 12)
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        var body: some View {
            ProductCardView(isLandscape: false, product: Product(imageName: "airforce-1", title: "Nike Air Force 1", category: "Shoes", colorsQuantity: 5, value: "$129")) {
                //
            }
        }
    }
    
    return PreviewWrapper()
}
