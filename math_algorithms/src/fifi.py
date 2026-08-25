import random


def simulate_fifi(number_of_simulations: int) -> float:
    if number_of_simulations <= 0:
        raise ValueError("Number of simulations must be positive")
    total_steps = 0
    target = ['F', 'I', 'F', 'I']
    for _ in range(number_of_simulations):
        last = ['', '', '', '']
        steps = 0
        while last != target:
            last[0] = last[1]
            last[1] = last[2]
            last[2] = last[3]
            last[3] = random.choice(['F', 'I'])
            steps += 1
        total_steps += steps

    return total_steps / number_of_simulations
