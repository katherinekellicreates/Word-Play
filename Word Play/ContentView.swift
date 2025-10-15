//
//  ContentView.swift
//  Word Play
//
//  Created by Katherine Pizzirusso on 10/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var words = Words()
    var body: some View {
        NavigationView {
            VStack {
                Text("Please enter the requested words below")
                HStack {
                    CustomTextField(placeholder: "noun", variable: $words.noun0)
                    CustomTextField(placeholder: "noun", variable: $words.noun1)
                    CustomTextField(placeholder: "noun", variable: $words.noun2)
                    CustomTextField(placeholder: "noun", variable: $words.noun3)
                }
                HStack {
                    
                    CustomTextField(placeholder: "plural noun", variable: $words.pluralnoun0)
                    CustomTextField(placeholder: "plural noun", variable: $words.pluralnoun1)
                    CustomTextField(placeholder: "plural noun", variable: $words.pluralnoun2)
                }
                HStack {
                    CustomTextField(placeholder: "verb", variable: $words.verb)
                    CustomTextField(placeholder: "number", variable: $words.number)
                }
                HStack {
                    CustomTextField(placeholder: "adjective", variable: $words.adjective0)
                    CustomTextField(placeholder: "adjective", variable: $words.adjective1)
                    CustomTextField(placeholder: "adjective", variable: $words.adjective2)
                }
                HStack {
                    CustomTextField(placeholder: "adjective", variable: $words.adjective3)
                    CustomTextField(placeholder: "adjective", variable: $words.adjective4)
                }
                HStack {
                    CustomTextField(placeholder: "part of the body (plural)", variable: $words.partofthebodyplural)
                }
                Spacer()
                NavigationLink("Next", destination: StoryView(words: words))
                }
            }
            .navigationTitle("Word Play")
        }
    }

#Preview {
    ContentView()
}

struct Words {
    var noun0 = ""
    var noun1 = ""
    var noun2 = ""
    var noun3 = ""
    
    var partofthebodyplural = ""
    var pluralnoun0 = ""
    var pluralnoun1 = ""
    var pluralnoun2 = ""
    var verb = ""
    var number = ""
    
    var adjective0 = ""
    var adjective1 = ""
    var adjective2 = ""
    var adjective3 = ""
    var adjective4 = ""
}

struct CustomTextField: View {
    let placeholder : String
    let variable: Binding<String>
    var body: some View {
        TextField(placeholder, text: variable)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .autocapitalization(.none)
    }
}
