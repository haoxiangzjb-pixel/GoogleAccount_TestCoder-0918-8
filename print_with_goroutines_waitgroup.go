package main

import (
	"fmt"
	"sync"
)

func printNumber(num int, wg *sync.WaitGroup) {
	defer wg.Done()
	fmt.Println(num)
}

func main() {
	var wg sync.WaitGroup
	
	// Launch goroutines to print numbers 1 to 10
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go printNumber(i, &wg)
	}
	
	// Wait for all goroutines to finish
	wg.Wait()
}