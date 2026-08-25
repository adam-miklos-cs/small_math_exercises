#include <iostream>
constexpr int NUMBER_LENGTH = 1000;
constexpr int WINDOW_LENGTH = 13;
int main() {
  char number[NUMBER_LENGTH + 1];
  scanf("%s", number);
  long long product = 1;
  int zero_count = 0;
  for (int i = 0; i < WINDOW_LENGTH; ++i) {
    if (number[i] == '0') {
      ++zero_count;
    } else {
      product *= (number[i] - '0');
    }
  }
  long long max_product = zero_count > 0 ? 0 : product;
  for (int i = WINDOW_LENGTH; i < NUMBER_LENGTH; ++i) {
    if (number[i - WINDOW_LENGTH] != '0') {
      product /= (number[i - WINDOW_LENGTH] - '0');
    } else {
      --zero_count;
    }
    if (number[i] == '0') {
      ++zero_count;
    } else {
      product *= (number[i] - '0');
    }

    if (product > max_product && zero_count == 0) {
      max_product = product;
    }
  }
  printf("%lld\n", max_product);
}
