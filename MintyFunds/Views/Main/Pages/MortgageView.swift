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
    @State private var showHistory = false
    
    @State private var mortageLoanAmountFilled = false
    @State private var interestFilled = false
    @State private var monthlyPaymentFilled = false
    @State private var termsInMonthsFilled = false
    @State private var schedule: [(month: Int, balance: Double, interestPaid: Double)] = []
    @State private var isShowingAmortizationSheet = false

    var body: some View {
        VStack {
            Form {
                VStack(alignment: .leading, spacing: 0) {
                    
                    TextLabel(title: "Mortgage Loan Amount [Rs]")
                    
                    TextField("Enter mortgage loan amount here", text: $mortageLoanAmount)
                        .numbersOnly($mortageLoanAmount, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(mortageLoanAmountFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: mortageLoanAmountFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Interest Rate [%]")
                    
                    TextField("Enter Interest Rate", text: $interest)
                        .numbersOnly($interest, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(interestFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: interestFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Monthly Payment [Rs]")
                    
                    TextField("Enter monthly paymnet here", text: $monthlyPayment)
                        .numbersOnly($monthlyPayment, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(monthlyPaymentFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: monthlyPaymentFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Terms in months [only months]")
                    
                    TextField("Enter your months here", text: $termsInMonths)
                        .numbersOnly($termsInMonths, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(termsInMonthsFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: termsInMonthsFilled ? 4 : 2)
                        )
                }
                Button(action:mortageSubmitButtonTapped, label:{
                    Text("Calculate Mortgage")
                        .fontWeight(.bold)
                        .frame(maxWidth:.infinity)
                        .padding(10)
                })
                .buttonStyle(.borderedProminent)
                .tint((Color("Light Purple")))
                .cornerRadius(30)
                .padding(.top,10)
                
                
                Button(action:{
                    isShowingAmortizationSheet = true
                }, label:{
                    Text("Show Amortization Schedule")
                        .fontWeight(.bold)
                        .frame(maxWidth:.infinity)
                })
                .buttonStyle(.borderedProminent)
                .tint((Color("Light Purple")))
                .cornerRadius(10)
                .sheet(isPresented: $isShowingAmortizationSheet) {
                    AmortizationTable(schedule: schedule)
                }
            }
            .navigationTitle("Mortgage")
            
            // Show the History
            .navigationBarItems(trailing: Button("History", action: {
                showHistory = true
            }))
            .sheet(isPresented: $showHistory, content: {
                HistoryView(calculations: loadCalculations())
            })
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertMessage))
            }
            .onTapGesture {
                self.endTextEditing()
            }
        }
    }
    
    func mortageSubmitButtonTapped() {
        let filledFieldsCount = [mortageLoanAmount, interest, monthlyPayment, termsInMonths].filter { !$0.isEmpty }.count
        
        if filledFieldsCount == 3 {
            mortageCalculation()
            
            alertMessage = "Successfully Done"
            
            let calculation = MortgageCalculation(
                id: UUID(),
                loanAmount: mortageLoanAmount,
                interestRate: interest,
                monthlyPayment: monthlyPayment,
                termsInMonths: termsInMonths,
                date: Date()
            )
            saveCalculation(calculation)
            
        } else if filledFieldsCount == 4 {
            alertMessage = "Please keep at least one field empty."
        } else {
            alertMessage = "Please fill three fields for the Calculation "
        }
      
        showAlert = true
    }
    
    // Reset the values when calculating the missing value
    func resetFilledValues() {
        mortageLoanAmountFilled = false
        interestFilled = false
        monthlyPaymentFilled = false
        termsInMonthsFilled = false
    }
    
    // Mortgage Calculations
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
            // Format the calculated mortgage loan amount to a string with two decimal places
            self.mortageLoanAmount = String(format: "%.2f", calculatedMortageLoan)
            resetFilledValues()
            mortageLoanAmountFilled = true
            
        } else if(interest.isEmpty){
            let calculatedInterest = findMortageInterestRate(
                mortageLoanAmount: mortageLoanAmountValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated Interest to a string with two decimal places
            self.interest = String(format: "%.2f", calculatedInterest)
            resetFilledValues()
            interestFilled = true
            
        } else if(monthlyPayment.isEmpty){
            let calculatedMonthlyPayment = findMortgageMonthlyPayment(
                interest: interestValue,
                mortgageLoanAmount: mortageLoanAmountValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated monthly payment to a string with two decimal places
            self.monthlyPayment = String(format: "%.2f", calculatedMonthlyPayment)
            resetFilledValues()
            monthlyPaymentFilled = true
            
        } else if (termsInMonths.isEmpty){
            let calculatedTermsInMonths = findMortgageTermsInMonths(
                interest: interestValue,
                mortageLoanAmount: mortageLoanAmountValue,
                monthlyPayment: monthlyPaymentValue
            )
            // Format the calculated terms in months to a string with two decimal places
            self.termsInMonths = String(format: "%d", Int(round(calculatedTermsInMonths)))
            resetFilledValues()
            termsInMonthsFilled = true
        }
        
        displayAmotization()
    }
    
    func displayAmotization() {
        let mortageLoanAmountValue = !mortageLoanAmount.isEmpty ? Double(mortageLoanAmount) ?? 0 : 0
        let interestValue = !interest.isEmpty ? Double(interest) ?? 0 : 0
        let monthlyPaymentValue = !monthlyPayment.isEmpty ? Double(monthlyPayment) ?? 0 : 0
        let noOfTermsAsMonths = !termsInMonths.isEmpty ? Double(termsInMonths) ?? 0 : 0
  
        self.schedule = amortizationSchedule(
            interest: interestValue,
            monthlyPayment: monthlyPaymentValue,
            termsInMonths: noOfTermsAsMonths
        )
        
        print(schedule)
    }
    
    // Save the Data into history view
    func saveCalculation(_ calculation: MortgageCalculation) {
        var savedCalculations = UserDefaults.standard.array(forKey: "MortgageCalculations") as? [Data] ?? []
        
        do {
            let encodedCalculation = try JSONEncoder().encode(calculation)
            savedCalculations.append(encodedCalculation)
            UserDefaults.standard.set(savedCalculations, forKey: "MortgageCalculations")
        } catch {
            print("Error encoding mortgage calculation: \(error)")
        }
    }
}

struct MortgageView_Previews: PreviewProvider {
    static var previews: some View {
        MortgageView()
    }
}

