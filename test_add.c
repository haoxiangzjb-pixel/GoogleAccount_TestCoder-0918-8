#include <stdio.h>

// Declare the assembly function
extern int add_numbers(int a, int b);

int main() {
    int result = add_numbers(5, 7);
    printf("Result of adding 5 and 7: %d\n", result);
    
    result = add_numbers(-3, 10);
    printf("Result of adding -3 and 10: %d\n", result);
    
    result = add_numbers(0, 0);
    printf("Result of adding 0 and 0: %d\n", result);
    
    return 0;
}