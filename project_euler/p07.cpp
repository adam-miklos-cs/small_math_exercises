#include <iostream>

constexpr int SIEVE_LENGTH = 1e7;
bool sieve[SIEVE_LENGTH];

long long nth_prime(const int n) {
    int count = 0;
    for (long long i = 2; i < SIEVE_LENGTH; i++) {
        if (sieve[i]) continue;

        ++count;
        if (count == n) return i;

        for (long long j = i * i; j < SIEVE_LENGTH; j += i) {
            sieve[j] = true;
        }
    }

    return -1;
}

int main() {
    int n;
    std::cin >> n;
    std::cout << nth_prime(n) << std::endl;
}
