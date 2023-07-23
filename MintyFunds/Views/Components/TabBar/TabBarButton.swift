//
//  TabBarButton.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct TabBarButton: View {
    var image: String
    @Binding var selectedTab: String
    @Binding var tabPoints: [CGFloat]
    
    var body: some View {
        
        // For getting mid point of each button for curve animation ...
        GeometryReader { reader -> AnyView in
            let midX = reader.frame(in: .global).midX   // Extracting Midpoint and storing ...
            
            DispatchQueue.main.async {
                if tabPoints.count <= 5 {  // Avoiding junk data
                    tabPoints.append(midX)
                }
            }
            
            return AnyView (
                Button(action: {
                    // Changing tab ...
                    // Spring Animation ...
                    withAnimation(.interactiveSpring(
                        response:0.6,
                        dampingFraction: 0.5,
                        blendDuration:0.5)) {
                            selectedTab = image
                        }
                }, label: {
                    // Filling the color if it' selected ...
                    
                    Image(systemName: "\(image)\(selectedTab == image ? ".fill":"")")
                        .font(.system(size:25, weight: .semibold))
                        .foregroundColor(Color(.white))
                    
                    // Lifting View ...
                    //  if its selected ...
                        .offset(y: selectedTab == image ? -10:0)
                })
                // Max Frame ....
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            )
        }
        // MaxHeight ...
        .frame(height:40)
    }
}
