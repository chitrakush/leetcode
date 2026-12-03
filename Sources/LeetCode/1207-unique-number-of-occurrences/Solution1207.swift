// LeetCode 1207. Unique Number of Occurrences
// https://leetcode.com/problems/unique-number-of-occurrences/
// Tags: Hash Table
// Difficulty: Easy

struct Solution1207 {
    func uniqueOccurrences(_ arr: [Int]) -> Bool {
        
        var dict: [Int: Int] = [:]
        
        for element in arr {
            if let count = dict[element] {
                dict[element] = count + 1
            } else {
                dict[element] = 1
            }
        }
        
        var set = Set<Int>()
        for (_,value) in dict {
            set.insert(value)
        }
        
        return set.count == dict.count
    }
}
