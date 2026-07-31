class Solution {
    func setZeroes(_ matrix: inout [[Int]]) {
        var rowsToUpdate: Set<Int> = []
        var columnsToUpdate: Set<Int> = []

        let rows = matrix.count
        let cols = matrix[0].count

        for row in (0..<rows) {
            for col in (0..<cols) {
                if matrix[row][col] == 0 {
                    rowsToUpdate.insert(row)
                    columnsToUpdate.insert(col)
                }
            }
        }

        for row in rowsToUpdate {
            for col in (0..<cols) {
                matrix[row][col] = 0
            }
        }

        for col in columnsToUpdate {
            for row in (0..<rows) {
                matrix[row][col] = 0
            }
        }
    }
}