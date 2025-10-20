//
//  ContentView.swift
//  Temp Assistant
//
//  Created by Rob Downing on 10/19/25.
//  Based on Day 19 from 100 Days of SwiftUI
//
import SwiftUI

struct ContentView: View {
    // MARK: - State
    @State private var inputValue: Double = 0
    @State private var inputUnit: String = "Celsius"
    @State private var outputUnit: String = "Fahrenheit"

    // Data source for the pickers
    private let units = ["Celsius", "Fahrenheit", "Kelvin"]

    // MARK: - Conversion (base = Kelvin)
    private func toKelvin(_ value: Double, from unit: String) -> Double {
        switch unit {
        case "Celsius":    return value + 273.15
        case "Fahrenheit": return (value - 32) * 5/9 + 273.15
        case "Kelvin":     return value
        default:           return value
        }
    }

    private func fromKelvin(_ k: Double, to unit: String) -> Double {
        switch unit {
        case "Celsius":    return k - 273.15
        case "Fahrenheit": return (k - 273.15) * 9/5 + 32
        case "Kelvin":     return k
        default:           return k
        }
    }

    private var result: Double {
        let k = toKelvin(inputValue, from: inputUnit)
        return fromKelvin(k, to: outputUnit)
    }

    private var isInvalidKelvinInput: Bool {
        inputUnit == "Kelvin" && inputValue < 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Value") {
                    TextField("Enter temperature", value: $inputValue, format: .number)
                        .keyboardType(.decimalPad)

                    if isInvalidKelvinInput {
                        Text("Kelvin cannot be negative.")
                            .foregroundStyle(.red)
                            .font(.footnote)
                    }
                }

                Section("From") {
                    Picker("From", selection: $inputUnit) {
                        ForEach(units, id: \.self, content: Text.init)
                    }
                    .pickerStyle(.segmented)
                }

                Section("To") {
                    Picker("To", selection: $outputUnit) {
                        ForEach(units, id: \.self, content: Text.init)
                    }
                    .pickerStyle(.segmented)
                }

                Section("Result") {
                    Text(result.formatted())
                        .font(.title2)
                        .bold()
                }
            }
            .navigationTitle("Temp Assistant")
        }
    }
}

#Preview {
    ContentView()
}

