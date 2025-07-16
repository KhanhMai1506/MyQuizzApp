//
//  ContentView.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 6/7/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var context
    
    var body: some View {
        TabView {
            PDFImportView(context: context)
                .tabItem {
                    Image(systemName: "book.pages")
                    Text("Import PDF")
                }
            
            HistoryListView()
                .tabItem {
                    Image(systemName: "list.bullet")
                    Text("Lịch sử")
                }
        }
    }
}

#Preview {
    ContentView()
}
