class Root:
    @staticmethod
    def find(a, m, eps=1e-4, max_iter=1000):
        if isinstance(a, bool) or isinstance(m, bool):
            raise TypeError("a and m must be numeric (non-bool)")
        if not isinstance(a, (int, float)):
            raise TypeError("a must be a real number")
        if not isinstance(m, int):
            raise TypeError("m must be an integer")

        if a < 0:
            raise ValueError("a must be greater than or equal to 0")
        if m < 2:
            raise ValueError("m must be greater than or equal to 2")
        if a == 0:
            return 0.0

        actual = 1.0

        for _ in range(max_iter):
            
            if abs(actual ** m - a) <= eps:
                return actual
            actual = 1/m * (a / actual ** (m - 1) + (m - 1) * actual)

        raise RuntimeError("Maximum iterations exceeded")

