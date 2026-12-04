// RUN: %target-run-simple-swift | %FileCheck %s
// REQUIRES: executable_test
// REQUIRES: OS=windows-msvc

// Regression test for Foundation JIT symbol resolution on Windows.
import Foundation

let date = Date()
print(date.timeIntervalSince1970.isFinite)
// CHECK: true
