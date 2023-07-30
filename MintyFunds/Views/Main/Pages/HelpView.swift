//
//  HelpView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct HelpItem: Identifiable {
    let id = UUID().uuidString
    let backgroundColor: Color
    let image: String
    let title: String
    let subtitle: String
    let description: String
    let formula: String
}

let HelpData = [
    
    HelpItem(backgroundColor: Color("PurpleColor").opacity(0.7), image: "mortgageHelp", title: "Mortgage Calculations", subtitle: "Mortgage Calculation Tips", description: "A mortgage calculator helps you determine the monthly payment for a home loan, considering the loan amount, interest rate, loan term, and potentially property taxes and insurance.",
             formula: "Monthly Payment = P * (r * (1+r)^n) / ((1+r)^n - 1)"),
    HelpItem(backgroundColor: Color("RoseColor").opacity(0.7), image: "loanHelp", title: "Loan Calculations", subtitle: "Loan Calculation Tips", description: "A loan calculator helps you determine the monthly payment and total interest for a given loan amount, interest rate, and loan term. The formula to calculate the monthly payment is based on the concept of the time value of money.",
             formula: "Monthly Payment = P * (r * (1+r)^n) / ((1+r)^n - 1)"),
    HelpItem(backgroundColor: Color("BlueColor").opacity(0.7), image: "savngsHelp", title: "Savings Calculations", subtitle: "Savings Calculation Tips", description: "A savings calculator helps you determine how much money you will have saved over time with regular contributions and interest.", formula: "Future Value = P * (1 + r/n)^(n*t)"),
    
]


struct HelpView: View {
    
    var screenWidth = UIScreen.main.bounds.width
    @State var xOffset: CGFloat = 0
    @State var currentPage = 0
    var lastPage = HelpData.count - 1
    var firstPage = 0
    @Namespace var namespace
    
    var body: some View {
        ZStack{
            GeometryReader { reader in
                HStack(spacing: 0) {
                    ForEach(HelpData) { helpItem in
                        HelpItemView(helpItem: helpItem)
                            .frame(width: screenWidth)
                    }
                }
                .offset(x: xOffset)
                .gesture(
                    DragGesture()
                        .onChanged({
                            value in
                            onChange(value: value)
                        })
                        .onEnded({ value in
                            onEnded(value: value)
                        })
                )
            }
            
            VStack(spacing: 20) {
                Spacer()
                ZStack {
                    HStack(spacing: 6) {
                        ForEach(0..<HelpData.count) { i in
                            if i == currentPage {
                                Capsule()
                                    .matchedGeometryEffect(id: "page", in: namespace)
                                    .frame(width: 18, height: 6)
                                    .animation(.default)
                            } else {
                                Circle()
                                    .frame(width: 6, height: 6)
                            }
                        }
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
    
    func onChange(value: DragGesture.Value) {
        xOffset = value.translation.width - (screenWidth * CGFloat(currentPage))
    }
    
    func onEnded(value: DragGesture.Value) {
        if -value.translation.width > screenWidth / 2 && currentPage < lastPage {
            currentPage += 1
        } else {
            if value.translation.width > screenWidth / 2 && currentPage > firstPage {
                currentPage -= 1
            }
        }
        withAnimation{
            xOffset = -screenWidth * CGFloat(currentPage)
        }
    }
    
    struct HelpView_Previews: PreviewProvider {
        static var previews: some View {
            HelpView()
        }
    }
    
    struct HelpItemView: View {
        var helpItem: HelpItem
        
        var body: some View {
            ZStack {
                helpItem.backgroundColor
                    .ignoresSafeArea(.all, edges: .all)
                
                VStack(spacing: 20) {
                    Image(helpItem.image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding(.top)
                        .frame(width: 280)
                    
                    VStack(spacing: 15) {
                        Text(helpItem.title)
                            .font(.system(size: 25, weight: .semibold))
                            .animation(Animation.interpolatingSpring(stiffness: 40, damping: 8))
                            .fontDesign(.rounded)
                        
                        Text(helpItem.description)
                            .font(.subheadline)
                            .animation(Animation.interpolatingSpring(stiffness: 40, damping: 8))
                            .fontDesign(.rounded)
                        
                        Text("FORMULA")
                            .font(.system(size: 15, weight: .bold))
                            .animation(Animation.interpolatingSpring(stiffness: 40, damping: 8))
                            .fontDesign(.rounded)
                        
                        Text(helpItem.formula.uppercased())
                            .font(.system(size: 13, weight: .bold))
                            .animation(Animation.interpolatingSpring(stiffness: 40, damping: 8))
                            .fontDesign(.rounded)
                    }
                    .padding(.horizontal)
                    Spacer()
                }
                .foregroundColor(.white)
                
            }
        }
    }
}
