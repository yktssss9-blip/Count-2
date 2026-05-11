//
//  result.swift
//  Count
//
//  Created by Yukichi Sugimoto on 2026/05/10.
//

import SwiftUI

  struct ResultView: View {
      @Binding var showResult: Bool
    var count: Int
    var body: some View {
        VStack{
            
            Spacer()
            
            Text("一人\(count)円")
                .font(.largeTitle)
                .padding()
                .foregroundStyle(Color.black)
                .background(.red)
            
            Spacer()
            
            Button{
               showResult = false
            }label: {
                Text("戻る")
                    .font(.system(size:20))
                    .foregroundStyle(.black)
                    .frame(width: 200, height: 80)
                    .padding()
                    .clipShape(.circle)
                    .overlay(
                        Circle()
                            .stroke(.blue, lineWidth: 3)
            )
                
            }
            Spacer()
        }
        
    }
}

#Preview {
    ResultView(showResult: .constant(true), count: 1000)
}
