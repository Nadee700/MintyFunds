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
            HeaderView(title: "Yelka", subtitle: "Manika 💎")
            Text("Home")
                .navigationTitle("Home")
         
            
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
