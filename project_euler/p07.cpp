#include <iostream>
#include <vector>

class PrimeSieve {
public:
  PrimeSieve(long long max_value) : sieve(max_value, false) {}

  long long GetNthPrime(int n) {
    int count = 0;
    for (long long i = 2; i < sieve.size(); i++) {
      if (sieve[i]) {
        continue;
      }

      ++count;
      if (count == n) {
        return i;
      }

      for (long long j = i * i; j < sieve.size(); j += i) {
        sieve[j] = true;
      }
    }
    return -1;
  }

private:
  std::vector<bool> sieve;
};

int main() {
  int n;
  if (std::cin >> n) {
    // 1e7 is usually sufficient to find primes up to the 664,579th prime.
    // Project Euler Problem 7 asks for the 10,001st prime.
    PrimeSieve prime_sieve(1e7);
    std::cout << prime_sieve.GetNthPrime(n) << std::endl;
  }
  return 0;
}
