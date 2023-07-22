//
//  HeaderView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct HeaderView: View {
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    
    var body: some View {
        
        ZStack() {
            Ellipse()
                .fill(Color("Dark Brown"))
                .frame(width: UIScreen.main.bounds.width * 1.4, height: UIScreen.main.bounds.height * 0.33)
                .position(x: UIScreen.main.bounds.width / 2.35, y: UIScreen.main.bounds.height * 0.1)
                .shadow(radius: 3)
                .edgesIgnoringSafeArea(.all)
            
            HStack() {
                VStack(alignment: .leading) {
                    Text(self.title)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color.white)
                        .fontDesign(.rounded)
                    
                    Text(self.subtitle)
                        .font(.subheadline)
                        .fontWeight(.regular)
                        .foregroundColor(Color.white)
                    Spacer()
                }
                .padding(.leading, 25)
                .padding(.top, 30)
                Spacer()
            }
        }
        
    }
}

struct HeaderView_Previews: PreviewProvider {
    static var previews: some View {
        HeaderView(title: "Yelka", subtitle: "Patiya ❤️")
    }
}
