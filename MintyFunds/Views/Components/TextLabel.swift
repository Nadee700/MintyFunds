//
//  TextLabel.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/23/23.
//

import SwiftUI

struct TextLabel: View {
    var title: String
    
    var body: some View {
        Label(title, systemImage: "")
            .fontWeight(.semibold)
            .foregroundColor(.gray)
            .labelStyle(.titleOnly)
            .padding(.bottom, 8)
            .padding(.top, 12)
    }
}

struct TextLabel_Previews: PreviewProvider {
    static var previews: some View {
        TextLabel(title: "yeka yaka tarindu gona")
    }
}
