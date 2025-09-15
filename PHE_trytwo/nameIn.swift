//
//  nameIn.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI



struct nameIn: View {
    
    @State private var userName: String = ""
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack{
            Image("light-bg")
                .resizable()
                .ignoresSafeArea()
            VStack{
                HStack{
                    Button(action: {
                                dismiss()
                            }) {
                                Image("black-back")
                                    .frame(width: 30, height: 30)
                                    .background(Color.gray)
                                    .opacity(0.4)
                                    .cornerRadius(5)
                                    .padding()
                            }
                    Spacer()
                }
                Image("name-graphic")
                Spacer()
                VStack(){
                    HStack(spacing: 5){
                        Text("First up, what's")
                            .font(.body)
                        Text("your name?")
                            .bold()
                    }.frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                    Text("Let's get to know each other")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leadingLastTextBaseline)
                        .padding()
                        .font(.system(size: 14))
                    TextField("Type your name here", text: $userName)
                        .keyboardType(.numberPad)
                        .onChange(of: userName) { newValue in
                        }
                        .padding()
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .background(Color.white.opacity(0.4))
                Spacer()
                .padding()
                
                
                
                if userName.count > 2 && containsNoNumbers(input: userName){
                    NavigationLink(destination: phone(name: userName)) {
                        Text("Next")
                            .frame(width: 320, height: 50)
                            .font(.system(size: 18))
                            .bold()
                            .background(.indigo)
                            .foregroundColor(.white)
                            .cornerRadius(5)
                    }.padding()
                }
                
            }
        }
        .navigationBarBackButtonHidden(true)
    }
        
}

extension nameIn{
    func containsNoNumbers(input: String) -> Bool {
        for character in input {
            if character.isNumber {
                return false // Found a number, so it contains numbers
            }
        }
        return true // No numbers found
    }

}


#Preview {
    nameIn()
}
