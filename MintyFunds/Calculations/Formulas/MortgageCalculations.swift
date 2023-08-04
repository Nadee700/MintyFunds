//
//  MortgageCalculations.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/23/23.
//

import Foundation

//  MARK: - Calculations related to the Mortgage

/*  A           -    the future value of the investment/loan, including interest
 P           -    the principal investment amount (the initial deposit or loan amount – present value)
 R           -    the annual interest rate (e.g. 3.2% is 0.032)
 N           -    the number of times that interest is compounded per unit time (this is always monthly for the purpose of this coursework, i.e. 12 per year)
 T           -     the time the money is invested or borrowed in months
 PMT      -    the Payment
 PayPY   -    the number of payments per year
 CpY       -    the number of compound payments per year
 PmtAt    -    the payment due at the beginning or end of each period (default is END)
*/



//  MARK: - Calculations related to the Mortgage missing value - Mortage Loan Amount

/* Calcualates the missing mortage loan amount when monthlyPayment, interest and termsInMonth are given
    Parmeters:
        monthlyPayment: Double             - PMT
        terms: Double                      - N
 
    Calculation for mortageLoanAmount here
        P = (PMT / R) * (1 - (1 / pow(1 + R, N)))
*/

func findMortgageLoanAmount(interest: Double, monthlyPayment: Double, termsInMonths: Double) -> Double {
    let PMT = monthlyPayment
    let R = (interest / 100.0) / 12
    let N = termsInMonths
    let P = (PMT / R) * (1 - (1 / pow(1 + R, N)))
    return P
}

//  MARK: - Calculations related to the Mortgage missing value - Interest Value

/* Calcualates the missing monthly payment when principalAmount, interest and terms are given
    Parmeters:
        mortageLoanAmount: Double          - P
        monthlyPayment: Double             - PMT
        termsInMonths: Double              - N
    
     Calculation for Interest rete here
*/

func findMortageInterestRate(mortageLoanAmount: Double, monthlyPayment: Double, termsInMonths: Double) -> Double {
    // initial calculation
    var x = 1 + (((monthlyPayment*termsInMonths/mortageLoanAmount) - 1) / 12)
    // var x = 0.1;
    let FINANCIAL_PRECISION = Double(0.000001) // 1e-6
    
    func F(_ x: Double) -> Double { // f(x)
        // (loan * x * (1 + x)^n) / ((1+x)^n - 1) - pmt
        return Double(mortageLoanAmount * x * pow(1 + x, termsInMonths) / (pow(1+x, termsInMonths) - 1) - monthlyPayment);
    }
                        
    func FPrime(_ x: Double) -> Double { // f'(x)
        // (loan * (x+1)^(n-1) * ((x*(x+1)^n + (x+1)^n-n*x-x-1)) / ((x+1)^n - 1)^2)
        let c_derivative = pow(x+1, termsInMonths)
        return Double(mortageLoanAmount * pow(x+1, termsInMonths-1) *
            (x * c_derivative + c_derivative - (termsInMonths*x) - x - 1)) / pow(c_derivative - 1, 2)
    }
    
    while(abs(F(x)) > FINANCIAL_PRECISION) {
        x = x - F(x) / FPrime(x)
    }

    // Convert to yearly interest & Return as a percentage with two decimal fraction digits
    let R = Double(12 * x * 100)

    // if the found value for I is inf or less than zero there's no interest applied
    if R.isNaN || R.isInfinite || R < 0 {
        return 0.0;
    } else {
      /* this may return a value more than 100% for cases such as
        where payment = 2000, terms = 12, amount = 10000  <--- unreal figures */
      return R
    }
}


//  MARK: - Calculations related to the Mortgage missing value - Monthly Payment

/* Calcualates the missing monthly payment when mortgageLoanPayment, interest and termsInMonths are given
    Parmeters:
        principalAmount: Double            - P
        interest: Double                   - R
        terms: Double                      - N

    Calculation for monthly payment here
        PMT = (R * P) / (1 - pow(1 + R, -N))
 */

func findMortgageMonthlyPayment(interest: Double, mortgageLoanAmount: Double, termsInMonths: Double) -> Double {
    let R = (interest / 100.0) / 12
    let P = mortgageLoanAmount
    let N = termsInMonths
    let PMT = (R * P) / (1 - pow(1 + R, -N))
    return PMT
}


//  MARK: - Calculations related to the Mortgage missing value - Terms In Months

/* Calcualates the missing terms in months when mortageLoanAmount, interest and termsInMonths are given
    Parmeters:
        mortageLoanAmount: Double          - P
        interest: Double                   - R
        monthlyPayment: Double             - PMT

    Calculation for Terms in months here
        N = (log(D/(D-PV)) / log(1+I))
*/

//func findMortgageTermsInMonths(interest: Double, mortageLoanAmount: Double, monthlyPayment: Double) -> Int {
//    // To find the minimum monthly payment
//    let minMonthlyPayment = findMortgageMonthlyPayment(interest: interest, mortgageLoanAmount: mortageLoanAmount, termsInMonths: 1) - mortageLoanAmount
//
//    if Int(monthlyPayment) <= Int(minMonthlyPayment) {
//       return 0
//    }
//
//    let PMT = monthlyPayment
//    let P = mortageLoanAmount
//    let I = (interest / 100.0) / 12
//    let D = PMT / I
//    let N = (log(D / (D - P)) / log(1 + I))
//    return Int(N)
//}
//// To indicate runtime errors during the calculations
//    enum calculationError: Error {
//        case runtimeError(String)
//}

func findMortgageTermsInMonths(interest: Double, mortageLoanAmount: Double, monthlyPayment: Double) -> Double {
    if interest == 0 {
        // If the interest rate is 0, return 0 to avoid division by zero
        return 0
    } else {
        // Calculate the number of terms in months using the formula for loan amortization
        let monthlyInterestRate = interest / (12 * 100) // Convert annual interest rate to monthly rate
        let numerator = log(monthlyPayment) - log(monthlyPayment - (mortageLoanAmount * monthlyInterestRate))
        let denominator = log(1 + monthlyInterestRate)
        let termsInMonths = numerator / denominator
        return termsInMonths
    }
}


func amortizationSchedule(interest: Double, monthlyPayment: Double, termsInMonths: Double) -> [(month: Int, balance: Double, interestPaid: Double)] {
    var remainingBalance = findMortgageLoanAmount(interest: interest, monthlyPayment: monthlyPayment, termsInMonths: termsInMonths)
    var amortizationSchedule: [(month: Int, balance: Double, interestPaid: Double)] = []
    let R = (interest / 100.0) / 12
    
    for month in 1...Int(termsInMonths) {
        let interestPayment = remainingBalance * R
        let principalPayment = monthlyPayment - interestPayment
        remainingBalance -= principalPayment
        
        amortizationSchedule.append((month, remainingBalance, interestPayment))
    }
    
    return amortizationSchedule
}

