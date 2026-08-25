from typing import List, Tuple, Optional
import copy
from abc import ABC, abstractmethod


class EquationMatrix:
    def __init__(self, equations: List[List[float]], augmented: Optional[List[List[float]]] = None):
        if len(equations) == 0 or not all(len(row) == len(equations[0]) for row in equations):
            raise ValueError("Provide an NxN matrix")
        self._number_of_equations = len(equations)
        self._matrix_size = self._number_of_equations
        self._equations = copy.deepcopy(equations)
        self._row_permutation = list(range(self._number_of_equations))
        self._column_permutation = list(range(self._number_of_equations))
        self._swaps = 0

        if augmented is not None:
            if len(augmented) != self._number_of_equations:
                raise ValueError("Augmented columns must have N rows")
            if not all(len(row) == len(augmented[0]) for row in augmented) or len(augmented) == 0:
                raise ValueError(
                    "Augmented rows must have the same number of non-empty columns")

            self._augmented = copy.deepcopy(augmented)
            self._matrix_size += len(augmented[0])
        else:
            self._augmented = []

    @property
    def number_of_equations(self):
        return self._number_of_equations

    @property
    def matrix_size(self):
        return self._matrix_size

    def __getitem__(self, key):
        i, j = key
        if j < self._number_of_equations:
            return self._equations[self._row_permutation[i]][self._column_permutation[j]]
        elif j < self._matrix_size:
            return self._augmented[self._row_permutation[i]][j - self._matrix_size]
        else:
            raise IndexError("Index out of bounds")

    def __setitem__(self, key, value):
        i, j = key
        if j < self._number_of_equations:
            self._equations[self._row_permutation[i]
                            ][self._column_permutation[j]] = value
        elif j < self._matrix_size:
            self._augmented[self._row_permutation[i]
                            ][j - self._matrix_size] = value
        else:
            raise IndexError("Index out of bounds")

    def swap_rows(self, i, j):
        if i < 0 or i >= self._number_of_equations or j < 0 or j >= self.number_of_equations:
            raise IndexError("Index out of bounds")

        self._row_permutation[i], self._row_permutation[j] = self._row_permutation[j], self._row_permutation[i]
        self._swaps += 1

    def swap_columns(self, i, j):
        if i < 0 or i >= self._number_of_equations or j < 0 or j >= self._number_of_equations:
            raise IndexError("Index out of bounds")

        self._column_permutation[i], self._column_permutation[j] = self._column_permutation[j], self._column_permutation[i]
        self._swaps += 1

    def row_operation(self, i, j, factor):
        if i < 0 or i >= self._number_of_equations or j < 0 or j >= self._number_of_equations:
            raise IndexError("Index out of bounds")

        for k in range(self._matrix_size):
            self[i, k] += factor * self[j, k]


class PivotStrategy(ABC):
    @abstractmethod
    def select_pivot(self, matrix: EquationMatrix, row: int, column) -> Tuple[int, int]:
        pass


class NoPivotStrategy(PivotStrategy):
    def select_pivot(self, matrix: EquationMatrix, row: int, column: int) -> Tuple[int, int]:
        return (row, column)


class PartialPivotStrategy(PivotStrategy):
    def select_pivot(self, matrix: EquationMatrix, row: int, column: int) -> Tuple[int, int]:
        max_val = abs(matrix[row, column])
        max_row = row
        for i in range(row + 1, matrix.number_of_equations):
            if abs(matrix[i, column]) > max_val:
                max_val = abs(matrix[i, column])
                max_row = i
        return (max_row, column)


class CompletePivotStrategy(PivotStrategy):
    def select_pivot(self, matrix: EquationMatrix, row: int, column: int) -> Tuple[int, int]:
        max_val = abs(matrix[row, column])
        max_row = row
        max_column = column
        for i in range(row, matrix.number_of_equations):
            for j in range(column, matrix.number_of_equations):
                if abs(matrix[i, j]) > max_val:
                    max_val = abs(matrix[i, j])
                    max_row = i
                    max_column = j
        return (max_row, max_column)


class LinearSystemSolver:
    def __init__(self, equations: List[List[float]], strategy: Optional[PivotStrategy] = None):
        self._original_equations = copy.deepcopy(equations)
        self._strategy = strategy if strategy is not None else PartialPivotStrategy()
        self._determinant = None

    @property
    def number_of_equations(self):
        return len(self._original_equations)

    @property
    def determinant(self) -> float | None:
        if self._determinant is None:
            b = [[0.0 for _ in range(1)]
                 for _ in range(self.number_of_equations)]
            self.solve_gauss(b)
        return self._determinant

    @property
    def is_solvable(self):
        return self.determinant != 0

    def solve_gauss(self, b: List[List[float]]) -> List[List[float]] | None:
        equations = EquationMatrix(self._original_equations, b)

        for i in range(0, equations.number_of_equations - 1):
            pivot_row, pivot_column = self._strategy.select_pivot(
                equations, i, i)
            equations.swap_rows(i, pivot_row)
            equations.swap_columns(i, pivot_column)

            if abs(equations[i, i]) < 1e-10:
                self._determinant = 0

            for j in range(i + 1, equations.number_of_equations):
                factor = -equations[j, i] / equations[i, i]
                equations.row_operation(j, i, factor)

        return self._back_substitution(equations)

    @staticmethod
    def _back_substitution(equations: EquationMatrix) -> List[List[float]] | None:
        n = equations.number_of_equations
        m = equations.matrix_size - n

        x = [[0.0 for _ in range(m)] for _ in range(n)]

        for i in range(n - 1, -1, -1):
            cumulative_sum = [0.0] * m
            for j in range(i + 1, n):
                column_index = equations._column_permutation[j]
                for k in range(m):
                    cumulative_sum[k] += equations[i, j] * x[column_index][k]

            column_index = equations._column_permutation[i]
            for k in range(m):
                x[column_index][k] = (
                    equations[i, n + k] - cumulative_sum[k]) / equations[i, i]

        return x

    def solve_gauss_jordan(self, b: List[float]) -> List[float] | None:
        raise NotImplementedError

    def inverse(self) -> List[List[float]] | None:
        I = [[]]

    def gauss_jordan_elimination(self):
        raise NotImplementedError


'''
- n: int
- equations: list[list[double]]
- column_permutation: list[int]
- swaps: int
- strategy: PivotStrategy

Metódusok:
- gauss_elimination -> list[list[double]]
- gauss_jordan_elimination: list[list[double]]
- pivot_selection(strategy)
- swap_rows(i, j)
- swap_columns(i, j)
- row_operation(i, j, factor)
- is_solvable()
- back_substitution()
- solve(b: list[double]) -> list[double]
- determinant() -> int
- inverse() -> list[list[double]]
'''
