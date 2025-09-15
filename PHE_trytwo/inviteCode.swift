//
//  inviteCode.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct inviteCode: View {
    @State private var userCode: String = ""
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
                Image("invite-graphic")
                Spacer()
                VStack(){
                    HStack(spacing: 5){
                        Text("Hey, did you get the")
                            .font(.body)
                        Text("invite code?")
                            .bold()
                    }.frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                    Text("Check your work email")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leadingLastTextBaseline)
                        .padding()
                        .font(.system(size: 14))
                    TextField("Enter 6-digit invite code", text: $userCode)
                        .onChange(of: userCode) { newValue in
                            let filtered = newValue.filter { $0.isNumber }
                            if filtered.count > 6 {
                                userCode = String(filtered.prefix(6)) // Truncate to 6 characters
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
                if userCode.count == 6{
                    NavigationLink(destination: nameIn()) {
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

#Preview {
    inviteCode()
}
