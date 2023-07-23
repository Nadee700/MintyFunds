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



//  MARK: - Calculations related to the Mortgage

/* Calcualates the missing monthly payment when principalAmount, interest and terms are given
    Parmeters:
        monthlyPayment: Double             - PMT
        terms: Double                      - N
 
    Calculation for principalAmount:
        P = (PMT / R) * (1 - (1 / pow(1 + R, N)))
*/

func findMortgageLoanAmount(interest: Double, monthlyPayment: Double, termsInMonths: Double) -> Double {
    let PMT = monthlyPayment
    let R = (interest / 100.0) / 12
    let N = termsInMonths
    let P = (PMT / R) * (1 - (1 / pow(1 + R, N)))
    return P
}
