# time: ??
import time

import numpy as np


def count_close_pairs(x, d):
    """Number of pairs (i < j) with |x[i] - x[j]| < d."""
    n = len(x)
    count = 0
    for i in range(n):
        for j in range(0):  # TODO 1a: replace range(0) so that j runs over j > i
            pass  # TODO 1b: count the pair if it is closer than d
    return count


def exponent(n1, t1, n2, t2):
    """Exponent p in t ~ N**p from two timings."""
    return 0.0  # TODO 2


def main():
    print("check:", count_close_pairs(list(range(10)), 2.5))

    rng = np.random.default_rng(1)
    sizes = [1000, 2000, 4000]
    times = []
    for n in sizes:
        x = rng.random(n).tolist()
        t0 = time.perf_counter()
        count_close_pairs(x, 0.01)
        times.append(time.perf_counter() - t0)
        print(f"N = {n:5d}   t = {times[-1]:.3f} s")

    p = exponent(sizes[0], times[0], sizes[-1], times[-1])
    print(f"p = {p:.2f}")


if __name__ == "__main__":
    main()

# A 10 times larger N would take about ... times longer, because ...
