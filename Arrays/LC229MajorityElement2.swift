class Solution {
    func majorityElement(_ nums: [Int]) -> [Int] {
        if nums.count <= 1 { return [nums[0]] }

        var num1 = -1, num2 = -1
        var count1 = 0, count2 = 0
        var res = [Int]()

        for num in nums {
            if num1 == num { count1 += 1 }
            else if num2 == num { count2 += 1 }
            else if count1 == 0 {
                num1 = num
                count1 = 1
            } else if count2 == 0 {
                num2 = num
                count2 = 1
            } else {
                count1 -= 1
                count2 -= 1
            }
        }

        count1 = 0
        count2 = 0
        for num in nums {
            if num == num1 { count1 += 1 }
            else if num == num2 { count2 += 1 }
        }

        if count1 > nums.count/3 { res.append(num1) }
        if count2 > nums.count/3 { res.append(num2) }
        
        return res
    }
}