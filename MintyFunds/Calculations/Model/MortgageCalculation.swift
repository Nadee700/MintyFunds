//
//  MortgageCalculation.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/29/23.
//

import Foundation

struct MortgageCalculation: Codable {
    var id: UUID
    var loanAmount: String
    var interestRate: String
    var monthlyPayment: String
    var termsInMonths: String
    var date: Date
}


func loadCalculations() -> [MortgageCalculation] {
    var calculations: [MortgageCalculation] = []
    if let savedCalculations = UserDefaults.standard.array(forKey: "MortgageCalculations") as? [Data] {
        for savedCalculation in savedCalculations {
            do {
                let calculation = try JSONDecoder().decode(MortgageCalculation.self, from: savedCalculation)
                calculations.append(calculation)
            } catch {
                print("Error decoding mortgage calculation: \(error)")
            }
        }
    }
    return calculations
}
