
#include <stdio.h>

int main() {
    printf("Hello, Zed Editor!\n");
    int a = 5;
    int b = 0;
    // 这里故意制造一个除零错误用于调试演示
    int c = a / b;
    return c;
}
