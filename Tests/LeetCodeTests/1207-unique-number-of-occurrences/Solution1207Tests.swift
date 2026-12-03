import XCTest
@testable import LeetCode

final class Solution1207Tests: XCTestCase {
    func testExamples() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([1, 2, 2, 1, 1, 3]))
        XCTAssertFalse(solution.uniqueOccurrences([1, 2]))
        XCTAssertTrue(solution.uniqueOccurrences([-3, 0, 1, -3, 1, 1, 1, -3, 10, 0]))
    }

    func testSingleElement() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([1]))
        XCTAssertTrue(solution.uniqueOccurrences([0]))
        XCTAssertTrue(solution.uniqueOccurrences([-1000]))
    }

    func testAllEqualValues() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([7, 7]))
        XCTAssertTrue(solution.uniqueOccurrences([7, 7, 7, 7]))
    }

    func testAllDistinctValues() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([1, 2, 3, 4, 5]))
    }

    func testTwoValuesWithSameCountAboveOne() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([1, 1, 2, 2]))
        XCTAssertFalse(solution.uniqueOccurrences([4, 4, 4, 9, 9, 9]))
    }

    func testTwoValuesWithDifferentCounts() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([1, 1, 2]))
        XCTAssertTrue(solution.uniqueOccurrences([1, 2, 2]))
    }

    func testOnlySomeCountsCollide() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([1, 1, 1, 2, 2, 3, 3]))
        XCTAssertFalse(solution.uniqueOccurrences([1, 2, 3, 3, 3]))
    }

    func testNonAdjacentCountsCollide() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([1, 2, 2, 3]))
        XCTAssertFalse(solution.uniqueOccurrences([1, 1, 2, 3, 3]))
    }

    func testOrderDoesNotMatter() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([1, 2, 2, 3, 3, 3]))
        XCTAssertTrue(solution.uniqueOccurrences([3, 3, 3, 2, 2, 1]))
        XCTAssertTrue(solution.uniqueOccurrences([3, 2, 3, 1, 2, 3]))
    }

    func testInterleavedOccurrences() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([1, 2, 1, 2, 1]))
        XCTAssertFalse(solution.uniqueOccurrences([1, 2, 1, 2]))
    }

    func testNegativeAndPositiveAreDistinctValues() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([-1, 1]))
        XCTAssertTrue(solution.uniqueOccurrences([-1, 1, 1]))
        XCTAssertFalse(solution.uniqueOccurrences([-5, -5, 5, 5]))
    }

    func testZeroIsCountedLikeAnyOtherValue() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([0, 1]))
        XCTAssertTrue(solution.uniqueOccurrences([0, 0, 1]))
    }

    func testValueEqualToAnotherValuesCount() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences([2, 2, 1]))
        XCTAssertTrue(solution.uniqueOccurrences([1, 3, 3]))
        XCTAssertFalse(solution.uniqueOccurrences([2, 3, 3, 2]))
    }

    func testBoundaryValues() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences([-1000, 1000]))
        XCTAssertTrue(solution.uniqueOccurrences([-1000, 1000, 1000]))
        XCTAssertTrue(solution.uniqueOccurrences([-1000, -1000, 0, 0, 0, 1000]))
    }

    func testMaximumLengthAllEqual() {
        let solution = Solution1207()
        XCTAssertTrue(solution.uniqueOccurrences(Array(repeating: 1000, count: 1000)))
    }

    func testMaximumLengthAllDistinct() {
        let solution = Solution1207()
        XCTAssertFalse(solution.uniqueOccurrences(Array(-500..<500)))
    }

    func testMaximumLengthManyUniqueCounts() {
        let solution = Solution1207()
        // Values 1...43 occur 1...43 times (946 elements); -1000 fills the remaining 54.
        let arr = (1...43).flatMap { Array(repeating: $0, count: $0) } + Array(repeating: -1000, count: 54)
        XCTAssertEqual(arr.count, 1000)
        XCTAssertTrue(solution.uniqueOccurrences(arr))
    }

    func testLargeInputWithSingleCollision() {
        let solution = Solution1207()
        // Counts 1...43 are unique until a second value also occurs 43 times.
        let arr = (1...43).flatMap { Array(repeating: $0, count: $0) } + Array(repeating: -1000, count: 43)
        XCTAssertFalse(solution.uniqueOccurrences(arr))
    }
}
