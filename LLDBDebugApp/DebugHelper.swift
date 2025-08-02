//
//  DebugHelper.swift
//  LLDBDebugApp
//
//  Created by n0ps on 7/27/25.
//

import Foundation

struct DebugHelper {
    
    // ───────────────────────────────────────
    // Static storage for printStatement()
    // ───────────────────────────────────────
    static var debugMessage: String = ""
    @inline(never)
    static func printStatement() {
        // load into static
        debugMessage = "🖨️ This is a debug print statement."
        // you can patch debugMessage in LLDB before this line…
        print(debugMessage)
    }

    // ───────────────────────────────────────
    // Static storage for mathOperation()
    // ───────────────────────────────────────
    static var debugX: Int = 0
    static var debugY: Int = 0
    static var debugMathResult: Int = 0
    @inline(never)
    static func mathOperation() {
        // initialize statics
        debugX = 42
        debugY = 8
        // patch before computing
        debugMathResult = (debugX * debugY) + 5
        print("🧮 Math result: \(debugMathResult) (x=\(debugX), y=\(debugY))")
    }

    // ───────────────────────────────────────
    // Static storage for parseArray()
    // ───────────────────────────────────────
    static var debugFruits: [String] = []
    static var debugFruitIndex: Int = 0
    @inline(never)
    static func parseArray() {
        // load into static array
        debugFruits = ["apple", "banana", "cherry", "date"]
        // you can modify debugFruits or debugFruitIndex in LLDB
        for fruit in debugFruits {
            print("🍓 Found fruit: \(fruit)")
        }
    }

    // ───────────────────────────────────────
    // Static storage for printCString()
    // ───────────────────────────────────────
    static var debugCString: String = ""
    @inline(never)
    static func printCString() {
        guard let cStringPtr = getHelloString() else {
            print("Failed to get C string.")
            return
        }
        // bridge and store
        debugCString = String(cString: cStringPtr)
        // you can patch debugCString here if you like
        print("🧵 From C: \(debugCString)")
    }

    // ───────────────────────────────────────
    // Static storage for alwaysTrue()
    // ───────────────────────────────────────
    static var debugA: Int = 0
    static var debugB: Int = 0
    static var debugResult: Int = 0
    @inline(never)
    static func alwaysTrue() -> Bool {
        debugA = 10
        debugB = 20
        debugResult = debugA + debugB
        let isPositive = debugResult > 0
        print("🔁 alwaysTrue() evaluated to: \(isPositive) (a=\(debugA), b=\(debugB), res=\(debugResult))")
        return isPositive
    }

    // ───────────────────────────────────────
    // Static storage for compareStrings()
    // ───────────────────────────────────────
    static var debugFirst: String = ""
    static var debugSecond: String = ""
    @inline(never)
    static func compareStrings(_ a: String, _ b: String) {
        debugFirst = a
        debugSecond = b
        let areEqual = debugFirst == debugSecond
        print(
            areEqual
            ? "✅ Strings are equal: \"\(debugFirst)\" == \"\(debugSecond)\""
            : "❌ Strings are NOT equal: \"\(debugFirst)\" != \"\(debugSecond)\""
        )
    }
}
