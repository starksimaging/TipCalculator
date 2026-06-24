//
//  ContentView.swift
//  Tip Calculator
//
//  Created by Jon Starks on 6/23/26.
//

import SwiftUI

struct ContentView: View {
    // Stores the bill amount entered by the user.
    @State private var billAmount = 0.0

    // Stores the selected tip percentage.
    @State private var tipPercentage = 20

    // The available tip percentage choices.
    private let tipPercentages = [15, 18, 20, 25]

    // Calculates the tip based on the bill and selected percentage.
    private var tipAmount: Double {
        billAmount * Double(tipPercentage) / 100
    }

    // Adds the tip to the original bill.
    private var totalAmount: Double {
        billAmount + tipAmount
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Bill") {
                    TextField(
                        "Bill amount",
                        value: $billAmount,
                        format: .currency(code: "USD")
                    )
                    .keyboardType(.decimalPad)
                }

                Section("Tip Percentage") {
                    Picker("Tip Percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self) { percentage in
                            Text("\(percentage)%")
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Summary") {
                    HStack {
                        Text("Tip Amount")
                        Spacer()
                        Text(tipAmount, format: .currency(code: "USD"))
                    }

                    HStack {
                        Text("Total Bill")
                        Spacer()
                        Text(totalAmount, format: .currency(code: "USD"))
                            .fontWeight(.bold)
                    }
                }
            }
            .navigationTitle("Tip Calculator")
        }
    }
}

#Preview {
    ContentView()
}
