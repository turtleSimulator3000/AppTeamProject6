//
//  QuestionView.swift
//  Project6
//
//  Created by Jeffrey Hu on 3/27/26.
//

import SwiftUI

struct QuestionView: View {
    let a: String
    let b: String
    let c: String
    let d: String
    let question: String
    let answer: String
    @State var correct = false;
    @State var hidden = true;
    var body: some View {
        VStack{
            Text(question).font(.system(size: 30)).fontWeight(.bold).padding().background(
                RoundedRectangle(cornerRadius: 16).fill(Color(.systemGray6))).padding()
            HStack{
                Button(action: {
                    hidden = false;
                    if(answer == "A") {correct = true}
                    else {correct = false}
                }){
                    Text("A. " + a).font(.system(size: 20)).padding().background(
                        RoundedRectangle(cornerRadius: 16).fill(Color(.systemGray6))).padding()
                }
                Button(action: {
                    hidden = false;
                    if(answer == "B") {correct = true}
                    else {correct = false}
                }){
                    Text("B. " + b).font(.system(size: 20)).padding().background(
                        RoundedRectangle(cornerRadius: 16).fill(Color(.systemGray6))).padding()
                }
            }
            HStack{
                Button(action: {
                    hidden = false;
                    if(answer == "C") {correct = true}
                    else {correct = false}
                }){
                    Text("C. " + c).font(.system(size: 20)).padding().background(
                        RoundedRectangle(cornerRadius: 16).fill(Color(.systemGray6))).padding()
                }
                Button(action: {
                    hidden = false;
                    if(answer == "D") {correct = true}
                    else {correct = false}
                }){
                    Text("D. " + d).font(.system(size: 20)).padding().background(
                        RoundedRectangle(cornerRadius: 16).fill(Color(.systemGray6))).padding()
                }
            }
            if(!hidden){
                if(correct){
                    Text("Correct!").foregroundStyle(Color.green)
                }
                else{
                    Text("Wrong.").foregroundStyle(Color.red)
                }
            }
            
        }
        
    }
}

#Preview {
    @Previewable let a = "iueahfibgwfdikudbagfig"
    @Previewable let b = "A"
    @Previewable let c = "A"
    @Previewable let d = "A"
    @Previewable let question = "A"
    @Previewable let answer = "A"
    QuestionView(a:a, b:b, c:c, d:d, question:a, answer:answer)
}
