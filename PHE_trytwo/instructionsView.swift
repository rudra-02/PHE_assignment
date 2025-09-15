//
//  instructionsView.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI

struct instructionsView: View {
    @Environment(\.dismiss) var dismiss
    struct BulletedListView: View {
        let items: [String]

        var body: some View {
            VStack(alignment: .leading, spacing: -2) {
                ForEach(items, id: \.self) { item in
                    HStack() {
                        Image(systemName: "circle.fill")
                        Text(item)
                            .padding()
                            .font(.system(size: 18))
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }

    var body: some View {
        
        ZStack{
            VStack{
                HStack{
                    Spacer()
                    Image("OneBanc-Logo")
                        .ignoresSafeArea()
                    
                }
               Spacer()
                ZStack(alignment: .bottomLeading) {
                            Color.clear

                            Image("light-down-curve")
                       
                        } .ignoresSafeArea()

            }
            
            
            VStack{
                HStack{
                    Button(action: {
                                dismiss()
                            }) {
                                Image("black-cancel")
                                    .frame(width: 30, height: 30)
                                    .background(Color.gray)
                                    .opacity(0.4)
                                    .cornerRadius(5)
                                    .padding()
                            }

                    Spacer()
                }
                Text("Are you ready?")
                    .font(.title)
                    .bold()
                    .padding()
                VStack(alignment: .leading) {
                    Text("     You should have:")
                        .padding()
                        .font(.system(size: 18))

                    BulletedListView(items: ["Original PAN card", "Aadhaar number", "Access to Aadhaar linked mobile number to get OTP", "White blank sheet & black pen"])
                    Text("Do make sure you're in a well-lit room with a plain wall in the background")
                        .padding()
                        .multilineTextAlignment(.center)
                }
                .frame(width: 350)
               
                Spacer()
                HStack{
                    Spacer()
                    NavigationLink(destination: inviteCode()) {
                        Text("Yes, I'm Ready")
                            .frame(width: 320, height: 50)
                            .font(.system(size: 18))
                            .bold()
                            .background(.indigo)
                            .foregroundColor(.white)
                            .cornerRadius(5)
                    }
                    Spacer()
                
            }
                
            }
            
            
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    instructionsView()
}
