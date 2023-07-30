//
//  SavingsCalculations.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/23/23.
//

import Foundation

//MARK: - Calculation for missing values - savings without Regular Contributions

func findSavingsWithoutRC_PresentAmount(interest: Double, compoundsPerYear: Double, futureAmount: Double, noOfYears: Double) -> Double {

    let FV = Double(futureAmount)
    let I = Double(interest) / 100
    let N = Double(noOfYears)
    let CPY = Double(compoundsPerYear)
    let PV = Double(FV / pow(1 + (I / CPY), CPY * N))

    return PV

}
func findSavingsWithoutRC_FutureAmount(presentAmount: Double, interest: Double, compoundsPerYear: Double, noOfYears: Double) -> Double {

    let PV = Double(presentAmount)
    let I = Double(interest) / 100
    let N = Double(noOfYears)
    let CPY = Double(compoundsPerYear)
    let FV = Double(PV * (pow((1 + I / CPY), CPY * N)))

   return FV

}

func findSavingsWithoutRC_NoOfYears(presentAmount: Double, interest: Double, compoundsPerYear: Double, futureAmount: Double) -> Double {

    let PV = Double(presentAmount)
    let FV = Double(futureAmount)
    let I = Double(interest) / 100
    let CPY = Double(compoundsPerYear)
    let N = Double(log(FV / PV) / (CPY * log(1 + (I / CPY))))

    return N

}

func findSavngsWithoutRC_Interest(presentAmount: Double, compoundsPerYear: Double, futureAmount: Double, noOfYears: Double) -> Double {

    let PV = Double(presentAmount)
    let FV = Double(futureAmount)
    let CPY = Double(compoundsPerYear)
    let N = Double(noOfYears)
    let I = Double(CPY * (pow(FV / PV, (1 / (CPY * N))) - 1))

    return (I * 100)

}

//MARK: - Calculation for missing values - savings with Regular Contributions

func findSavingsWithRC_PresentAmount(BeginPaymentTime: Bool, interest: Double, compoundsPerYear: Double, futureAmount: Double, noOfYears: Double, withRCAmount: Double) -> Double {
    
    let FV = Double(futureAmount)
    let PMT = Double(withRCAmount)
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

func findSavingsWithRC_withRCAmount(BeginPaymentTime: Bool, presentAmount: Double, interest: Double, compoundsPerYear: Double, futureAmount: Double, noOfYears: Double) -> Double {

    let FV = Double(futureAmount)
    let PV = Double(presentAmount)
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

func findSavingsWithRC_FutureAmount(BeginPaymentTime: Bool, presentAmount: Double, interest: Double, compoundsPerYear: Double, noOfYears: Double, withRCAmount: Double) -> Double {

    let PMT = Double(withRCAmount)
    let I = Double(interest) / 100
    let PV = Double(presentAmount)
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

func findSavingsWithRC_NoOfYears(BeginPaymentTime: Bool, presentAmount: Double, interest: Double, compoundsPerYear: Double, futureAmount: Double, withRCAmount: Double) -> Double {

    let FV = Double(futureAmount)
    let PV = Double(presentAmount)
    let PMT = Double(withRCAmount)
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
