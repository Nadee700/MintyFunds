//
//  FinanceCardView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct FinanceCardView: View {
    var image: String
        var title: String
        var type: String
        var price: Double
        
        var body: some View {
            HStack(alignment: .center) {
                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100)
                    .padding(.all, 20)
                
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.system(size: 26, weight: .bold, design: .default))
                        .foregroundColor(.white)
                    Text(type)
                        .font(.system(size: 16, weight: .bold, design: .default))
                        .foregroundColor(.gray)
                    HStack {
                        Text("$" + String.init(format: "%0.2f", price))
                            .font(.system(size: 16, weight: .bold, design: .default))
                            .foregroundColor(.white)
                            .padding(.top, 8)
                    }
                }.padding(.trailing, 20)
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .background(Color(red: 32/255, green: 36/255, blue: 38/255))
            .modifier(CardModifier())
            .padding(.all, 10)
        }
}

struct FinanceCardView_Previews: PreviewProvider {
    static var previews: some View {
        FinanceCardView(image: "loan", title: "gemba", type: "ura", price: 0)
    }
}
