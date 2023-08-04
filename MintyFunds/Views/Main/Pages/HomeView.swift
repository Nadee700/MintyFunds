//
//  HomeView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct HomeView: View {
    @State private var isAnimating = false
    @State private var isSavingsActive = false
    @State private var isLoanActive = false
    @State private var isMortgageActive = false
    
    var animation: Animation {
        .interpolatingSpring(stiffness: 0.5, damping: 0.5)
        .repeatForever()
        .delay(isAnimating ? .random(in: 0...1) : 0)
        .speed(isAnimating ? .random(in: 0.1...1) : 0)
    }
    
    var body: some View {
        NavigationView {
            GeometryReader { proxy in
                VStack {
                    ZStack {
                        ForEach(1 ..< 10){ i in
                            Image("img\(i % 7)")
                                .resizable()
                                .frame(width: 50, height: 50)
                                .position(
                                    x: max(.random(in: 0...proxy.size.width), 0),
                                    y: max(.random(in: 0...(proxy.size.height / 2)), 0)
                                )
                                .animation(animation)
                                .onAppear {
                                    withAnimation(Animation.interpolatingSpring(stiffness: 0.5, damping: 0.5)
                                        .repeatForever()
                                        .delay(isAnimating ? .random(in: 0...1) : 0)
                                        .speed(isAnimating ? .random(in: 0.1...1) : 0)                                                            ) {
                                            isAnimating.toggle()
                                        }
                                }
                        }
                    }.frame(height: proxy.size.height/5)
                    
                    VStack{
                        Image("logo")
                            .resizable()
                            .frame(width: 120, height: 120)
                        
                        Text("Minty Funds")
                            .font(.largeTitle)
                            .fontWeight(.heavy)
                            .padding(.top, 1)
                            .foregroundColor(Color("TitleColor"))
                        
                        Text("Empower Your Finances")
                            .font(.subheadline)
                            .frame(alignment: .center)
                            .fontWeight(.semibold)
                            .foregroundColor(Color("BlueColor"))
                            .padding(.top, 1)
                        
                        Text("Calculate, Save, and Plan with Ease!")
                            .font(.subheadline)
                            .frame(alignment: .center)
                            .fontWeight(.semibold)
                            .foregroundColor(Color("BlueColor"))
                        
                    }.padding(.bottom,12)
                    
                    VStack(spacing: 15) {
                        
                        NavigationLink {
                            LoanView()
                        } label: {
                            Text("Loan")
                                .fontWeight(.bold)
                        }
                        .padding()
                        .frame(maxWidth: proxy.size.width)
                        .background(Color("Light Purple"))
                        .cornerRadius(50)
                        .shadow(radius: 10)
                        .foregroundColor(.white)
                        
                        NavigationLink {
                            MortgageView()
                        } label: {
                            Text("Mortgage")
                                .fontWeight(.bold)
                        }
                        .padding()
                        .frame(maxWidth: proxy.size.width)
                        .background(Color("Light Purple"))
                        .cornerRadius(50)
                        .shadow(radius: 10)
                        .foregroundColor(.white)
                        
                        NavigationLink {
                            SavingsView()
                        } label: {
                            Text("Savings")
                                .fontWeight(.bold)
                        }
                        .padding()
                        .frame(maxWidth: proxy.size.width)
                        .background(Color("Light Purple"))
                        .cornerRadius(50)
                        .shadow(radius: 10)
                        .foregroundColor(.white)
                        NavigationLink {
                            HelpView()
                        } label: {
                            Image(systemName: "questionmark.bubble.fill")
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color("Light Purple"))
                        .cornerRadius(50)
                        .shadow(radius: 10)
                    }
                    .frame(width: 200)
                    .padding(.top, 2)
                    .zIndex(1)
                }
            }.background(Color("BgColor"))
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
