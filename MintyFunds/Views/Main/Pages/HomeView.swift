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
//                HeaderView()
                FinanceCardView(image: "Savings", title: "Savings", type: "Powerful Savings Projections.")
                FinanceCardView(image: "Mortgage", title: "Mortage", type: "Accurate Mortgage Rates")
                FinanceCardView(image: "Loan", title: "Loan", type: "Instant Loan Payments")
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
