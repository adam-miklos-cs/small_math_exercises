import pytest
from src.stable_marriage import *


def test_stable_marriage():
    suitors = [
        Suitor(0, [3, 5, 4, 2, 1, 0]),
        Suitor(1, [2, 3, 1, 0, 4, 5]),
        Suitor(2, [5, 2, 1, 0, 3, 4]),
        Suitor(3, [0, 1, 2, 3, 4, 5]),
        Suitor(4, [4, 5, 1, 2, 0, 3]),
        Suitor(5, [0, 1, 2, 3, 4, 5]),
    ]

    suiteds = [
        Suited(0, [3, 5, 4, 2, 1, 0]),
        Suited(1, [2, 3, 1, 0, 4, 5]),
        Suited(2, [5, 2, 1, 0, 3, 4]),
        Suited(3, [0, 1, 2, 3, 4, 5]),
        Suited(4, [4, 5, 1, 2, 0, 3]),
        Suited(5, [0, 1, 2, 3, 4, 5]),
    ]

    result = stable_marriage(suitors, suiteds)

    expected = {
        suitors[0]: suiteds[3],
        suitors[1]: suiteds[2],
        suitors[2]: suiteds[5],
        suitors[3]: suiteds[0],
        suitors[4]: suiteds[4],
        suitors[5]: suiteds[1],
    }

    assert result == expected
