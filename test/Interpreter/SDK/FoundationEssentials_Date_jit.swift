// Regression test for FoundationEssentials symbols in the Windows JIT.
//
// RUN: %target-jit-run %s | %FileCheck %s
//
// REQUIRES: executable_test
// REQUIRES: swift_interpreter
// REQUIRES: OS=windows-msvc

import Foundation

let date = Date(timeIntervalSince1970: 0)
print(date.timeIntervalSince1970)
print((date as CustomStringConvertible).description.isEmpty)

// CHECK: 0.0
// CHECK-NEXT: false
