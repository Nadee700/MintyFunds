//
//  SavingsCalculations.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/23/23.
//

import Foundation

//MARK: - Calculation for missing values - savings without Regular Contributions

func findSavingsWithoutRC_PresentValue(interest: Double, compoundsPerYear: Double, futureValue: Double, noOfYears: Double) -> Double {

    let FV = Double(futureValue)
    let I = Double(interest) / 100
    let N = Double(noOfYears)
    let CPY = Double(compoundsPerYear)
    let PV = Double(FV / pow(1 + (I / CPY), CPY * N))

    return PV

}
func findSavingsWithoutRC_FutureValue(presentValue: Double, interest: Double, compoundsPerYear: Double, noOfYears: Double) -> Double {

    let PV = Double(presentValue)
    let I = Double(interest) / 100
    let N = Double(noOfYears)
    let CPY = Double(compoundsPerYear)
    let FV = Double(PV * (pow((1 + I / CPY), CPY * N)))

   return FV

}

func findSavingsWithoutRC_NoOfPayments(presentValue: Double, interest: Double, compoundsPerYear: Double, futureValue: Double) -> Double {

    let PV = Double(presentValue)
    let FV = Double(futureValue)
    let I = Double(interest) / 100
    let CPY = Double(compoundsPerYear)
    let N = Double(log(FV / PV) / (CPY * log(1 + (I / CPY))))

    return N

}

func findSavngsWithoutRC_Interest(presentValue: Double, compoundsPerYear: Double, futureValue: Double, noOfYears: Double) -> Double {

    let PV = Double(presentValue)
    let FV = Double(futureValue)
    let CPY = Double(compoundsPerYear)
    let N = Double(noOfYears)
    let I = Double(CPY * (pow(FV / PV, (1 / (CPY * N))) - 1))

    return (I * 100)

}

//MARK: - Calculation for missing values - savings with Regular Contributions

func findSavingsWithRC_PresentValue(BeginPaymentTime: Bool, interest: Double, compoundsPerYear: Double, futureValue: Double, noOfYears: Double, paymentValue: Double) -> Double {
    
    let FV = Double(futureValue)
    let PMT = Double(paymentValue)
    let I = Double(interest) / 100
    let CPY = Double(compoundsPerYear)
    let N = Double(noOfYears)
    
    var PV: Double
    
    if BeginPaymentTime {
        PV = (FV - (PMT * (pow((1 + I / CPY), CPY * N) - 1) / (I / CPY)) * (1 + I / CPY)) / pow((1 + I / CPY), CPY * N)
    } else {
        PV = (FV - (PMT * (pow((1 + I / CPY), CPY * N) - 1) / (I / CPY))) / pow((1 + I / CPY), CPY * N)
    }
    
    return PV
    
}

func findSavingsWithRC_PaymentValue(BeginPaymentTime: Bool, presentValue: Double, interest: Double, compoundsPerYear: Double, futureValue: Double, noOfYears: Double) -> Double {

    let FV = Double(futureValue)
    let PV = Double(presentValue)
    let I = Double(interest) / 100
    let CPY = Double(compoundsPerYear)
    let N = Double(noOfYears)

    var PMT: Double

    if BeginPaymentTime {
        PMT = Double((FV - (PV * pow((1 + I / CPY), CPY * N))) / ((pow((1 + I / CPY), CPY * N) - 1) / (I / CPY)))
    } else {
        PMT = Double((FV - (PV * pow((1 + I / CPY), CPY * N))) / ((pow((1 + I / CPY), CPY * N) - 1) / (I / CPY)) / (1 + I / CPY))
    }

    return PMT

}

func findSavingsWith_FutureValue(BeginPaymentTime: Bool, presentValue: Double, interest: Double, compoundsPerYear: Double, noOfYears: Double, paymentValue: Double) -> Double {

    let PMT = Double(paymentValue)
    let I = Double(interest) / 100
    let PV = Double(presentValue)
    let CPY = Double(compoundsPerYear)
    let N = Double(noOfYears)

    var FV: Double = 0

    if BeginPaymentTime {
        FV = PV * pow((1 + I / CPY), CPY * N) + (PMT * (pow((1 + I / CPY), CPY * N) - 1) / (I / CPY)) * (1 + I / CPY)
    } else {
        FV = PV * pow((1 + I / CPY), CPY * N) + (PMT * (pow((1 + I / CPY), CPY * N) - 1) / (I / CPY))
    }

    return FV

}

func findSavingsWithRC_NoOfYears(BeginPaymentTime: Bool, presentValue: Double, interest: Double, compoundsPerYear: Double, futureValue: Double, paymentValue: Double) -> Double {

    let FV = Double(futureValue)
    let PV = Double(presentValue)
    let PMT = Double(paymentValue)
    let I = Double(interest) / 100
    let CPY = Double(compoundsPerYear)

    var N: Double = 0;

    if BeginPaymentTime {
        N = ((log(FV + PMT + ((PMT * CPY) / I)) - log(PV + PMT + ((PMT * CPY) / I))) / (CPY * log(1 + (I / CPY))))
    } else {
        N = Double((log(FV + ((PMT * CPY) / I)) - log(((I * PV) + (PMT * CPY)) / I)) / (CPY * log(1 + (I / CPY))))
    }

    if N.isNaN || N.isInfinite {
        return 0.0
    } else {
        return N
    }

}
