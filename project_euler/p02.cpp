#include <iostream>

int main()
{
    int a = 1;
    int b = 2;
    long long ans = 0;
    while (b <= 4 * 1e6)
    {
        if (b % 2 == 0)
        {
            ans += b;
        }
        int temp = b;
        b = a + b;
        a = temp;
    }
    std::cout << ans << '\n';
}