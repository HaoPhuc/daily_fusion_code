# Recall (closed book, ~3 min): NUM-4.1

1. For dy/dt = -λy, one explicit Euler step is y_{n+1} = g y_n. What is g, and for which step sizes h does |y_n| not blow up?

Answer:

2. What does this print, and why is it not the exact value of e^-1?

    y = 1.0
    for k in range(2):
        y = y + 0.5 * (-y)
    print(y)

Answer:
