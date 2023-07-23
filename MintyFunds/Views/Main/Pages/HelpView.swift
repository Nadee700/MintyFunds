//
//  HelpView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct HelpView: View {
    var body: some View {
        NavigationView {
            
            VStack {
                
                FinanceCardView(image: "Savings", title: "Savings", type: "Powerful Savings Projections.")
                FinanceCardView(image: "Mortgage", title: "Mortgage", type: "Accurate Mortgage Rates")
                FinanceCardView(image: "Loan", title: "Loan", type: "Instant Loan Payments")
            }
            .navigationTitle("Help")
        }
    }
}

struct HelpView_Previews: PreviewProvider {
    static var previews: some View {
        HelpView()
    }
}
