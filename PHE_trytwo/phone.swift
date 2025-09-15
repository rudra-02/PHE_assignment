//
//  phone.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct phone: View {
    @State private var userCode: String = ""
    @Environment(\.dismiss) var dismiss
    let name: String?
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
                Image("mobile-graphic")
                Spacer()
                VStack(){
                    HStack(spacing: 5){
                        Text("What's")
                            .font(.body)
                        Text("your mobile number,")
                            .bold()
                        Text(name ?? "Rajesh")
                    }.frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                    Text("Promise, we won't make")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leadingLastTextBaseline)
                        .padding()
                        .font(.system(size: 14))
                    TextField("999 999 9999", text: $userCode)
                        .onChange(of: userCode) { newValue in
                            let filtered = newValue.filter { $0.isNumber }
                            if filtered.count > 10 {
                                userCode = String(filtered.prefix(10)) // Truncate to 6 characters
                            } else if filtered != newValue {
                                userCode = filtered
                            }
                        }
                        .padding()
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .background(Color.white.opacity(0.4))
                Spacer()
                .padding()
                
                if userCode.count == 10 && containsNoNumbers(input: userCode) == false && isValidPhone(userCode){
                    NavigationLink(destination: email()) {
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

extension phone{
    func containsNoNumbers(input: String) -> Bool {
        for character in input {
            if character.isNumber {
                return false // Found a number, so it contains numbers
            }
        }
        return true // No numbers found
    }

 
        func isValidPhone(_ phone: String) -> Bool {
            let emailRegEx = "[6-9]+[0-9]+[0-9]"
            let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
            return emailPredicate.evaluate(with: phone)
        }

}




