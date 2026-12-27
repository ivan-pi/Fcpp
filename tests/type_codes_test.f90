program type_codes_test

    use, intrinsic :: iso_c_binding
    implicit none

    interface
        integer(c_int) function check_float(a) bind(c)
            import
            real(c_float), intent(in) :: a(:)
        end function
        integer(c_int) function check_double(a) bind(c)
            import
            real(c_double), intent(in) :: a(:)
        end function
        integer(c_int) function check_float_complex(a) bind(c)
            import
            complex(c_float_complex), intent(in) :: a(:)
        end function
        integer(c_int) function check_double_complex(a) bind(c)
            import
            complex(c_double_complex), intent(in) :: a(:)
        end function
        integer(c_int) function check_int(a) bind(c)
            import
            integer(c_int), intent(in) :: a(:)
        end function
        integer(c_int) function check_long(a) bind(c)
            import
            integer(c_long), intent(in) :: a(:)
        end function
        integer(c_int) function check_long_long(a) bind(c)
            import
            integer(c_long_long), intent(in) :: a(:)
        end function
        integer(c_int) function check_size_t(a) bind(c)
            import
            integer(c_size_t), intent(in) :: a(:)
        end function
        integer(c_int) function check_int8_t(a) bind(c)
            import
            integer(c_int8_t), intent(in) :: a(:)
        end function
        integer(c_int) function check_int16_t(a) bind(c)
            import
            integer(c_int16_t), intent(in) :: a(:)
        end function
        integer(c_int) function check_int32_t(a) bind(c)
            import
            integer(c_int32_t), intent(in) :: a(:)
        end function
        integer(c_int) function check_int64_t(a) bind(c)
            import
            integer(c_int64_t), intent(in) :: a(:)
        end function
    end interface

    integer :: nfail

    real(c_float) :: a_float(2)
    real(c_double) :: a_double(2)
    complex(c_float_complex) :: a_float_complex(2)
    complex(c_double_complex) :: a_double_complex(2)
    integer(c_int) :: a_int(2)
    integer(c_long) :: a_long(2)
    integer(c_long_long) :: a_long_long(2)
    integer(c_size_t) :: a_size_t(2)
    integer(c_int8_t) :: a_int8_t(2)
    integer(c_int16_t) :: a_int16_t(2)
    integer(c_int32_t) :: a_int32_t(2)
    integer(c_int64_t) :: a_int64_t(2)

    nfail = 0
    a_float = 0; nfail = nfail + check_float(a_float)
    a_double = 0; nfail = nfail + check_double(a_double)
    a_float_complex = 0; nfail = nfail + check_float_complex(a_float_complex)
    a_double_complex = 0; nfail = nfail + check_double_complex(a_double_complex)
    a_int = 0; nfail = nfail + check_int(a_int)
    a_long = 0; nfail = nfail + check_long(a_long)
    a_long_long = 0; nfail = nfail + check_long_long(a_long_long)
    a_size_t = 0; nfail = nfail + check_size_t(a_size_t)
    a_int8_t = 0; nfail = nfail + check_int8_t(a_int8_t)
    a_int16_t = 0; nfail = nfail + check_int16_t(a_int16_t)
    a_int32_t = 0; nfail = nfail + check_int32_t(a_int32_t)
    a_int64_t = 0; nfail = nfail + check_int64_t(a_int64_t)

    if (nfail > 0) error stop "type codes do not match"
    print *, "All type codes match"

end program
