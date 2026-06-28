class Solution {
    /// Memoization approach to solve the problem
    /// - Parameters:
    ///   - step: The current step in picture
    ///   - target: The step we have to reach
    ///   - array: Memoized values for each step
    /// - Returns: Number of ways to reach from step N to target
    func getStepWays(_ step: Int, _ target: Int, _ array: inout [Int]) -> Int {
        if step == target-1 || step == target-2 || array[step] != 0 {
            return array[step]
        }

        array[step] = getStepWays(step+1, target, &array) + getStepWays(step+2, target, &array)
        return array[step]
    }

    /// Tabular approach to solve the problem
    /// - Parameters:
    ///   - target: The step to reach
    ///   - array: Memoized values for each step
    /// - Returns: Number of ways to reach from step N to target
    func nonMemoGetStep(_ target: Int, _ array: inout [Int]) -> Int {
        var currStep = target - 3
        while currStep >= 0 {
            array[currStep] = array[currStep-1] + arr[currStep-2]
            currStep -= 1
        }

        return array[0]
    }

    func climbStairs(_ n: Int) -> Int {
        if n == 1 { return 1 }
        if n == 2 { return 2 }
        
        var array = [Int](repeating: 0, count: n+1)
        array[n-1] = 1
        array[n-2] = 2
        // return getStepWays(, n, &array)
        return nonMemoGetStep(n, &array)
    }
}