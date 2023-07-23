//
//  LoanCalculations.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/23/23.
//

import Foundation

//  MARK: - Calculations related to the missing value - Loan Amount

/* Calcualates the missing Loan Amount when interest, monthlyPayment and termsInMonths are given
    Parmeters:
        monthlyPayment: Double          - PMT
        interest: Double                - R
        termsInMonth: Double            - N

    Calculation for Loan Amount:
        P = (PMT / R) * (1 - (1 / pow(1 + R, N)))
 */

func findLoanAmount(interest: Double, monthlyPayment: Double, termsInMonths: Double) -> Double {
    let PMT = monthlyPayment
    let R = (interest / 100.0) / 12
    let N = termsInMonths
    let P = (PMT / R) * (1 - (1 / pow(1 + R, N)))
    return P
}


//  MARK: - Calculations related to the missing value - Interest Rate

/* Calcualates the missing interest value when loanAmount, monthlyPayment and termsInMonth are given
    Parmeters:
        principalAmount: Double     - P
        monthlyPayment: Double    - PMT
        terms: Double                      - N

    Calculation for interest Rate:
 */

func findLoanInterestRate(loanAmount: Double, monthlyPayment: Double, termsInMonths: Double) -> Double {
   
    var x = 1 + (((monthlyPayment*termsInMonths/loanAmount) - 1) / 12) // initial calculation
    // var x = 0.1;
    let FINANCIAL_PRECISION = Double(0.000001) // 1e-6
    
    func F(_ x: Double) -> Double { // f(x)
        // (loan * x * (1 + x)^n) / ((1+x)^n - 1) - pmt
        return Double(loanAmount * x * pow(1 + x, termsInMonths) / (pow(1+x, termsInMonths) - 1) - monthlyPayment);
    }
                        
    func FPrime(_ x: Double) -> Double { // f'(x)
        // (loan * (x+1)^(n-1) * ((x*(x+1)^n + (x+1)^n-n*x-x-1)) / ((x+1)^n - 1)^2)
        let c_derivative = pow(x+1, termsInMonths)
        return Double(loanAmount * pow(x+1, termsInMonths-1) *
            (x * c_derivative + c_derivative - (termsInMonths*x) - x - 1)) / pow(c_derivative - 1, 2)
    }
    
    while(abs(F(x)) > FINANCIAL_PRECISION) {
        x = x - F(x) / FPrime(x)
    }

    // Convert to yearly interest & Return as a percentage with two decimal fraction digits
    let R = Double(12 * x * 100)

    // if the found value for I is inf or less than zero there's no interest applied
    if R.isNaN || R.isInfinite || R < 0 {
        return 0.00;
    } else {
      /* this may return a value more than 100% for cases such as
      /// where payment = 2000, terms = 12, amount = 10000  <--- unreal figures */
      return R
    }
}


//  MARK: - Calculations related to the Loan - Monthly Payment

/* Calcualates the missing monthly payment when loanAmountValue, interest and termsInMonths are given
    Parmeters:
        loanAmount: Double              - P
        interest: Double                - R
        termsInMoths: Double            - N

 Calculation for monthly payment:
     PMT = (R * P) / (1 - pow(1 + R, -N))
 */

func findLoanMonthlyPayment(interest: Double, loanAmount: Double, termsInMonths: Double) -> Double {
    let R = (interest / 100.0) / 12
    let P = loanAmount
    let N = termsInMonths
    let PMT = (R * P) / (1 - pow(1 + R, -N))
    return PMT
}


//  MARK: - Calculations related to the Loan - Terms In Months

/* Calcualates the missing monthly payment when principalAmount, interest and terms are given
    Parmeters:
        principalAmount: Double         - P
        interest: Double                - R
        monthlyPayment: Double          - PMT

 Calculation for monthly payment:
        N = (log(D/(D-PV)) / log(1+I))
*/

//func findLoanTermsInMonths(interest: Double, loanAmount: Double, monthlyPayment: Double) -> Int {
//    // To find the minimum monthly payment
//    let minMonthlyPayment = findLoanMonthlyPayment(interest: interest, loanAmount: loanAmount, termsInMonths: 1) - loanAmount
//
//    if Int(monthlyPayment) <= Int(minMonthlyPayment) {
//        return 0
//    }
//
//    let PMT = monthlyPayment
//    let P = loanAmount
//    let I = (interest / 100.0) / 12
//    let D = PMT / I
//    let N = (log(D / (D - P)) / log(1 + I))
//    return Int(N)
//}
//
//// To indicate runtime errors during the calculations
//enum calculationErr: Error {
//    case runtimeError(String)
//}

func findLoanTermsInMonths(interest: Double, loanAmount: Double, monthlyPayment: Double) -> Double {
    if interest == 0 {
        // If the interest rate is 0, return 0 to avoid division by zero
        return 0
    } else {
        // Calculate the number of terms in months using the formula for loan amortization
        let monthlyInterestRate = interest / (12 * 100) // Convert annual interest rate to monthly rate
        let numerator = log(monthlyPayment) - log(monthlyPayment - (loanAmount * monthlyInterestRate))
        let denominator = log(1 + monthlyInterestRate)
        let termsInMonths = numerator / denominator
        return termsInMonths
    }
}
