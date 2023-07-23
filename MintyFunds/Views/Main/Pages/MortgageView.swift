//
//  MortgageView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct MortgageView: View {
    
 
    
    @State private var mortageLoanAmount = ""
    @State private var interest = ""
    @State private var monthlyPayment = ""
    @State private var termsInMonths = ""
    
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            VStack {
                Form {
                    VStack(alignment: .leading, spacing: 0) {
                        
                        TextLabel(title: "Loan Amount [Rs]")
                        
                        TextField("Enter loan amount here", text: $mortageLoanAmount)
                            .numbersOnly($mortageLoanAmount, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        
                        TextLabel(title: "Interest Rate [%]")
                        
                        TextField("Loan Amount", text: $interest)
                            .numbersOnly($interest, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        
                        TextLabel(title: "Monthly Payment [Rs]")
                        
                        TextField("Enter monthly paymnet here", text: $monthlyPayment)
                            .numbersOnly($monthlyPayment, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )
                        
                        TextLabel(title: "Terms in months [only months]")
                        
                        TextField("Enter your months here", text: $termsInMonths)
                            .numbersOnly($termsInMonths, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )
                    }
                        Button(action:mortageSubmitButtonTapped, label:{
                            Text("Submit")
                                .frame(maxWidth:.infinity)
                                .padding(10)
                        })
                        .buttonStyle(.borderedProminent)
                        .tint(.brown)
                        .cornerRadius(30)
                        .padding(.top,10)
                        // .listRowInsets(EdgeInsets())
                        
                    }
                    .navigationTitle("Mortgage")
                }
                .alert(isPresented: $showAlert) {
                    Alert(title: Text(alertMessage))
                    
                }
            }
        }
    
    func mortageSubmitButtonTapped() {
        let filledFieldsCount = [mortageLoanAmount, interest, monthlyPayment, termsInMonths].filter { !$0.isEmpty }.count

        if filledFieldsCount == 3 {
            mortageCalculation()
            alertMessage = "Successfully Done"
        } else if filledFieldsCount == 4 {
            alertMessage = "Not Done"
        } else {
            alertMessage = "Please fill atleast three fields "
        }

        showAlert = true
    }
    
    func mortageCalculation() {
        
        let mortageLoanAmountValue = !mortageLoanAmount.isEmpty ? Double(mortageLoanAmount) ?? 0 : 0
        let interestValue = !interest.isEmpty ? Double(interest) ?? 0 : 0
        let monthlyPaymentValue = !monthlyPayment.isEmpty ? Double(monthlyPayment) ?? 0 : 0
        let noOfTermsAsMonths = !termsInMonths.isEmpty ? Double(termsInMonths) ?? 0 : 0
       
        if(mortageLoanAmount.isEmpty) {
            let calculatedMortageLoan =  findMortgageLoanAmount(
                interest: interestValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated loan amount to a string with two decimal places
            self.mortageLoanAmount = String(format: "%.2f", calculatedMortageLoan)

        } else if(interest.isEmpty){
            let calculatedInterest = findMortageInterestRate(
                mortageLoanAmount: mortageLoanAmountValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated Interest to a string with two decimal places
            self.interest = String(format: "%.2f", calculatedInterest)
            
        } else if(monthlyPayment.isEmpty){
            let calculatedMonthlyPayment = findMortgageMonthlyPayment(
                interest: interestValue,
                mortgageLoanAmount: mortageLoanAmountValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated loan amount to a string with two decimal places
            self.monthlyPayment = String(format: "%.2f", calculatedMonthlyPayment)
            
        } else if (termsInMonths.isEmpty){
            let calculatedTermsInMonths = findMortgageTermsInMonths(
                interest: interestValue,
                mortageLoanAmount: mortageLoanAmountValue,
                monthlyPayment: monthlyPaymentValue
            )
            // Format the calculated loan amount to a string with two decimal places
            self.termsInMonths = String(format: "%.2f", calculatedTermsInMonths)
        }

    }
    
}
struct MortgageView_Previews: PreviewProvider {
    static var previews: some View {
        MortgageView()
    }
}

