//
//  CustomTabBar.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct CustomTabBar: View {
    
    @Binding var selectedTab: String
    
    // Storing Each Tab Midpoints to animate it in future ...
    @State var tabPoints: [CGFloat] = []
    
    var body: some View {
        
        HStack(spacing:0){
            // Tab Bar Button ....
            
            TabBarButton(image: "house", selectedTab: $selectedTab, tabPoints: $tabPoints)
            
            TabBarButton(image: "chart.bar", selectedTab: $selectedTab, tabPoints: $tabPoints)
            
            TabBarButton(image: "circle", selectedTab: $selectedTab, tabPoints: $tabPoints)
            
            TabBarButton(image: "key", selectedTab: $selectedTab, tabPoints: $tabPoints)

            TabBarButton(image: "questionmark.circle", selectedTab: $selectedTab, tabPoints: $tabPoints)
            
        }
        .padding()
        .background(
            Color("Dark Purple")
                .clipShape(TabCurve(tabPoint:getCurvePoint() - 15))
        )
        .overlay (
            Circle()
                .fill(Color("Dark Purple"))
                .frame(width:10, height: 10)
                .offset(x: getCurvePoint() - 20 )
            , alignment: .bottomLeading
        )
        .cornerRadius(10)
        .padding(.horizontal)
        .background(Color("Light"))
    }
    // extracting point
    func getCurvePoint()->CGFloat {
        
        // If Tabpoint is empty
        if tabPoints.isEmpty {
            return 10
        }else {
            switch selectedTab {
            case "house":
                return tabPoints[4]
            case "chart.bar":
                return tabPoints[3]
            case "circle":
                return tabPoints[2]
            case "key":
                return tabPoints[1]
            default:
                return tabPoints[0]
            }
        }
    }
}

struct CustomTabBar_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
