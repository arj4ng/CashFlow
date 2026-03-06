//
//  MontlyAddView.swift
//  Projektwoche1
//
//  Created by Hendrik Puls on 06.03.26.
//

import SwiftUI
import SwiftData


struct MontlyAddView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @State private var name = ""
    @State  var amount: Double = 0.0
    @FocusState private var isKeyboardFocused: Bool
    var body: some View {
        Form {
            TextField("Kostenname", text: $name)
                .focused($isKeyboardFocused)
            
            TextField("Betrag", value: $amount, format: .number)
                .onSubmit { addCost() }
                .keyboardType(.decimalPad)
                .focused($isKeyboardFocused)
            
            Slider(value: $amount, in: 0...3000, step: 50)
            
            Button("Fixkosten hinzufügen") {
                addCost()
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .keyboardDoneToolbar {
            isKeyboardFocused = false
        }
            
        
    }
    func addCost() {
            let value = amount 
            
            let cost = MonthlyCost(name: name, amount: value)
            context.insert(cost)
            AppLog.info("Fixkosten gespeichert: \(name)")
            
            name = ""
        amount = 0.0
            dismiss()
        }
}

#Preview {
    MontlyAddView()
}
