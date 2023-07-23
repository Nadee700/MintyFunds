//
//  Savings.swift
//  MintyFunds
//
//  Created by Yelka Kariywasam on 7/23/23.
//

import SwiftUI

struct Savings: View {
    @State private var selectedOption: String? = "Color"
    @State private var name: String = ""
    @State private var age: String = ""
    
    var body: some View {
        VStack {
              ControlGroup {
                  Button(action: { self.selectOption(with: "Color") }) {
                      Text("Choose Favorite Color")
                          .background(Color("Dark Purple"))
                  }
                  .foregroundColor(selectedOption == "Color" ? .blue : .primary)

                  Button(action: { self.selectOption(with: "Animal") }) {
                      Text("Choose Favorite Animal")
                  }
                  .foregroundColor(selectedOption == "Animal" ? .blue : .primary)
  
              }
              .padding()
              
              if selectedOption == "Color" {
                  colorForm
                      .transition(.opacity) // Add transition animation to the form
              } else if selectedOption == "Animal" {
                  animalForm
                      .transition(.opacity) // Add transition animation to the form
              }
              
              Spacer()
          }
          .navigationTitle("SwiftUI Example")
      }
      
      private func selectOption(with option: String) {
          withAnimation {
              selectedOption = option
          }
      }
       
       var colorForm: some View {
           Form {
               Section(header: Text("Choose your favorite color")) {
                   Text("Put your color-related fields here.")
               }
           }
       }
       
       var animalForm: some View {
           Form {
               Section(header: Text("Choose your favorite animal")) {
                   Text("Put your animal-related fields here.")
               }
           }
       }
}

struct Savings_Previews: PreviewProvider {
    static var previews: some View {
        Savings()
    }
}
