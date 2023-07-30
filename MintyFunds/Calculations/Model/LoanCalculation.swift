//
//  LoanCalculation.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/29/23.
//

import Foundation

struct LoanCalculation: Identifiable, Codable {
    var id: UUID
    var loanAmount: String
    var interest: String
    var monthlyPayment: String
    var termsInMonths: String
    var date: Date
}

func loadLoanCalculations() -> [LoanCalculation] {
    var calculations: [LoanCalculation] = []
    if let savedCalculations = UserDefaults.standard.array(forKey: "LoanCalculations") as? [Data] {
        for savedCalculation in savedCalculations {
            do {
                let calculation = try JSONDecoder().decode(LoanCalculation.self, from: savedCalculation)
                calculations.append(calculation)
            } catch {
                print("Error decoding loan calculation: \(error)")
            }
        }
    }
    return calculations
}
