//
//  HomePageView.swift
//  PetMate
//
//  Created by Benedict Jasper on 18/08/26.
//

import SwiftUI

struct HomePageView: View {
    @State private var selectedIndex : Int = 0
    private let categories = ["All","Dog", "Cat", "Others"]
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .edgesIgnoringSafeArea(.all)
            VStack(alignment: .leading, spacing: 24) {
                AppBar()
                
                ScrollView (.horizontal){
                    HStack {
                        ForEach(0 ..< categories.count, id: \.self) { i in
                            CategoryView(isActive: i == selectedIndex, text: categories[i])
                                .onTapGesture {
                                    selectedIndex = i
                                }
                        }
                    }
                  //  .padding()
                }
                
                Text("Popular")
                    .font(.custom("Times New Roman", size: 29))
                    .fontWeight(.bold)
                
            }
            .padding(20)
        }
    }
}

struct CategoryView: View {
    let isActive: Bool
    let text: String
    var body: some View {
        VStack (alignment: .leading, spacing: 0) {
            Text(text)
                .font(.system(size: 18))
                .fontWeight(.medium)
                .foregroundStyle(isActive ? Color(.darkGray) : Color(.gray))
            if (isActive) {
                Color(.darkGray )
                    .frame(width: 15, height: 2)
                    .clipShape(Capsule())
            }
        }
        .padding(.trailing)
    }
}

#Preview {
    HomePageView()
}
