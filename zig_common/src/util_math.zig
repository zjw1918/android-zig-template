const std = @import("std");

/// Computing intensive method 1: Calculate Fibonacci number using recursive approach
/// This is intentionally inefficient for demonstration of computing intensity
pub fn fibonacciRecursive(n: u32) u64 {
    if (n <= 1) return n;
    return fibonacciRecursive(n - 1) + fibonacciRecursive(n - 2);
}

/// Computing intensive method 2: Calculate prime numbers up to n using trial division
/// Returns the count of prime numbers found
pub fn countPrimesUpTo(n: u32) u32 {
    if (n < 2) return 0;

    var count: u32 = 0;
    var num: u32 = 2;

    while (num <= n) : (num += 1) {
        if (isPrime(num)) {
            count += 1;
        }
    }

    return count;
}

/// Helper function to check if a number is prime
fn isPrime(n: u32) bool {
    if (n < 2) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;

    var i: u32 = 3;
    while (i * i <= n) : (i += 2) {
        if (n % i == 0) return false;
    }

    return true;
}

test "fibonacci recursive" {
    try std.testing.expectEqual(@as(u64, 0), fibonacciRecursive(0));
    try std.testing.expectEqual(@as(u64, 1), fibonacciRecursive(1));
    try std.testing.expectEqual(@as(u64, 1), fibonacciRecursive(2));
    try std.testing.expectEqual(@as(u64, 55), fibonacciRecursive(10));
}

test "count primes" {
    try std.testing.expectEqual(@as(u32, 0), countPrimesUpTo(1));
    try std.testing.expectEqual(@as(u32, 4), countPrimesUpTo(10));
    try std.testing.expectEqual(@as(u32, 25), countPrimesUpTo(100));
}
