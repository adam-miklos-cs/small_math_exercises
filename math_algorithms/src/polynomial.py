""" This class represents a single variable, real polynomial with a list of coefficents.
"""


class Polynomial:
    def __init__(self, coefficients):
        if len(coefficients) == 0:
            raise ValueError("Polynomial coefficient list cannot be empty")

        if not all((isinstance(coefficient, (int, float)) and not isinstance(coefficient, bool)) for coefficient in coefficients):
            raise TypeError(
                "All coefficients must be real numbers (bools are not allowed)")

        temp_coefficients = list(coefficients)
        while len(temp_coefficients) > 1 and temp_coefficients[-1] == 0:
            temp_coefficients.pop()

        self._coefficients = temp_coefficients

    def degree(self):
        return len(self._coefficients) - 1  # deg(0) = 0 not -1

    def evaluate_at(self, x):
        """ Using Horner method
        """
        result = 0
        for coefficient in reversed(self._coefficients):
            result = result * x + coefficient

        return result

    def is_null(self):
        return self.degree() == 0 and self._coefficients[0] == 0

    def copy(self):
        return Polynomial(self._coefficients)

    @staticmethod
    def gcd(a, b):
        if not isinstance(a, Polynomial) or not isinstance(b, Polynomial):
            raise TypeError(
                f"Cannot get gcd of non polynomial types")

        while not b.is_null():
            temp = b.copy()
            b = a % b
            a = temp

        return a

    @staticmethod
    def interpolate(points):

        if len(points) == 0:
            raise ValueError("Points cannot be empty")

        xs = [x for x, _ in points]
        if len(set(xs)) != len(xs):
            raise ValueError("x values must be distinct for interpolation")

        n = len(points)

        def calculate_term(i):
            xi, yi = points[i]
            result = Polynomial([1])
            for j, xj in enumerate(xs):
                if i == j:
                    continue
                result = result * Polynomial([-xj / (xi - xj), 1 / (xi - xj)])
            return result * Polynomial([yi])

        result = Polynomial([0])

        for i in range(0, n):
            result = result + calculate_term(i)

        return result

    def __eq__(self, other):
        if not isinstance(other, Polynomial):
            return False

        return self._coefficients == other._coefficients

    def __add__(self, other):
        if not isinstance(other, Polynomial):
            raise TypeError(
                f"Cannot add: right operand must be a Polynomial, not {type(other).__name__}")

        max_degree = max(self.degree(), other.degree())

        padded_self = self._coefficients + \
            [0] * (max_degree - self.degree())
        padded_other = other._coefficients + \
            [0] * (max_degree - other.degree())

        result_coefficients = [a + b for a,
                               b in zip(padded_self, padded_other)]

        return Polynomial(result_coefficients)

    def __sub__(self, other):
        if not isinstance(other, Polynomial):
            raise TypeError(
                f"Cannot subtract: right operand must be a Polynomial, not {type(other).__name__}")

        negated_other_coefficients = [
            -coefficient for coefficient in other._coefficients]

        return self + Polynomial(negated_other_coefficients)

    def __mul__(self, other):
        if not isinstance(other, Polynomial):
            raise TypeError(
                f"Cannot multiply: right operand must be a Polynomial, not {type(other).__name__}"
            )

        result_length = self.degree() + other.degree() + 1
        result_coefficients = [0] * result_length

        for i, a in enumerate(self._coefficients):
            for j, b in enumerate(other._coefficients):
                result_coefficients[i + j] += a * b

        return Polynomial(result_coefficients)

    def __divmod__(self, other):
        if not isinstance(other, Polynomial):
            raise TypeError(
                f"Cannot divide: right operand must be a Polynomial, not {type(other).__name__}"
            )

        if other.is_null():
            raise ValueError("Cannot divide with the zero polynomial")

        numerator = self.copy()
        denominator = other 
        result = Polynomial([0])

        if numerator.degree() < denominator.degree():
            return (Polynomial([0]), numerator)

        while not numerator.is_null() and numerator.degree() >= denominator.degree():
            exp = numerator.degree() - denominator.degree()
            coef = numerator.leading_coefficient / denominator.leading_coefficient
            term = Polynomial([0] * exp + [coef])
            result = result + term
            numerator = numerator - term * denominator

        return (result, numerator)

    def __floordiv__(self, other):
        return (self.__divmod__(other))[0]

    def __mod__(self, other):
        return (self.__divmod__(other))[1]

    def __str__(self):
        result = ""
        is_first_term = True
        for power, coefficient in enumerate(reversed(self._coefficients)):
            power = self.degree() - power

            if coefficient == 0:
                continue

            if is_first_term:
                if coefficient < 0:
                    result += f"-{-coefficient}"
                else:
                    result += f"{coefficient}"
                is_first_term = False
            else:
                if coefficient < 0:
                    result += f" - {-coefficient}"
                else:
                    result += f" + {coefficient}"

            if power == 1:
                result += "x"
            elif power > 1:
                result += f"x^{power}"

        return "0" if result == "" else result

    @property
    def coefficients(self):
        return list(self._coefficients)

    @property
    def leading_coefficient(self):
        return self._coefficients[-1]

    def __repr__(self):
        return f"Polynomial({self._coefficients})"

    def __neg__(self):
        return Polynomial([-c for c in self._coefficients])
