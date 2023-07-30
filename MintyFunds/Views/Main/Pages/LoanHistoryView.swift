//
//  LoanHistoryView.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/30/23.
//

import SwiftUI

struct LoanHistoryView: View {
    @State private var calculations: [LoanCalculation]
    @State private var deletions: IndexSet = []
    
    init(calculations: [LoanCalculation]) {
        _calculations = State(initialValue: calculations)
    }
    
    var body: some View {
        List {
            ForEach(calculations, id: \.date) { calculation in
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: "dollarsign.circle.fill")
                        Text("Loan Amount:")
                        Spacer()
                        Text("Rs \(calculation.loanAmount)")
                    }
                    HStack {
                        Image(systemName: "percent")
                        Text("Interest Rate: ")
                        Spacer()
                        Text("\(calculation.interest) %")
                    }
                    HStack {
                        Image(systemName: "dollarsign.circle")
                        Text("Monthly Payment: ")
                        Spacer()
                        Text("Rs \(calculation.monthlyPayment)")
                    }
                    HStack {
                        Image(systemName: "calendar")
                        Text("Terms in Months: ")
                        Spacer()
                        Text("\(calculation.termsInMonths)")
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
        .navigationTitle("Loan History")
    }
    
    // Function to delete a calculation
    func deleteCalculation(at offsets: IndexSet) {
        deletions = offsets
        calculations.remove(atOffsets: offsets)
        
        // Also, update the UserDefaults to remove the deleted calculation
        let encodedCalculations = calculations.compactMap { try? JSONEncoder().encode($0) }
        UserDefaults.standard.set(encodedCalculations, forKey: "LoanCalculations")
    }
    
    // Convert the date into string format
    func formatDate(_ date: Date) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .medium
        return dateFormatter.string(from: date)
    }
}

