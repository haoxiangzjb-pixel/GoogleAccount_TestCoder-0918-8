! Fortran subroutine to calculate the dot product of two vectors
      subroutine dot_product_vec(n, a, b, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n              ! Size of vectors
      real, intent(in) :: a(n)              ! First vector
      real, intent(in) :: b(n)              ! Second vector
      real, intent(out) :: result           ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: sum
      
      ! Calculate dot product
      sum = 0.0
      do i = 1, n
         sum = sum + a(i) * b(i)
      end do
      
      result = sum
      
      end subroutine dot_product_vec
      
! Example program to test the subroutine
      program test_dot_product
      implicit none
      
      integer, parameter :: n = 3
      real :: a(n) = (/1.0, 2.0, 3.0/)
      real :: b(n) = (/4.0, 5.0, 6.0/)
      real :: result
      
      call dot_product_vec(n, a, b, result)
      
      print *, 'Dot product result: ', result
      
      end program test_dot_product