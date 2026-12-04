// RUN: %target-run-simple-swift | %FileCheck %s
// REQUIRES: executable_test
// REQUIRES: OS=windows-msvc

// Reproduce swiftlang/swift#88310: Foundation's Date must be materializable
// by the Windows interpreter, including its CustomStringConvertible conformance.
import Foundation

print("hello from swift script (Foundation): \(Date())")
// CHECK: hello from swift script (Foundation):
