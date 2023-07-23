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

        var body: some View {
            HStack(alignment: .center) {
                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100)
                    .padding(.all, 15)
                
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.system(size: 26, weight: .bold, design: .default))
                        .foregroundColor(.white)
                    Text(type)
                        .font(.system(size: 16, weight: .bold, design: .default))
                        .foregroundColor(.gray)
                }.padding(.trailing, 20)
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .center)
//            .background(Color(red: 32/255, green: 36/255, blue: 38/255))
            .background(Color("Dark Purple"))
            .modifier(CardModifier())
            .padding(.all, 10)
        }
}

struct FinanceCardView_Previews: PreviewProvider {
    static var previews: some View {
        FinanceCardView(image: "Loan", title: "Loan", type: "Instant Loan Payments")
    }
}
