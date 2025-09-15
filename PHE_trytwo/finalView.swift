//
//  finalView.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct finalView: View {
    var body: some View {
        ZStack{
            VStack{
                HStack{
                    NavigationLink(destination: welcomeScreen())  {
                                Image("black-cancel")
                                    .frame(width: 30, height: 30)
                                    .background(Color.gray)
                                    .opacity(0.4)
                                    .cornerRadius(5)
                                    .padding()
                            }
                    Spacer()
                    Image("OneBanc-Logo")
                        .ignoresSafeArea()
                    
                }
                
                Text("Congratulations Rajesh!")
                    .font(.system(size: 29))
                    .bold()
                    .multilineTextAlignment(.center)
                    .frame(width: 250)
                    .padding()
                Text("Welcome on-board")
                    .font(.system(size:16))
                Spacer()
             
                Image("congrats-graphic")
                    .resizable()
                    .ignoresSafeArea()

            }
            
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    finalView()
}
