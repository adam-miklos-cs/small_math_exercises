#include <cmath>
#include <iostream>

int main() {
    for (long long a = 1; a < 1000; ++a) {
        for (long long b = a + 1; b < 1000; ++b) {
            const long long c = std::sqrt(a * a + b * b);
            if (c > b && c * c == (a * a + b * b) && (a + b + c == 1000)) {
                std::cout << a << " " << b << " " << c << std::endl;
            }
        }
    }
}
