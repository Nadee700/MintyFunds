//
//  MortgageView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct MortgageView: View {
    
    @State private var loanAmount = ""
    @State private var interest = ""
    @State private var payment = ""
    @State private var termsInMonth = ""
    
    var body: some View {
        NavigationView {
            Form {
                
                //                HStack {
                //                    Button (action: {}, label: {
                //                        Text("Without R Contribution")
                //                            .frame(maxWidth: .infinity)
                //                    })
                //                    .buttonStyle(.bordered)
                //                    .tint(Color.brown)
                //                    Button (action: {}, label: {
                //                        Text("With R Contribution")
                //                            .frame(maxWidth: .infinity)
                //                    })
                //                    .buttonStyle(.bordered)
                //                    .tint(.mint)
                //                }
                
                Section("Loan Amount"){
                    TextField("Loan Amount", text: $loanAmount)
                    
                }
                Section("Interest"){
                    TextField("Interest", text: $interest)
                    
                }
                Section("Payment"){
                    TextField("Payment", text: $payment)
                    
                }
                Section("No of Payment"){
                    TextField("Terms in Month", text: $termsInMonth)
                    
                }
                
                Button(action:{}, label:{
                    Text("Submit")
                        .frame(maxWidth:.infinity)
                })
                .buttonStyle(.borderedProminent)
                .tint(.brown)
                .cornerRadius(30)
                .listRowInsets(EdgeInsets())
                
            }
            .navigationTitle("Mortgage")
            
        }
        
    }
    
    struct MortgageView_Previews: PreviewProvider {
        static var previews: some View {
            MortgageView()
        }
    }
}
