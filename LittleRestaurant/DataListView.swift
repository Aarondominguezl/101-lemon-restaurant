// xcode: set sdk=iOS

//
//  DataListView.swift
//  
//
//  Created by Aaron Dominguez Lopez on 12/5/26.
//

import SwiftUI

struct DataListView: View {
    //Logic
    let studentsList:[String] = ["Tim","Aaron", "Mark", "Cole", "Leo"]
    let sportList:[String] = ["Soccer", "Basketball", "Baseball", "Tennis", "Swimming"]
    
    var body: some View {
        List {
            Section(header: Text("Students")){
                ForEach(studentsList, id:\.self) { student in
                    Text(student)
                }
            }
            Section(header: Text("Favorite Sports")){
                ForEach(sportList, id: \.self) { sport in
                    Text(sport)
                }
                
            }
        }
    }
}

#Preview {
    DataListView()
}
