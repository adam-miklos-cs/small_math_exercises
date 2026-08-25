import pytest
from src.polynomial import Polynomial


def test_polynomial_initialization():
    p = Polynomial([1, 2, 3])

    assert p.coefficients == [1, 2, 3]

    with pytest.raises(ValueError):
        Polynomial([])

    with pytest.raises(TypeError):
        Polynomial(["a", "b"])


def test_polynomial_degree():
    p1 = Polynomial([0])
    p2 = Polynomial([1])
    p3 = Polynomial([1, 5])
    p4 = Polynomial([2, 3, 1, -4])

    assert p1.degree() == 0
    assert p2.degree() == 0
    assert p3.degree() == 1
    assert p4.degree() == 3


def test_polynomial_evaluation():
    p1 = Polynomial([0])
    p2 = Polynomial([0, 1])
    p3 = Polynomial([1, 5])
    p4 = Polynomial([2, 3, 1, -4])

    assert p1.evaluate_at(2) == 0
    assert p2.evaluate_at(3) == 3
    assert p3.evaluate_at(3) == 16
    assert p4.evaluate_at(1) == 2


def test_polynomial_is_null():
    assert Polynomial([0]).is_null() == True
    assert Polynomial([1, 5, 6]).is_null() == False


def test_polynomial_gcd():
    p1 = Polynomial([5])
    p2 = Polynomial([0])
    p3 = Polynomial([-1, 1])
    p4 = Polynomial([-1, 0, 1])

    assert Polynomial.gcd(p1, p2) == Polynomial([5])
    assert Polynomial.gcd(p3, p4) == p3


def test_polynomial_interpolation():
    assert Polynomial.interpolate([(0, 0)]) == Polynomial([0])
    assert Polynomial.interpolate([(1, 1)]) == Polynomial([1])
    assert Polynomial.interpolate([(1, 1), (2, 0)]) == Polynomial([2, -1])
    assert Polynomial.interpolate([(1, 1), (2, 0), (3, 99)]) == Polynomial([102, -151, 50])


def test_polynomial_equality():
    p1 = Polynomial([0])
    p2 = Polynomial([0])
    p3 = Polynomial([2, 3, 1, -4])
    p4 = Polynomial([2, 3, 1, -4])

    assert (p1 == p2) == True
    assert (p3 == p4) == True
    assert (p1 == p3) == False
    assert (p1 != p3) == True


def test_polynomial_addition():
    p1 = Polynomial([0])
    p2 = Polynomial([1])
    p3 = Polynomial([1, 5])
    p4 = Polynomial([2, 3, 1, -4])

    assert p1 + p2 == Polynomial([1])
    assert p3 + p4 == Polynomial([3, 8, 1, -4])


def test_polynomial_subtraction():
    p1 = Polynomial([0])
    p2 = Polynomial([1])
    p3 = Polynomial([1, 5])
    p4 = Polynomial([2, 3, 1, -4])

    assert p1 - p2 == Polynomial([-1])
    assert p3 - p4 == Polynomial([-1, 2, -1, 4])


def test_polynomial_multiplication():
    p1 = Polynomial([0])
    p2 = Polynomial([1])
    p3 = Polynomial([1, 5])
    p4 = Polynomial([2, 3, 1, -4])

    assert p1 * p2 == Polynomial([0])
    assert p3 * p4 == Polynomial([2, 13, 16, 1, -20])


def test_polynomial_division():
    p1 = Polynomial([5])
    p2 = Polynomial([0])
    p3 = Polynomial([5, 15, 25])
    p4 = Polynomial([3, 5])

    with pytest.raises(ValueError):
        assert divmod(p1, p2)

    assert divmod(p3, p1) == (Polynomial([1, 3, 5]), Polynomial([0]))
    assert divmod(p3, p4) == (Polynomial([0, 5]), Polynomial([5]))

    assert p3 // p1 == Polynomial([1, 3, 5])
    assert p3 % p1 == Polynomial([0])


def test_polynomial_print():
    p1 = Polynomial([0])
    p2 = Polynomial([0, 1])
    p3 = Polynomial([1, 5])
    p4 = Polynomial([2, 3, 1, -4])

    assert str(p1) == "0"
    assert str(p2) == "1x"
    assert str(p3) == "5x + 1"
    assert str(p4) == "-4x^3 + 1x^2 + 3x + 2"


# GPT generated test cases
def test_ctor_trims_trailing_zeros():
    assert Polynomial([0, 0, 0]).coefficients == [0]
    assert Polynomial([1, 2, 0, 0]).coefficients == [1, 2]


def test_equality_ignores_trailing_zeros():
    assert Polynomial([1, 2, 0, 0]) == Polynomial([1, 2])


def test_copy_is_defensive():
    coeffs = [1, 2, 3]
    p = Polynomial(coeffs)
    coeffs[0] = 99
    assert p.coefficients == [1, 2, 3]


def test_addition_commutativity_and_associativity():
    a = Polynomial([1, 2])
    b = Polynomial([3])
    c = Polynomial([0, 5])
    assert a + b == b + a
    assert (a + b) + c == a + (b + c)


def test_multiplication_identity_and_zero():
    a = Polynomial([2, 3, 1])
    one = Polynomial([1])
    zero = Polynomial([0])
    assert a * one == a
    assert a * zero == zero


def test_distributivity():
    a = Polynomial([2, 1])
    b = Polynomial([3, -1])
    c = Polynomial([4])
    assert a * (b + c) == a * b + a * c


def test_divmod_edge_cases():
    a = Polynomial([2, 4, 2])   # 2 + 4x + 2x^2
    b = Polynomial([1, 1])      # 1 + x
    q, r = divmod(a, b)
    assert q == Polynomial([2, 2])
    assert r == Polynomial([0])

    small = Polynomial([1, 2])  # deg 1
    big = Polynomial([0, 0, 1])  # x^2
    q2, r2 = divmod(small, big)
    assert q2 == Polynomial([0])
    assert r2 == small
