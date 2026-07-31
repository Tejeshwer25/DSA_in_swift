class Solution {
    func myPow(_ x: Double, _ n: Int) -> Double {
        var x = x
        var n = n

        if n == 0 { return 1 }
        if n < 0 {
            x = 1.0/x
            n = -n
        }

        if n%2 == 0 {
            return myPow(x * x, n/2)
        } else {
            return x * myPow(x * x, n/2) 
        }
    }
}