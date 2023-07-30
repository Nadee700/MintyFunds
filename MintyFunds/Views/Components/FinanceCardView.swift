//
//  FinanceCardView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct FinanceCardView: View {
    @State private var isHovered = false
    @State private var isPresented = false
    var image: String
    var title: String
    var type: String
    
    var body: some View {
        HStack(alignment: .center) {
            Image(image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100)
                .padding(.all, 15)
                .scaleEffect(isHovered ? 1.1 : 1.0) // Scale up when hovered
            
            VStack(alignment: .leading) {
                Text(title)
                    .font(.system(size: 26, weight: .bold, design: .default))
                    .foregroundColor(.white)
                    .opacity(isHovered ? 0.8 : 1.0) // Reduce opacity when hovered
                Text(type)
                    .font(.system(size: 16, weight: .bold, design: .default))
                    .foregroundColor(.white)
            }
            .padding(.trailing, 20)
            .scaleEffect(isHovered ? 1.1 : 1.0) // Scale up when hovered
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .background(
            LinearGradient(gradient: Gradient(colors: [Color("Dark Purple"), Color("Light")]), startPoint: .leading, endPoint: .trailing)
        )
        .cornerRadius(10)
        .shadow(radius: isHovered ? 10 : 5) // Add a shadow when hovered
        .padding(.all, 10)
        .onHover { hovered in
            withAnimation {
                isHovered = hovered
            }
        }
        .onTapGesture {
            isPresented.toggle()
        }
        .sheet(isPresented: $isPresented, content: {
            // The content of the bottom sheet here
            BottomSheetView(title: title, isPresented: $isPresented)
        })
    }
}

struct FinanceCardView_Previews: PreviewProvider {
    static var previews: some View {
        FinanceCardView(image: "Loan", title: "Loan", type: "Instant Loan Payments")
    }
}
