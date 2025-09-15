//
//  email.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct email: View {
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
                        Text("What's")
                            .font(.body)
                        Text("your email?")
                            .bold()
                    }.frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                    Text("We love your privacy, and privacy loves us")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leadingLastTextBaseline)
                        .padding()
                        .font(.system(size: 14))
                    TextField("Type your email here", text: $userName)
                        .keyboardType(.numberPad)
                        .onChange(of: userName) { newValue in
                        }
                        .padding()
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .background(Color.white.opacity(0.4))
                Spacer()
                .padding()
                
                
                
                if userName.count > 6 && isValidEmail(userName) {
                    NavigationLink(destination: finalView()) {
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

extension email{
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPredicate.evaluate(with: email)
    }
}

#Preview {
    email()
}
