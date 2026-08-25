#include <iostream>
int main(){
    long long ans = 0;
    for(int i = 1; i < 1000; ++i){
        if(i % 3 == 0){
            ans += i;
        }
    }
    std::cout << ans;
    return 0;
}