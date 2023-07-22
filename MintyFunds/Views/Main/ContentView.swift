//
//  ContentView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: String = "house"
    
    var body: some View {
        
        VStack {
            
               if selectedTab == "house" {
                   HomeView()
               } else if selectedTab == "chart.bar" {
                   MortgageView()
               } else if selectedTab == "circle" {
                   LoanView()
               } else if selectedTab == "key" {
                   SavingsView()
               } else if selectedTab == "questionmark.circle" {
                   HelpView()
               }
               
                CustomTabBar(selectedTab: $selectedTab)
           }
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
