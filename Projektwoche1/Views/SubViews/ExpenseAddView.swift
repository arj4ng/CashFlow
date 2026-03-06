//
//  ExpenseAddView.swift
//  Projektwoche1
//
//  Created by Hendrik Puls on 03.03.26.
//

import SwiftUI
import SwiftData

struct ExpenseAddView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State var title = ""
    @State var info = ""
    @State private var amount: Decimal  = 0.0
    @FocusState private var isKeyboardFocused: Bool
    var budget: Budget
    var body: some View {
        NavigationStack {
            Form {
                TextField("Ausgabenname", text: $title)
                    .focused($isKeyboardFocused)
                TextField("Infos", text: $info)
                    .focused($isKeyboardFocused)
                HStack{
                    Text("Wieviel Bezahlt ?")
                    TextField("Betrag", value: $amount, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($isKeyboardFocused)
                        .padding(8)
                        .background(.gray.opacity(0.3))
                        .cornerRadius(10)
                    Text("€")
                }
                
                Button("Speichern") {
                    
                    let newExpense = Expense(
                        title: title,
                        amount: NSDecimalNumber(decimal: amount).doubleValue,
                        info: info,
                        budget: budget,
                        isPaid: false
                    )
                    budget.expenses.append(newExpense)  
                    context.insert(newExpense)
                    AppLog.info("Ausgabe gespeichert: \(title)")
                    dismiss()
                
                }
            }
            .navigationTitle("Neue Ausgabe")
            .scrollDismissesKeyboard(.interactively)
            .keyboardDoneToolbar {
                isKeyboardFocused = false
            }
        }
            
        }
    }

#Preview {
    ExpenseAddView( budget: Budget(name: "Essen", plannedAmount: 400))
}
