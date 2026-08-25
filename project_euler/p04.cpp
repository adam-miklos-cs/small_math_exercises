#include <iostream>

bool IsPalindrome(int n)
{
    int temp_n = n;
    int reversed_n = 0;
    while (n)
    {
        reversed_n = reversed_n * 10 + n % 10;
        n /= 10;
    }
    return temp_n == reversed_n;
}

int main()
{
    int largest_palindrome = 0;
    for (int i = 100; i <= 999; ++i)
    {
        for (int j = 100; j <= 999; ++j)
        {
            int product = i * j;
            if (IsPalindrome(product))
            {
                largest_palindrome = std::max(largest_palindrome, product);
            }
        }
    }
    std::cout << largest_palindrome << '\n';
}