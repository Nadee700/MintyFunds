//
//  HomeView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct HomeView: View {
    
    @State var selectedTab = "house"
    
    var body: some View {
        NavigationView {
            
            VStack {
                HeaderView()
                FinanceCardView(image: "loan", title: "gemba", type: "ura", price: 0)
                FinanceCardView(image: "loan", title: "gemba", type: "ura", price: 0)
                FinanceCardView(image: "loan", title: "gemba", type: "ura", price: 0)
            }
            .navigationTitle("MintyFunds")
         
            
            
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
