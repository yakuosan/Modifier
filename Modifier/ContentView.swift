//
//  ContentView.swift
//  Modifier
//
//  Created by 阪上八雲 on 2026/01/28.
//

import SwiftUI

struct ContentView: View {
    @State var character="Yakuo"
    @State var job="Unity mentor"
    @State var message="コマンドを選択してください"
    
    var body: some View {
        
        
        VStack(spacing:20) {
            Text("YAKUO RPG")
                .font(.system(size:32))
                .foregroundStyle(.white)
                .fontWeight(.bold)
                .padding(.horizontal,16)
                .padding(.vertical,12)
                .background(.blue)
                .clipShape(.capsule)
            
            Image("yakuo_Image")
                .resizable()
                .scaledToFit()
                .frame(width:500,height:500)
            
            Text(message)
                .font(.headline)
                .foregroundStyle(.gray)
                .fontWeight(.medium)
            
            
                HStack(spacing: 5) {
                    Button{
                        message="敵にダメージを与えた！！"
                    }
                    label:{
                        Text("攻撃")
                            .foregroundStyle(.white)
                            .padding(15)
                            .background(.red)
                            .clipShape(.rect(cornerRadius:10))
                    }
                    Button{
                        message="守りを固めている、、、"
                    }
                    label:{
                        Text("防御")
                            .foregroundStyle(.white)
                            .padding(15)
                            .background(.blue)
                            .clipShape(.rect(cornerRadius:10))
                    }
                
                     
                            Button{
                                message="体力が回復した！！"
                            }
                            label:{
                                Text("回復")
                                    .foregroundStyle(.white)
                                    .padding(15)
                                    .background(.green)
                                    .clipShape(.rect(cornerRadius:10))
                            }
                            Button{
                                message="しかし、逃げられなかった、、、"
                            }
                            label:{
                                Text("逃げる")
                                    .foregroundStyle(.white)
                                    .padding(15)
                                    .background(.orange)
                                    .clipShape(.rect(cornerRadius:10))
                            }
                        
                    
                
            }
            
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text("NAME:").bold()
                    Text(character)
                        .fontWeight(.heavy)
                        .foregroundStyle(.black)
                        .font(.headline)
                        .padding(.horizontal,5)
                        .padding(.vertical,3)
                        .clipShape(.capsule)
                        .overlay{
                            Capsule()
                                .stroke(.black,lineWidth:1)
                        }
                    
                }
                HStack {
                    Text("JOB  :").bold()
                    Text(job)
                        .fontWeight(.heavy)
                        .foregroundStyle(.black)
                        .font(.headline)
                        .padding(.horizontal,10)
                        .padding(.vertical,6)
                        .clipShape(.capsule)
                        .overlay{
                            Capsule()
                                .stroke(.black,lineWidth:1)
                        }
                        }
                }
                
                            }
                        }
            
        }
    


#Preview {
    ContentView()
}
