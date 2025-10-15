//
//  StoryView.swift
//  Word Play
//
//  Created by Katherine Pizzirusso on 10/10/25.
//

import SwiftUI

struct StoryView: View {
    let words : Words
    var body: some View {
        Text(writeStory())
    }
    func writeStory() -> String {
        return "My absolute favorite \(words.noun0) in the whole, \(words.adjective0) world is pink. " + "Everything I wear is pink, from my head down to my \(words.partofthebodyplural). " + "I eat, sleep, and \(words.verb) pink! " + "I redecorated my room with pink wallpaper, pink carpeting, and pink \(words.pluralnoun0). " + "I cover all my school \(words.pluralnoun1) in pink paper and use only pink \(words.pluralnoun2) to write my homework. " + "I even got permission from the \(words.adjective1) principal to paint my locker pink! " + "I can't wait until I turn \(words.number) years old and get my \(words.adjective2) license because I've been saving up money to buy a hot pink convertible \(words.noun1)! " + "It will be so \(words.adjective3). " + "Maybe one day I'll have a/an \(words.adjective4) pink house, too! " + "Then there will be no doubt in anyone's \(words.noun2) that pink is my favorite color in the whole, wide \(words.noun3)!"
    }
}

#Preview {
    StoryView(words: Words())
}
