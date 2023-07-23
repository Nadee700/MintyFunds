//
//  SavingsView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct SavingsView: View {
    
    @State private var presentValue = ""
    @State private var interest = ""
    @State private var compoundsPerYear = ""
    @State private var futureValue = ""
    @State private var NoOfYears = ""
    

    var body: some View {
        NavigationView {
            Form {
                
                HStack {
                    Button (action: {}, label: {
                        Text("Without R Contribution")
                            .frame(maxWidth: .infinity)
                    })
                    .buttonStyle(.bordered)
                    .tint(Color.brown)
                    Button (action: {}, label: {
                        Text("With R Contribution")
                            .frame(maxWidth: .infinity)
                    })
                    .buttonStyle(.bordered)
                    .tint(.mint)
                }
                
                Section("Present Value"){
                    TextField("Present Value", text: $presentValue)
                    
                }
                Section("Interest"){
                    TextField("Interest", text: $interest)
            
                }
                Section("Compounds Per Year (fixed)"){
                    TextField("Compounds Per Year (fixed)", text: $compoundsPerYear)
                    
                }
                Section("Future Value"){
                    TextField("Future Value", text: $futureValue)
                    
                }
                Section("No Of Years"){
                    TextField("No Of Years", text: $NoOfYears)
                    
                }
            
                Button(action:{}, label:{
                    Text("Submit")
                        .frame(maxWidth:.infinity)
                })
                .buttonStyle(.borderedProminent)
                .tint(.brown)
                .cornerRadius(30)
            }
//            Text("Loan View")
                .navigationTitle("Savings")
    
        }
      
    }
}

struct SavingsView_Previews: PreviewProvider {
    static var previews: some View {
        SavingsView()
    }
}
