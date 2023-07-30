//
//  SavingsCalculationsModel.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/30/23.
//

import Foundation

struct SavingsCalculationsModel: Codable {
    var id: UUID
    var presentAmount: String
    var interestRate: String
    var futureAmount: String
    var noOfYears: String
    var withRCAmount: String
    var date: Date
}


func loadSavingsCalculations() -> [SavingsCalculationsModel] {
    var calculations: [SavingsCalculationsModel] = []
    if let savedCalculations = UserDefaults.standard.array(forKey: "SavingsCalculations") as? [Data] {
        for savedCalculation in savedCalculations {
            do {
                let calculation = try JSONDecoder().decode(SavingsCalculationsModel.self, from: savedCalculation)
                calculations.append(calculation)
            } catch {
                print("Error decoding savings calculation: \(error)")
            }
        }
    }
    return calculations
}
