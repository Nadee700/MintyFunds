import SwiftUI

struct LoanView: View {
    
    @State private var loanAmount = ""
    @State private var interest = ""
    @State private var monthlyPayment = ""
    @State private var termsInMonths = ""
    
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var showHistory = false
    
    @State private var loanAmountFilled = false
    @State private var interestFilled = false
    @State private var monthlyPaymentFilled = false
    @State private var termsInMonthsFilled = false
    
    var body: some View {
        VStack {
            List {
                VStack(alignment: .leading, spacing: 0) {
                    
                    TextLabel(title: "Loan Amount")
                    
                    TextField("Loan Amount", text: $loanAmount)
                        .numbersOnly($loanAmount, includeDecimal: true)
                        .padding()
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(loanAmountFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: loanAmountFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Interest Rate")
                    
                    TextField("Interest", text: $interest)
                        .numbersOnly($interest, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(interestFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: interestFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Monthly Payment")
                    
                    TextField("Monthly Payment", text: $monthlyPayment)
                        .numbersOnly($monthlyPayment, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(monthlyPaymentFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: monthlyPaymentFilled ? 4 : 2)
                        )
                    
                    TextLabel(title: "Terms in Months")
                    
                    TextField("Terms in Months", text: $termsInMonths)
                        .numbersOnly($termsInMonths, includeDecimal: true)
                        .padding()
                        .border(Color("Light Purple"), width: 1)
                        .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(termsInMonthsFilled ? Color("RoseColor") : Color("Light Purple") , lineWidth: termsInMonthsFilled ? 4 : 2)
                        )
                }
                
                Button(action: submitButtonTapped, label: {
                    Text("Calculate Loan")
                        .fontWeight(.bold)
                        .frame(maxWidth:.infinity)
                        .padding(10)
                })
                .buttonStyle(.borderedProminent)
                .tint((Color("Light Purple")))
                .cornerRadius(30)
            }
            .navigationTitle("Loan")
            // Show the History
            .navigationBarItems(trailing: Button("History", action: {
                showHistory = true
            }))
            .sheet(isPresented: $showHistory, content: {
                LoanHistoryView(calculations: loadLoanCalculations())
            })
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertMessage))
            }
        } .onTapGesture {
            self.endTextEditing()
        }
    }
    
    // Reset the values when calculating the missing value
    func resetFilledValues() {
        loanAmountFilled = false
        interestFilled = false
        monthlyPaymentFilled = false
        termsInMonthsFilled = false
    }
    
    func submitButtonTapped() {
        let filledFieldsCount = [loanAmount, interest, monthlyPayment, termsInMonths].filter { !$0.isEmpty }.count
        
        if filledFieldsCount == 3 {
            loanCalculation()
            alertMessage = "Successfully Done"
            
            let calculation = LoanCalculation(
                id: UUID(),
                loanAmount: loanAmount,
                interest: interest,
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
    
    func loanCalculation () {
        
        let interestValue = !interest.isEmpty ? Double(interest) ?? 0 : 0
        let monthlyPaymentValue = !monthlyPayment.isEmpty ? Double(monthlyPayment) ?? 0 : 0
        let noOfTermsAsMonths = !termsInMonths.isEmpty ? Double(termsInMonths) ?? 0 : 0
        let loanAmountValue = !loanAmount.isEmpty ? Double(loanAmount) ?? 0 : 0
        
        if(loanAmount.isEmpty) {
            let calculatedLoan =  findLoanAmount(
                interest: interestValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated loan amount to a string with two decimal places
            self.loanAmount = String(format: "%.2f", calculatedLoan)
            resetFilledValues()
            loanAmountFilled = true
            
        } else if(interest.isEmpty) {
            let calculatedInterest = findLoanInterestRate(
                loanAmount: loanAmountValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            // Format the calculated interest to a string with two decimal places
            self.interest = String(format: "%.2f", calculatedInterest)
            resetFilledValues()
            interestFilled = true
            
        } else if (monthlyPayment.isEmpty) {
            let calculatedMonthlyPayment = findLoanMonthlyPayment(
                interest: interestValue,
                loanAmount: loanAmountValue,
                termsInMonths:noOfTermsAsMonths
            )
            // Format the calculated monthly payment to a string with two decimal places
            self.monthlyPayment = String(format: "%.2f", calculatedMonthlyPayment)
            resetFilledValues()
            monthlyPaymentFilled = true
            
        }else if (termsInMonths.isEmpty){
            let calculatedTermsInMonths = findLoanTermsInMonths(
                interest: interestValue,
                loanAmount: loanAmountValue,
                monthlyPayment: monthlyPaymentValue
            )
            // Format the calculated terms in months to a string with two decimal places
            self.termsInMonths = String(format: "%d", Int(round(calculatedTermsInMonths)))
            resetFilledValues()
            termsInMonthsFilled = true
            
        }
    }
    
    // Save the calculation data in the history
    func saveCalculation(_ calculation: LoanCalculation) {
        var savedCalculations = UserDefaults.standard.array(forKey: "LoanCalculations") as? [Data] ?? []
        
        do {
            let encodedCalculation = try JSONEncoder().encode(calculation)
            savedCalculations.append(encodedCalculation)
            UserDefaults.standard.set(savedCalculations, forKey: "LoanCalculations")
        } catch {
            print("Error encoding mortgage calculation: \(error)")
        }
    }
}

struct LoanView_Previews: PreviewProvider {
    static var previews: some View {
        LoanView()
    }
}
