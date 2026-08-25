#include <iostream>

const long long MAX_FACTOR = 10000;

int main()
{

    long long x;
    std::cin >> x;
    long long ans = 0;
    for (int factor = 2; factor <= MAX_FACTOR; ++factor)
    {
        while (x % factor == 0)
        {
            ans = factor;
            x /= factor;
        }
    }

    std::cout << x << " " << ans << '\n';

    return 0;
}