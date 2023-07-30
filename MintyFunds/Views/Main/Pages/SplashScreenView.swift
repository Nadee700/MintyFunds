//
//  SplashScreenView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/29/23.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false
    @State private var size = 0.8
    @State private var opacity = 0.5
    
    var body: some View {
        ZStack{
            Color("BgColor")
                .ignoresSafeArea(.all, edges: .all)
            
            if isActive {
                ContentView()
                    .ignoresSafeArea(.keyboard)
            } else {
                VStack{
                    VStack{
                        Image("logo")
                            .resizable()
                            .frame(width: 180, height: 180)
                        
                        
                        Text("Minty Funds")
                            .font(.largeTitle)
                            .fontWeight(.heavy)
                            .padding(.top, 1)
                            .foregroundColor(Color("TitleColor").opacity(0.7))
                        
                        
                    }
                    .scaleEffect(size)
                    .opacity(opacity)
                    .onAppear{
                        withAnimation(.easeIn(duration: 1.2)){
                            self.size = 0.9
                            self.opacity = 1.0
                        }
                    }
                }
                
                .onAppear{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        self.isActive = true
                    }
                }
                
                VStack {
                    Spacer()
                    Text("Developed by Yelka Kariyawasam")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(Color("BlueColor"))
                        .padding(.bottom, 10)
                }
            }
        }
    }
}

struct SplashScreenView_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreenView()
    }
}
