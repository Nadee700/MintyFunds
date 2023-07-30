//
//  SavingsHistoryView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/30/23.
//

import SwiftUI

struct SavingsHistoryView: View {
    @State private var calculations: [SavingsCalculationsModel]
    @State private var deletions: IndexSet = []
    
    init(calculations: [SavingsCalculationsModel]) {
        _calculations = State(initialValue: calculations)
    }
    
    var body: some View {
        List {
            ForEach(calculations, id: \.date) { calculation in
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: "dollarsign.circle.fill")
                        Text("Present Amount:")
                        Spacer()
                        Text("Rs \(calculation.presentAmount)")
                    }
                    HStack {
                        Image(systemName: "percent")
                        Text("Interest Rate: ")
                        Spacer()
                        Text("\(calculation.interestRate) %")
                    }
                    HStack {
                        Image(systemName: "dollarsign.circle")
                        Text("Future Amount: ")
                        Spacer()
                        Text("Rs \(calculation.futureAmount)")
                    }
                    HStack {
                        Image(systemName: "dollarsign.circle")
                        Text("Regular Contribution: ")
                        Spacer()
                        Text("Rs \(calculation.withRCAmount)")
                    }
                    
                    HStack {
                        Image(systemName: "calendar")
                        Text("Terms in Years: ")
                        Spacer()
                        Text("\(calculation.noOfYears)")
                    }
                    HStack {
                        Image(systemName: "calendar.badge.clock")
                        Text("Date: ")
                        Spacer()
                        Text("\(formatDate(calculation.date))")
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 5)
            }.onDelete(perform: deleteCalculation)
        }
        .listStyle(PlainListStyle())
        .navigationTitle("Savings History")
    }
    
    // Function to delete a calculation
    func deleteCalculation(at offsets: IndexSet) {
        deletions = offsets
        calculations.remove(atOffsets: offsets)
        
        // Also, update the UserDefaults to remove the deleted calculation
        let encodedCalculations = calculations.compactMap { try? JSONEncoder().encode($0) }
        UserDefaults.standard.set(encodedCalculations, forKey: "SavingsCalculations")
    }
    
    func formatDate(_ date: Date) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .medium
        return dateFormatter.string(from: date)
    }
}

