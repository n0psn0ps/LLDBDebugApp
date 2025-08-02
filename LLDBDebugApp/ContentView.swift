//
//  ContentView.swift
//  LLDBDebugApp
//
//  Created by n0ps on 7/27/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("LLDB Debug Demo")
                    .font(.title)
                    .padding()

                Group {
                    Button("🖨️ 1. Run Print Statement") {
                        DebugHelper.printStatement()
                    }

                    Button("➕ 2. Do Math Operation") {
                        DebugHelper.mathOperation()
                    }

                    Button("🔪 3. Parse Array") {
                        DebugHelper.parseArray()
                    }

                    Button("©️ 4. Call C Function") {
                        DebugHelper.printCString()
                    }
                    
                    Button("♾️ 5. Run alwaysTrue()") {
                        let _ = DebugHelper.alwaysTrue()
                    }

                    Button("🟰 6. Compare Strings") {
                        DebugHelper.compareStrings("apple", "banana")
                    }
                    
        

                }

                Divider().padding()

                Text("Hook and modify function statements using lldb.")
            }
            .padding()
        }
    }
}

