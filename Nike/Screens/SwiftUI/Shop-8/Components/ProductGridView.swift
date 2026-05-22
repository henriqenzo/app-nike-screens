//
//  ProductGridView.swift
//  Nike-SwiftUI
//
//  Created by Enzo Henrique Botelho Romão on 15/05/26.
//

import SwiftUI

struct Product: Hashable {
    let imageName: String
    let title: String
    let category: String
    let colorsQuantity: Int
    let value: String
    var isfavorite: Bool = false
}

struct ProductGridView: View {
    
    @Binding var selectedMenuOption: String
    
    var isLandscape: Bool
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    @State var products: [Product] = [
        // Shoes
        Product(imageName: "airforce-1", title: "Nike Air Force 1", category: "Shoes", colorsQuantity: 5, value: "$129"),
        Product(imageName: "airmax-90", title: "Nike Air Max 90", category: "Shoes", colorsQuantity: 2, value: "$149"),
        Product(imageName: "airmax-95", title: "Nike Air Max 95 dawdsdad", category: "Shoes", colorsQuantity: 4, value: "$179"),
        Product(imageName: "airmax-270", title: "Nike Air Max 270", category: "Shoes", colorsQuantity: 1, value: "$159"),
        Product(imageName: "airmax-big-bubble", title: "Nike Air Max Big Bubble", category: "Shoes", colorsQuantity: 2, value: "$189"),
        Product(imageName: "blazemid", title: "Nike Blazer Mid", category: "Shoes", colorsQuantity: 1, value: "$139"),
        Product(imageName: "dunk-low", title: "Nike Dunk Low", category: "Shoes", colorsQuantity: 3, value: "$149"),
        Product(imageName: "dunk-retro", title: "Nike Dunk Retro", category: "Shoes", colorsQuantity: 4, value: "$159"),
        Product(imageName: "nike-tn", title: "Nike TN", category: "Shoes", colorsQuantity: 2, value: "$199"),
        Product(imageName: "show-r4", title: "Nike Shox R4", category: "Shoes", colorsQuantity: 2, value: "$219"),

        // Hoodies
        Product(imageName: "nike-lny", title: "Nike LNY Hoodie", category: "Hoodies", colorsQuantity: 1, value: "$89"),
        Product(imageName: "nike-project-frog", title: "Nike Project Frog", category: "Hoodies", colorsQuantity: 3, value: "$99"),
        Product(imageName: "nike-tech", title: "Nike Tech Fleece", category: "Hoodies", colorsQuantity: 3, value: "$129"),
        Product(imageName: "nike-therma", title: "Nike Therma Hoodie", category: "Hoodies", colorsQuantity: 4, value: "$109"),
        Product(imageName: "solo-swoosh", title: "Nike Solo Swoosh", category: "Hoodies", colorsQuantity: 3, value: "$119"),
        Product(imageName: "wolf-tree", title: "Nike Wolf Tree", category: "Hoodies", colorsQuantity: 2, value: "$139"),

        // T-Shirts
        Product(imageName: "basketball", title: "Nike Basketball Tee", category: "T-Shirts", colorsQuantity: 4, value: "$39"),
        Product(imageName: "mexico", title: "Nike Mexico Tee", category: "T-Shirts", colorsQuantity: 1, value: "$45"),
        Product(imageName: "nike-air", title: "Nike Air Tee", category: "T-Shirts", colorsQuantity: 1, value: "$35"),
        Product(imageName: "nike-club", title: "Nike Club Tee", category: "T-Shirts", colorsQuantity: 1, value: "$32"),
        Product(imageName: "nike-sb", title: "Nike SB Tee", category: "T-Shirts", colorsQuantity: 1, value: "$42"),
        Product(imageName: "orange", title: "Nike Orange Tee", category: "T-Shirts", colorsQuantity: 1, value: "$37"),
        Product(imageName: "sportwear", title: "Nike Sportswear Tee", category: "T-Shirts", colorsQuantity: 1, value: "$40"),
        Product(imageName: "sunset", title: "Nike Sunset Tee", category: "T-Shirts", colorsQuantity: 1, value: "$38"),

        // Pants
        Product(imageName: "pants-air", title: "Nike Air Pants", category: "Pants", colorsQuantity: 3, value: "$89"),
        Product(imageName: "pants-frog", title: "Nike Frog Pants", category: "Pants", colorsQuantity: 1, value: "$94"),
        Product(imageName: "pants-life", title: "Nike Life Pants", category: "Pants", colorsQuantity: 2, value: "$99"),
        Product(imageName: "pants-solo-swoosh", title: "Nike Solo Swoosh Pants", category: "Pants", colorsQuantity: 2, value: "$109"),
        Product(imageName: "pants-tech", title: "Nike Tech Pants", category: "Pants", colorsQuantity: 3, value: "$119"),
        Product(imageName: "pants-windrunner", title: "Nike Windrunner Pants", category: "Pants", colorsQuantity: 2, value: "$115"),

        // Bags
        Product(imageName: "bag-acg", title: "Nike ACG Backpack", category: "Bags", colorsQuantity: 2, value: "$79"),
        Product(imageName: "bag-elite", title: "Nike Elite Bag", category: "Bags", colorsQuantity: 4, value: "$69"),
        Product(imageName: "bag-hayward", title: "Nike Hayward Backpack", category: "Bags", colorsQuantity: 2, value: "$74"),
        Product(imageName: "bag-heritage-2", title: "Nike Heritage Backpack", category: "Bags", colorsQuantity: 1, value: "$59"),
        Product(imageName: "bag-heritage", title: "Nike Heritage Classic", category: "Bags", colorsQuantity: 1, value: "$54"),
        Product(imageName: "bag-one", title: "Nike One Tote", category: "Bags", colorsQuantity: 2, value: "$64"),

        // Socks
        Product(imageName: "nike-essential", title: "Nike Essential Socks", category: "Socks", colorsQuantity: 1, value: "$19"),
        Product(imageName: "sock-elite", title: "Nike Elite Socks", category: "Socks", colorsQuantity: 2, value: "$22"),
        Product(imageName: "sock-everyday-2", title: "Nike Everyday Cushioned", category: "Socks", colorsQuantity: 3, value: "$18"),
        Product(imageName: "sock-everyday-3", title: "Nike Everyday Comfort", category: "Socks", colorsQuantity: 3, value: "$17"),
        Product(imageName: "sock-everyday-4", title: "Nike Everyday Training", category: "Socks", colorsQuantity: 2, value: "$20"),
        Product(imageName: "sock-everyday", title: "Nike Everyday Crew", category: "Socks", colorsQuantity: 1, value: "$16"),
        Product(imageName: "sock-kobe", title: "Nike Kobe Socks", category: "Socks", colorsQuantity: 2, value: "$26")
    ]
    
    var filteredProducts: [Product] {
        if selectedMenuOption == "All" {
            return products
        } else {
            return products.filter { product in
                product.category == selectedMenuOption
            }
        }
    }
    
    var columns: [GridItem] {
        if isLandscape {
            if dynamicTypeSize >= .accessibility1 {
                return Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)
            } else {
                return Array(repeating: GridItem(.flexible(), spacing: 12), count: 4)
            }
        } else {
            if dynamicTypeSize >= .accessibility1 {
                return Array(repeating: GridItem(.flexible(), spacing: 12), count: 1)
            } else {
                return Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)
            }
        }
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVGrid(columns: columns, spacing: isLandscape ? 0 : 40) {
                ForEach(filteredProducts.indices, id: \.self) { index in
                    let product = filteredProducts[index]
                    
                    ProductCardView(isLandscape: isLandscape, product: product) {
                        if let originalIndex = products.firstIndex(of: product) {
                            products[originalIndex].isfavorite.toggle()
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var selectedMenuOption: String = "All"
        
        var body: some View {
            ProductGridView(selectedMenuOption: $selectedMenuOption, isLandscape: false)
        }
    }
    
    return PreviewWrapper()
}
