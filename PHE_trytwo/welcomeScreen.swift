//
//  welcomeScreen.swift
//  onebanc_PHE
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct welcomeScreen: View{
    var body: some View{
        NavigationView{
            ZStack{
                VStack{
                    HStack{
                        Spacer()
                        Image("OneBanc-Logo")
                            .ignoresSafeArea()
                    }

                    ZStack(alignment: .bottomLeading) {
                                Color.clear

                                Image("light-down-curve")
                           
                            } .ignoresSafeArea()

                }
                VStack{
                    Text("")
                        .padding()
                    Image("welcome-graphic")
                        .padding()
                    Text("Welcome to OneBanc!")
                        .padding()
                        .font(.system(size: 29))
                        .bold()
                    Text("Let's join hands in the journey towards financial wellness")
                        .padding()
                        .font(.body)
                        .multilineTextAlignment(.center)
                    NavigationLink(destination: instructionsView()) {
                                                Text("Get Started")
                                                    .frame(width: 120, height: 50)
                                                    .font(.system(size: 18))
                                                    .bold()
                                                    .background(.indigo)
                                                    .foregroundColor(.white)
                                                    .cornerRadius(5)
                                        }
                    Spacer()
                }
                ZStack(alignment:.bottomLeading){
                    VStack{
                        Spacer()
                        Text("Banking Partner")
                        HStack{
                            Spacer()
                            Image("kotak")
                            Spacer()
                            Image("yesbank")
                            Spacer()
                        }
                        
                    }
                }
                
            }
        }
    }
}

#Preview {
    welcomeScreen()
}
