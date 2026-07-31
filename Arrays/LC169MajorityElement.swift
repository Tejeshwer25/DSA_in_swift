class Solution {
    func majorityElement(_ nums: [Int]) -> Int {
        var count = 0
        var elem = nums[0]

        for num in nums {
            if count == 0 {
                elem = num
                count += 1
            } else if num == elem {
                count += 1
            } else {
                count -= 1
            }
        }

        return elem
    }
}