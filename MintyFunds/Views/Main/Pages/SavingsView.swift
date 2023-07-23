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
    @State private var noOfYears = ""
    @State private var withRC = ""
    
    @State private var selectedOption: String? = "With_RC"
    
    @State private var isTextVisible = false
    @State private var isBeginStart = false
    
    var body: some View {
        
            VStack {
                Form {
                    VStack {
                        Toggle(isTextVisible ? "With Regular Contribution" : "Without Regular Contribution", isOn: $isTextVisible)
                        
                        if isTextVisible {
                            TextField("Enter contribution", text: $withRC)
                                .numbersOnly($withRC, includeDecimal: true)
                                .padding(10)
                                .border(Color("Dark Purple"), width: 1)
                                .cornerRadius(400) // Set the corner radius to 10 to make it rounded
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color("Dark Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                                )
                            Toggle(isBeginStart ? "Payment on start" : "Payment on End", isOn: $isBeginStart)
                        }
                    }
                    .padding(1)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        
                        TextLabel(title: "Present Value [Rs]")
                        
                        TextField("Enter Present Value here", text: $presentValue)
                            .numbersOnly($presentValue, includeDecimal: true)
                            .padding()
                            .border(Color("Light Purple"), width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color("Light Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        
                        TextLabel(title: "Interest Rate [%]")
                        
                        TextField("Enter Interest Rate here", text: $interest)
                            .numbersOnly($interest, includeDecimal: true)
                            .padding()
                            .border(Color("Light Purple"), width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color("Light Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        
                        TextLabel(title: " Compounds Per Year [Fixed]")
                        
                        TextField("Enter compound per year", text: $compoundsPerYear)
                            .numbersOnly($compoundsPerYear, includeDecimal: true)
                            .padding()
                            .border(Color("Light Purple"), width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color("Light Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        TextLabel(title: "Future Value [Rs]")
                        
                        TextField("Enter Future Value here", text: $futureValue)
                            .numbersOnly($futureValue, includeDecimal: true)
                            .padding()
                            .border(Color("Light Purple"), width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color("Light Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        TextLabel(title: "No Of Years")
                        
                        TextField("Enter No of Years here", text: $noOfYears)
                            .numbersOnly($noOfYears, includeDecimal: true)
                            .padding()
                            .border(Color("Light Purple"), width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color("Light Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                            )
                    }
                    Button(action: {}, label: {
                        Text("Calculate")
                            .frame(maxWidth: .infinity)
                            .padding(10)
                    })
                    .buttonStyle(.borderedProminent)
                    .tint((Color("Light Purple")))
                    .cornerRadius(30)
                    
                }
                .navigationTitle("Savings")
            }
        }
    }
  
    
    struct SavingsView_Previews: PreviewProvider {
        static var previews: some View {
            SavingsView()
        }
    }

