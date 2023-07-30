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
                    .onTapGesture {
                        self.endTextEditing()
                    }
            } else if selectedTab == "circle" {
                LoanView()
                    .onTapGesture {
                        self.endTextEditing()
                    }
            } else if selectedTab == "key" {
                SavingsView()
                    .onTapGesture {
                        self.endTextEditing()
                    }
            } else if selectedTab == "questionmark.circle" {
                HelpView()
            }
            
            if selectedTab != "house" {
                CustomTabBar(selectedTab: $selectedTab)
            }
        }.background(Color("BgColor"))
        
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
