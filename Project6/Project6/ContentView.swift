//
//  ContentView.swift
//  Project6
//
//  Created by Jeffrey Hu on 3/25/26.
//

import SwiftUI

struct ContentView: View {
    @State var questions: [Question] = []
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(questions){question in
                    NavigationLink(question.question, destination: QuestionView(a: question.A,b: question.B,c: question.C,d: question.D, question: question.question, answer: question.answer))
                }
            }.navigationTitle("Trivey").toolbar(content: {
                Button(action:{
                    questions.shuffle()
                }){
                    Image(systemName: "shuffle")
                }
            })
            // Add navigationTitle
            // Add shuffle button in toolbar
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            
            questions = try! JSONDecoder().decode([Question].self, from: data)
        }
    }
}

#Preview {
    ContentView()
}
