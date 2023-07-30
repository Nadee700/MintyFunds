//
//  EndTextEditing.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/29/23.
//

import SwiftUI

extension View {
  func endTextEditing() {
    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                    to: nil, from: nil, for: nil)
  }
}
