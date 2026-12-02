# Kinds and integer division: two silent Fortran bugs
**Wed 2 Dec 2026 · Fortran · FT-1.2 · Level 1 · Week 8 · ~10 min**

A program can run and still print a wrong number. Fix two common causes. New to kinds? Read [the theory](26-12-02_FT-1.2_fortran.pdf) first.

## Syntax you'll need
```fortran
! build: gfortran -Wall -fcheck=all solution.f90 -o solution
y = 5.0_dp / 4.0_dp                  ! real division: 1.25
y = real(i, dp) / real(j, dp)        ! convert integers first
x = 0.1_dp                           ! 64-bit literal
err = abs(a - b) / b                 ! relative difference
```

## Tasks
1. **Integer division.** Compile and run it first: two printed numbers are wrong. Fix the mean particle energy $E = \tfrac{3}{2}T$ (with $T$ in eV) and the fraction of good shots, $n_\mathrm{good}/n_\mathrm{shots}$.

   *Hint:* for $E$, change the literals; for the fraction, convert the integer variables.
2. **Lost digits.** `e_bad` lacks the `_dp` suffix. Set `rel_diff` to the relative difference between `e_bad` and `e_good`. In the comment at the bottom, say in one line why it is not zero.

## Check yourself
$E = 15000$ eV, fraction $\approx 0.7833$, and `rel_diff` $\approx 2.3\times10^{-8}$.

## Recall
Closed book, ~3 min, answer in `recall.md`.

1. Write the explicit Euler update rule for $dy/dt = f(t, y)$.
2. You halve the step size. Roughly what happens to Euler's global error at a fixed end time?

## Submit
Push `solution.f90` (fill the `TODO`s) and `recall.md`. Optional: your time on line 1.
