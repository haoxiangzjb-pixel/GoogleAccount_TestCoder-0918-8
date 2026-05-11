program read_and_save_random
    implicit none
    integer :: i, n, unit_in, unit_out
    real, allocatable :: data(:)
    character(len=100) :: input_file, output_file
    character(len=20) :: random_suffix
    integer :: rand_num
    real :: rand_val
    integer :: io_status
    
    ! Nombre del archivo de entrada
    input_file = 'datos_entrada.txt'
    
    ! Abrir archivo de entrada
    open(newunit=unit_in, file=input_file, status='old', action='read', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo abrir el archivo ', trim(input_file)
        stop 1
    end if
    
    ! Leer cantidad de datos
    read(unit_in, *, iostat=io_status) n
    if (io_status /= 0) then
        print *, 'Error al leer la cantidad de datos'
        close(unit_in)
        stop 2
    end if
    
    print *, 'Cantidad de datos a leer: ', n
    
    allocate(data(n))
    
    ! Leer los datos
    do i = 1, n
        read(unit_in, *, iostat=io_status) data(i)
        if (io_status /= 0) then
            print *, 'Error al leer el dato ', i
            close(unit_in)
            deallocate(data)
            stop 3
        end if
        print *, 'Dato leido ', i, ': ', data(i)
    end do
    close(unit_in)
    
    print *, 'Se leyeron ', n, ' datos del archivo de entrada.'
    
    ! Generar nombre aleatorio para el archivo de salida
    call random_seed()
    call random_number(rand_val)
    rand_num = int(rand_val * 1000000)
    write(random_suffix, '(I6.6)') rand_num
    output_file = 'datos_salida_' // trim(adjustl(random_suffix)) // '.txt'
    
    ! Abrir archivo de salida con nombre aleatorio
    open(newunit=unit_out, file=output_file, status='replace', action='write', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo crear el archivo ', trim(output_file)
        deallocate(data)
        stop 4
    end if
    
    ! Escribir la cantidad de datos y luego los datos en el archivo de salida
    write(unit_out, '(I10)') n
    do i = 1, n
        write(unit_out, '(F15.6)') data(i)
    end do
    close(unit_out)
    
    print *, 'Datos guardados exitosamente en: ', trim(output_file)
    
    deallocate(data)
    
end program read_and_save_random
