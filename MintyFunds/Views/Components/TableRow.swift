//
//  TableRow.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 8/4/23.
//

import SwiftUI

struct TableRow: View {
    let month: Int
    let balance: Double
    let interestPaid: Double

    var body: some View {
        HStack {
            Text("\(month)")
            Spacer()
            Text(String(format: "Rs %.2f", balance))
            Spacer()
            Text(String(format: "Rs %.2f", interestPaid))
        }
    }
}

//struct TableRow_Previews: PreviewProvider {
//    static var previews: some View {
//        TableRow()
//    }
//}
