# Temp Assistant (SwiftUI)

A simple SwiftUI app for converting temperatures between Celsius, Fahrenheit, and Kelvin.  
Delivers **Day 19** of the *100 Days of SwiftUI* course by Paul Hudson.  
Part of my ongoing TPM learning journey exploring software architecture, Swift, and iOS development fundamentals.

---

✨ **Features**
- Enter a temperature value.
- Pick **input** and **output** units (Celsius, Fahrenheit, Kelvin).
- See conversion results update instantly as you type.
- Inline validation prevents invalid values (e.g., negative Kelvin).
- Form-based UI with segmented controls for a clean, native iOS feel.

---

🧮 **How the conversion works**

The app uses **Kelvin as a base unit** to simplify conversions:

```swift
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

This ensures consistent and accurate temperature transformations across all units.

🛠 Requirements
Xcode 16 or newer
iOS 18 simulator or device (target adjustable)
Swift 5.9+

▶️ Build & Run
Open Temp Assistant.xcodeproj
Choose an iOS simulator (e.g., iPhone 16)
Run (⌘R)

For previews:
Open ContentView.swift
Enable Canvas (⌥⌘⏎)
Resume previews (⌥⌘P)

🧩 Code Tour

ContentView

@State values: inputValue, inputUnit, outputUnit
Form with four sections:
Value: numeric text field
From: unit picker
To: output unit picker
Result: computed display
Real-time conversion via computed property result
.formatted() for localized numeric output

🔧 Customization Ideas
Add unit categories (length, volume, time)
Persist last-used units with @AppStorage
Add color themes or haptic feedback
Integrate Apple’s Measurement API for advanced unit handling

♿ Accessibility
Uses system Form, Picker, and TextField for native accessibility
Supports Dynamic Type and VoiceOver by default
Consider adding custom accessibility labels for the result output

🧠 Learning Context
This project demonstrates:
Reactive UI updates with @State and bindings
SwiftUI form composition and segmented controls
Localization-friendly numeric formatting
Stepwise architecture reasoning and clean code habits
It builds on concepts from WeSplit (Days 16–18) and reinforces fundamentals before tackling more advanced app structures.

📝 License
This project is licensed under the MIT License.
