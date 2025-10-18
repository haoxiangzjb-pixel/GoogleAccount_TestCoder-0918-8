#include <stdio.h>

// Declare the assembly function
extern long add_numbers(long a, long b);

int main() {
    long result = add_numbers(15, 25);
    printf("15 + 25 = %ld\n", result);
    
    result = add_numbers(-10, 30);
    printf("-10 + 30 = %ld\n", result);
    
    result = add_numbers(100, -50);
    printf("100 + (-50) = %ld\n", result);
    
    return 0;
}