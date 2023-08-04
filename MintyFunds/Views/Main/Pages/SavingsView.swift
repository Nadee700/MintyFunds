//
//  SavingsView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/22/23.
//

import SwiftUI

struct SavingsView: View {
    
    @State private var presentAmount = ""
    @State private var interest = ""
    @State private var compoundsPerYear = "12"
    @State private var futureAmount = ""
    @State private var noOfYears = ""
    @State private var withRCAmount = ""
    
    @State private var selectedOption: String? = "With_RC"
    
    @State private var isWithRC = false
    @State private var isBeginStart = false
    
    @State private var alertMessage = ""
    @State private var showAlert = false
    @State private var showHistory = false
    
    @State private var presentAmountFilled = false
    @State private var interestFilled = false
    @State private var futureAmountFilled = false
    @State private var noOfYearsFilled = false
    @State private var withRCAmountFilled = false
    
    var body: some View {
        VStack {
            List {
                VStack {
                    Toggle(isWithRC ? "With Regular Contribution" : "Without Regular Contribution", isOn: $isWithRC)
                        .fontWeight(.bold)
                    
                    if isWithRC {
                        TextField("Enter contribution", text: $withRCAmount)
                            .numbersOnly($withRCAmount, includeDecimal: true)
                            .padding(10)
                            .border(Color("Dark Purple"), width: 1)
                            .cornerRadius(400) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(withRCAmountFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: withRCAmountFilled ? 4 : 2)
                            )
                        Toggle(isBeginStart ? "Payment on start" : "Payment on End", isOn: $isBeginStart)
                    }
                }
                .padding(1)
                
                VStack(alignment: .leading, spacing: 0) {
                    
                    TextLabel(title: "Present Value [Rs]")
                    
                    TextField("Enter Present Value here", text: $presentAmount)
                        .numbersOnly($presentAmount, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(presentAmountFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: presentAmountFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Interest Rate [%]")
                    
                    TextField("Enter Interest Rate here", text: $interest)
                        .numbersOnly($interest, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(interestFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: interestFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: " Compounds Per Year [Fixed]")
                    
                    TextField("Enter compound per year", text: $compoundsPerYear)
                        .numbersOnly($compoundsPerYear, includeDecimal: true)
                        .disabled(true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color("Light Purple"), lineWidth: 2) // Add border with gray color and 1-point width
                        )
                    TextLabel(title: "Future Value [Rs]")
                    
                    TextField("Enter Future Value here", text: $futureAmount)
                        .numbersOnly($futureAmount, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(futureAmountFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: futureAmountFilled ? 4 : 2)
                        )
                    TextLabel(title: "No Of Years")
                    
                    TextField("Enter No of Years here", text: $noOfYears)
                        .numbersOnly($noOfYears, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(noOfYearsFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: noOfYearsFilled ? 4 : 2)
                        )
                }
                Button(action: SavingsCalculateButtonTapped, label: {
                    Text("Calculate Savings")
                        .fontWeight(.bold)
                        .frame(maxWidth:.infinity)
                        .padding(10)
                })
                .buttonStyle(.borderedProminent)
                .tint((Color("Light Purple")))
                .cornerRadius(30)
            }
        }
        .navigationTitle("Savings")
        
        // Show the History
        .navigationBarItems(trailing: Button("History", action: {
            showHistory = true
        }))
        .sheet(isPresented: $showHistory, content: {
            SavingsHistoryView(calculations: loadSavingsCalculations())
        })
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertMessage))
        }
        .onTapGesture {
            self.endTextEditing()
        }
    }
    
    // Reset the values when calculating the missing value
    func resetFilledValues() {
        presentAmountFilled = false
        interestFilled = false
        futureAmountFilled = false
        noOfYearsFilled = false
        withRCAmountFilled = false
    }
    
    func SavingsCalculateButtonTapped() {
        print(isWithRC)
        if (isWithRC == false) {
            let filledFieldsCount = [presentAmount, interest, futureAmount,noOfYears ].filter { !$0.isEmpty }.count
            if filledFieldsCount == 3 {
                SavingsCalculationWithoutRC()
                alertMessage = "Successfully Done"
                
                let calculation = SavingsCalculationsModel(
                    id: UUID(),
                    presentAmount: presentAmount,
                    interestRate: interest,
                    futureAmount: futureAmount,
                    noOfYears: noOfYears,
                    withRCAmount: "0",
                    date: Date()
                )
                saveCalculation(calculation)
                
            } else if filledFieldsCount == 4 {
                alertMessage = "Please keep at least one field empty."
            } else {
                alertMessage = "Please fill three fields for the Calculation "
            }
            showAlert = true
        } else {
            let filledFieldsCount = [presentAmount, interest, futureAmount,noOfYears, withRCAmount].filter { !$0.isEmpty }.count
            
            if filledFieldsCount == 4 {
                SavingsCalculationWithRC()
                alertMessage = "Successfully Done"
                
                let calculation = SavingsCalculationsModel(
                    id: UUID(),
                    presentAmount: presentAmount,
                    interestRate: interest,
                    futureAmount: futureAmount,
                    noOfYears: noOfYears,
                    withRCAmount: withRCAmount,
                    date: Date()
                )
                saveCalculation(calculation)
                
            } else if filledFieldsCount == 5 {
                alertMessage = "Please keep at least one field empty."
            } else {
                alertMessage = "Please fill four fields for the Calculation "
            }
            showAlert = true
        }
    }
    
    // Save the data into history
    func saveCalculation(_ calculation: SavingsCalculationsModel) {
        var savedCalculations = UserDefaults.standard.array(forKey: "SavingsCalculations") as? [Data] ?? []
        
        do {
            let encodedCalculation = try JSONEncoder().encode(calculation)
            savedCalculations.append(encodedCalculation)
            UserDefaults.standard.set(savedCalculations, forKey: "SavingsCalculations")
        } catch {
            print("Error encoding mortgage calculation: \(error)")
        }
    }
    
    // Savings calculation without Regular Contribution
    func SavingsCalculationWithoutRC() {
        let presentAmountValue = !presentAmount.isEmpty ? Double(presentAmount) ?? 0 : 0
        let interestValue = !interest.isEmpty ? Double(interest) ?? 0 : 0
        let compoundsPerYearValue = !compoundsPerYear.isEmpty ? Double(compoundsPerYear) ?? 0 : 0
        let futureAmountValue = !futureAmount.isEmpty ? Double(futureAmount) ?? 0 : 0
        let noOfYearsCount = !noOfYears.isEmpty ? Double(noOfYears) ?? 0 : 0
        
        if(presentAmount.isEmpty){
            let calculatedWithoutRC_PresentAmount = findSavingsWithoutRC_PresentAmount(
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                futureAmount: futureAmountValue,
                noOfYears: noOfYearsCount
            )
            // Format the calculated present amount to a string with two decimal places
            self.presentAmount = String(format: "%.2f", calculatedWithoutRC_PresentAmount)
            resetFilledValues()
            presentAmountFilled = true
            
        }else if(interest.isEmpty) {
            let calculatedWithoutRC_Interest = findSavngsWithoutRC_Interest(
                presentAmount: presentAmountValue,
                compoundsPerYear: compoundsPerYearValue,
                futureAmount: futureAmountValue,
                noOfYears: noOfYearsCount
            )
            // Format the calculated interest to a string with two decimal places
            self.interest = String(format: "%.2f", calculatedWithoutRC_Interest)
            resetFilledValues()
            interestFilled = true
            
        }else if(futureAmount.isEmpty){
            let calculatedWithoutRC_FutureAmount = findSavingsWithoutRC_FutureAmount(
                presentAmount: presentAmountValue,
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                noOfYears: noOfYearsCount
            )
            // Format the calculated future amount to a string with two decimal places
            self.futureAmount = String(format: "%.2f", calculatedWithoutRC_FutureAmount)
            resetFilledValues()
            futureAmountFilled = true
            
        }else if(noOfYears.isEmpty){
            let calculatedWithoutRC_noOfYears = findSavingsWithoutRC_NoOfYears(
                presentAmount: presentAmountValue,
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                futureAmount: futureAmountValue
            )
            // Format the calculated no of years to a string with two decimal places
            self.noOfYears = String(format: "%d", Int(round(calculatedWithoutRC_noOfYears)))
            resetFilledValues()
            noOfYearsFilled = true
        }
    }
    
    // Savings calculation with Regular Contribution
    func SavingsCalculationWithRC() {
        let presentAmountValue = !presentAmount.isEmpty ? Double(presentAmount) ?? 0 : 0
        let interestValue = !interest.isEmpty ? Double(interest) ?? 0 : 0
        let compoundsPerYearValue = !compoundsPerYear.isEmpty ? Double(compoundsPerYear) ?? 0 : 0
        let futureAmountValue = !futureAmount.isEmpty ? Double(futureAmount) ?? 0 : 0
        let noOfYearsCount = !noOfYears.isEmpty ? Double(noOfYears) ?? 0 : 0
        let withRCAmountValue = !withRCAmount.isEmpty ? Double(withRCAmount) ?? 0 : 0
        
        if(presentAmount.isEmpty){
            let calculatedWithRC_PresentAmount = findSavingsWithRC_PresentAmount(
                BeginPaymentTime: isBeginStart,
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                futureAmount: futureAmountValue,
                noOfYears: noOfYearsCount,
                withRCAmount: presentAmountValue
            )
            // Format the calculated present amount to a string with two decimal places
            self.presentAmount = String(format: "%.2f", calculatedWithRC_PresentAmount)
            resetFilledValues()
            presentAmountFilled = true
            
        }else if(withRCAmount.isEmpty) {
            let calculatedWithRC_WithRCAmount = findSavingsWithRC_withRCAmount(
                BeginPaymentTime: isBeginStart,
                presentAmount: presentAmountValue,
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                futureAmount: futureAmountValue,
                noOfYears: noOfYearsCount
            )
            // Format the calculated with RC amount to a string with two decimal places
            self.withRCAmount = String(format: "%.2f", calculatedWithRC_WithRCAmount)
            resetFilledValues()
            withRCAmountFilled = true
            
        }else if(futureAmount.isEmpty){
            let calculatedWithRC_FutureAmount = findSavingsWithRC_FutureAmount(
                BeginPaymentTime: isBeginStart,
                presentAmount: presentAmountValue,
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                noOfYears: noOfYearsCount,
                withRCAmount: withRCAmountValue
            )
            // Format the calculated future amount to a string with two decimal places
            self.futureAmount = String(format: "%.2f", calculatedWithRC_FutureAmount)
            resetFilledValues()
            futureAmountFilled = true
            
        }else if(noOfYears.isEmpty){
            let calculatedWithRC_noOfYears = findSavingsWithRC_NoOfYears(
                BeginPaymentTime: isBeginStart,
                presentAmount: presentAmountValue,
                interest: interestValue,
                compoundsPerYear: compoundsPerYearValue,
                futureAmount: futureAmountValue,
                withRCAmount: withRCAmountValue
            )
            // Format the calculated no of years to a string with two decimal places
            self.noOfYears = String(format: "%d", Int(round(calculatedWithRC_noOfYears)))
            resetFilledValues()
            noOfYearsFilled = true
        }
    }
}

struct SavingsView_Previews: PreviewProvider {
    static var previews: some View {
        SavingsView()
    }
}

