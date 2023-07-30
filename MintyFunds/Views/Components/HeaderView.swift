//
//  HeaderView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        
        ZStack() {
            Ellipse()
                .fill(Color("Dark Purple"))
                .frame(width: UIScreen.main.bounds.width * 1.4, height: UIScreen.main.bounds.height * 0.33)
                .position(x: UIScreen.main.bounds.width / 2.35, y: UIScreen.main.bounds.height * 0.1)
                .shadow(radius: 2)
                .edgesIgnoringSafeArea(.all)
        }
        
    }
}

struct HeaderView_Previews: PreviewProvider {
    static var previews: some View {
        HeaderView()
    }
}
