! time: ?? min
! Kinds and integer division (FT-1.2)
! Build:  gfortran -Wall -fcheck=all solution.f90 -o solution
! Run:    ./solution

program kinds
  use, intrinsic :: iso_fortran_env, only: dp => real64
  implicit none

  integer :: T_eV = 10000
  integer :: n_good = 47, n_shots = 60
  real(dp), parameter :: e_good = 1.602176634e-19_dp   ! elementary charge, C
  real(dp), parameter :: e_bad  = 1.602176634e-19      ! no _dp: do not change
  real(dp) :: E_mean, fraction, rel_diff

  ! Task 1: both lines compile, but give wrong numbers. Fix them.
  E_mean   = 3 / 2 * T_eV            ! TODO 1a
  fraction = n_good / n_shots        ! TODO 1b

  ! Task 2: relative difference between e_bad and e_good
  rel_diff = 0.0_dp                  ! TODO 2

  print *, 'E_mean (eV) =', E_mean
  print *, 'fraction    =', fraction
  print *, 'rel_diff    =', rel_diff
  print *, 'E_mean (J)  =', E_mean * e_good

end program kinds

! Task 2: rel_diff is not zero because ...
