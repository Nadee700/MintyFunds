//
//  BottomSheetView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/29/23.
//

import SwiftUI

struct BottomSheetView: View {
    let title: String
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            Text(title)
                .font(.largeTitle)
                .foregroundColor(.purple)
                .padding(.top)
            
            Text("Help View")
                .font(.headline)
                .foregroundColor(.purple)
            
            Image("yourImageName")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 150, height: 150)
                .padding()
            
            Text("How to use Loan calculator")
                .font(.headline)
                .padding(.top)
            
            Text("Your description goes here.")
                .foregroundColor(.purple)
            
            Spacer()
            
            Button("Close") {
                isPresented = false
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [.purple, .purple]), // You can set different variant colors here
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(10)
        }
        .padding()
        .background(Color.white)
    }
}

struct BottomSheetView_Previews: PreviewProvider {
    static var previews: some View {
        BottomSheetView(title: "Sample Title", isPresented: .constant(true))
            .previewLayout(.fixed(width: 300, height: 400))
    }
}
