//
//  ContentView.swift
//  Count
//
//  Created by Yukichi Sugimoto on 2026/05/02.
//

import SwiftUI

struct ContentView: View {
    
    @State var count = 0
    @State var result = ""
    @State var showResult = false
    @State var divideInput: String = ""
    
    var body: some View {
        if showResult {
            
            
            ResultView(showResult: $showResult, count: count)
        } else {
            VStack {
                Spacer()
                
                Button {
                    if let num = Int(divideInput), num != 0 {
                        count = count / num
                    }
                    showResult = true
                } label: {
                    Text("割り勘")
                        .font(.system(size: 20))
                        .padding(.vertical, 20)
                        .padding(.horizontal, 70)
                        .foregroundStyle(.white)
                        .frame(width: 200, height: 100)
                        .background(.black)
                }
                
                Text("\(count)")
                    .frame(width: 300, height: 100)
                    .font(.system(size: 48))
                    .foregroundColor(count >= 0 ? .red : .blue)
                
                Text("\(result)")
                    .frame(width: 300, height: 100)
                    .font(.system(size: 32))
                
                TextField("割る数を入力", text: $divideInput)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 200)
                
                HStack {
                    Button {
                        count = count + 50
                        if count >= 5000 {
                            result = "割り勘！"
                        } else {
                            result = ""
                        }
                    } label: {
                        Text("+")
                            .font(.system(size: 48))
                            .foregroundStyle(.white)
                            .frame(width: 100, height: 100)
                            .background(.red)
                    }
                    
                    Button {
                        count = count - 50
                        if count >= 5000 {
                            result = "割り勘！"
                        } else {
                            result = ""
                        }
                    } label: {
                        Text("ー")
                            .font(.system(size: 48))
                            .foregroundStyle(.white)
                            .frame(width: 100, height: 100)
                            .background(.blue)
                    }
                }
                .padding()
                
                Spacer() // ← VStackの中に移動
            }
        }
    }
}

#Preview {
    ContentView()
}
