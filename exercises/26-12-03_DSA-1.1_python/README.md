# Big-O: how run time grows with N
**Thu 3 Dec 2026 · Python · DSA-1.1 · Level 1 · Week 8 · ~10 min**

Particle codes often compare every particle with every other one. Count close pairs, time it, and measure how the cost grows. New to Big-O? Read [the theory](26-12-03_DSA-1.1_python.pdf) first.

## Syntax you'll need
```python
for i in range(n):                 # i = 0, ..., n - 1
    for j in range(i + 1, n):      # only j > i
        ...
count += 1                         # increase a counter
abs(a - b)                         # distance between two numbers
t0 = time.perf_counter()           # stopwatch, in seconds
np.log(8.0) / np.log(2.0)          # 3.0
```

## Tasks
1. **Count pairs.** In `count_close_pairs(x, d)`, fill TODO 1a (the range of the inner loop, so each pair is counted once) and TODO 1b (if the two positions are closer than `d`, count the pair).

   *Hint:* both are in the syntax box.
2. **Measure the exponent.** In `exponent(n1, t1, n2, t2)`, fill TODO 2: return $p$ in $t \propto N^p$. Run the script, then complete the comment at the bottom: how much longer would a 10 times larger $N$ take?

   *Hint:* take the logarithm of the ratio of times and of the ratio of sizes.

## Check yourself
`count_close_pairs(list(range(10)), 2.5)` gives 17. The measured $p$ is close to 2 (timing noise of about $\pm 0.2$ is normal).

## Recall
Closed book, ~3 min, answer in `recall.md`.

1. For $dy/dt = -\lambda y$, one explicit Euler step is $y_{n+1} = g\,y_n$. What is $g$, and for which step sizes $h$ does $|y_n|$ not blow up?
2. What does this print, and why is it not the exact value of $e^{-1}$?
```python
y = 1.0
for k in range(2):
    y = y + 0.5 * (-y)
print(y)
```

## Submit
Push `solution.py` and `recall.md`. Optional: your time on line 1.
