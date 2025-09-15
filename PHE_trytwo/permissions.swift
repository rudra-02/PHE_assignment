//
//  permissions.swift
//  PHE_trytwo
//
//  Created by Rudra Pruthi on 15/09/25.
//

import SwiftUI
import AVFoundation
import CoreLocation

struct permissions: View {
    @Environment(\.dismiss) var dismiss

    struct permissions{
        @State var is_approved: Bool
        let name: String
    }
    
    
    
    struct permissionIcon: View {
        let items: [String]
        var body: some View {
            VStack(alignment: .leading, spacing: 5) {
                ForEach(items, id: \.self) { item in
                    HStack(alignment: .top) {
                        Image("\(item)")
                            .font(.title)
                            .bold()
                        Text(item)
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }

    var body: some View {
        ZStack{
            VStack{
                Spacer()
                Image("permissions-graphic")
                    .resizable()
                    .opacity(0.2)
                    .scaledToFill()
                    .scaledToFit()
            }
            VStack{
                HStack{
                    Spacer()
                    Image("OneBanc-Logo")
                        .ignoresSafeArea()
                    
                }
               Spacer()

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
                VStack(alignment: .leading) {
                    Text("We need few permissions for seamless account opening journey")
                        .multilineTextAlignment(.center)
                        .font(.system(size: 20))
                        .bold()
                        .padding()
                    permissionIcon(items: ["SMS Read", "Camera", "Microphone", "Location", "Phone Identity"])
                        .padding()
                }.frame(width: 350)
                Spacer()
                
            }
            
        }
        
        ZStack(alignment:.bottomLeading){
            HStack{
                Image("light-down-curve")
                    .ignoresSafeArea()
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    permissions()
}
