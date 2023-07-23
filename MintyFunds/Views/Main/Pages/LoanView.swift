import SwiftUI

struct LoanView: View {
    
    @State private var loanAmount = ""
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
                        
                        TextLabel(title: "Loan Amount")
                        
                        TextField("Loan Amount", text: $loanAmount)
                            .numbersOnly($loanAmount, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )// Add border with gray color and 1-point width
                        
                        Label("Interest Rate", systemImage: "")
                        //   .fontDesign(.rounded)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                            .labelStyle(.titleOnly)
                            .padding(.bottom, 8)
                            .padding(.top, 10)
                        
                        TextField("Interest", text: $interest)
                            .numbersOnly($interest, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )// Add border with gray color and 1-point width
                        
                        Label("Monthly Payment", systemImage: "")
                        //   .fontDesign(.rounded)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                            .labelStyle(.titleOnly)
                            .padding(.bottom, 8)
                            .padding(.top, 10)
                        
                        TextField("Monthly Payment", text: $monthlyPayment)
                            .numbersOnly($monthlyPayment, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )// Add border with gray color and 1-point width
                        
                        
                        Label("No of Payment", systemImage: "")
                        //  .fontDesign(.rounded)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                            .labelStyle(.titleOnly)
                            .padding(.bottom, 8)
                            .padding(.top, 10)
                        
                        TextField("Terms in Months", text: $termsInMonths)
                            .numbersOnly($termsInMonths, includeDecimal: true)
                            .padding()
                            .border(Color.gray, width: 1)
                            .cornerRadius(30) // Set the corner radius to 10 to make it rounded
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 2) // Add border with gray color and 1-point width
                            )// Add border with gray color and 1-point width
                    }
                    
                    
                    
                    Button(action: submitButtonTapped, label: {
                        Text("Submit")
                            .frame(maxWidth: .infinity)
                    })
                    .buttonStyle(.borderedProminent)
                    .tint(.brown)
                    .cornerRadius(30)
                }
                .navigationTitle("Loan")
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertMessage))
            }
        }
    }
    
    func submitButtonTapped() {
        let filledFieldsCount = [loanAmount, interest, monthlyPayment, termsInMonths].filter { !$0.isEmpty }.count
        
        if filledFieldsCount == 3 {
            loanCal()
            alertMessage = "Done"
        } else if filledFieldsCount == 4 {
            alertMessage = "Not Done"
        } else {
            alertMessage = "fill atleaset 3"
        }
        
        showAlert = true
    }
    
    func loanCal () {
        
        let interestValue = !interest.isEmpty ? Double(interest) ?? 0 : 0
        let monthlyPaymentValue = !monthlyPayment.isEmpty ? Double(monthlyPayment) ?? 0 : 0
        let noOfTermsAsMonths = !termsInMonths.isEmpty ? Double(termsInMonths) ?? 0 : 0
        let loanAmountValue = !loanAmount.isEmpty ? Double(loanAmount) ?? 0 : 0
        
        if(loanAmount.isEmpty) {
            var calculatedLoan =  findLoanAmount(
                interest: interestValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            self.loanAmount = String(format: "%.2f", calculatedLoan)
            
        } else if(interest.isEmpty) {
            var calculatedInterest = findLoanInterestRate(
                loanAmount: loanAmountValue,
                monthlyPayment: monthlyPaymentValue,
                termsInMonths: noOfTermsAsMonths
            )
            self.interest = String(format: "%.2f", calculatedInterest)
            
        } else if (monthlyPayment.isEmpty) {
            var calculateMonthlyPayment = findLoanMonthlyPayment(
                interest: interestValue,
                loanAmount: loanAmountValue,
                termsInMonths:noOfTermsAsMonths
            )
            self.monthlyPayment = String(format: "%.2f", calculateMonthlyPayment)
            
        }else if (termsInMonths.isEmpty){
            var calculateTermsInMonths = findLoanTermsInMonths(
                interest: interestValue,
                loanAmount: loanAmountValue,
                monthlyPayment: monthlyPaymentValue
            )
            // Format the calculated terms in months to a string with two decimal places
            self.termsInMonths = String(format: "%.2f", calculateTermsInMonths)

        }        
    }
}

struct LoanView_Previews: PreviewProvider {
    static var previews: some View {
        LoanView()
    }
}
