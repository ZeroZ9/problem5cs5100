class Solution {
    func predictTheWinner(_ nums: [Int]) -> Bool {
        // function in question 9.1
        func f_i_j(i: Int, j: Int) -> Int {
            // base case i == j
            if i == j {
                return nums[i]
            }
            
            var leftmost = nums[i] - f_i_j(i: i+1, j: j)
            var rightmost = nums[j] - f_i_j(i: i, j: j - 1)
            return max(leftmost, rightmost)
        }
        
        // player one f(0,n-1)
        return f_i_j(i: 0, j: nums.count - 1) >= 0
    }
}
