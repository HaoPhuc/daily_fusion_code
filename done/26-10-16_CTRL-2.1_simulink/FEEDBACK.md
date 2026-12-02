**Partly correct**

## What works
- `model.slx` is a correct RL loop: `V0/L` minus `R/L · I` into the integrator, with variable names instead of numbers.
- Your analytic solution $I(t) = \frac{V_0}{R}\left(1-e^{-Rt/L}\right)$ is right, and `analysis.m` runs the model and overlays both curves. Overlaying them is exactly the right check.

## Problems
- **Solver (task 2).** The saved model uses fixed-step `ode1`, so the curve in your plot is Euler, not the accurate run. *Max step size* only applies to variable-step solvers. Set the solver to `ode45`.
- **`analysis.m`, read-off (task 3).** The final current and the 63.2 % time are missing. Hint: `out.I_out.Data(end)` is the last value, and `find(y >= level, 1)` gives the first index above a level.
- **`analysis.m`, `ode1` runs (task 3).** The step-size runs and `output.png` are missing. A loop does it (generic shape, not the full answer):
  ```matlab
  for h = [0.1 0.2]
      out = sim('model', 'Solver', 'ode1', 'FixedStep', num2str(h));
      plot(out.I_out.Time, out.I_out.Data, 'o-'); hold on
  end
  ```
- **Task 4** (time constant, stable $h$) is not answered yet.
- Small things: end the `I_anal = ...` line with `;` so it doesn't print the whole vector. `slprj/` and `model.slxc` are build caches; no need to commit them.

## Your question: why is a poloidal-field coil an RL circuit?
A coil is a long winding: its magnetic field stores energy, so the winding has an inductance $L$. Its conductor, leads and supply have resistance $R$. The supply voltage splits over the two, $V = L\,dI/dt + RI$. "To first order" means we ignore coupling to the other coils, the vessel and the plasma (mutual inductances), which a real tokamak controller must include.

## One thing to learn
$\tau = L/R$ sets everything: here 0.2 s. After $t=\tau$ the current has reached 63.2 % of $V_0/R$, and explicit Euler stays stable only for $h < 2\tau$.

About "too long and too much code": noted. Exercises stay short until the resits, with more syntax help.

<details><summary>Reference solution</summary>

```matlab
params;
out = sim('model', 'Solver', 'ode45', 'MaxStep', '0.01');
t = out.I_out.Time;  I = out.I_out.Data;
Ia = V0/R * (1 - exp(-R/L*t));
I_end = I(end)
tau_meas = t(find(I >= 0.632*I_end, 1))
subplot(2,1,1); plot(t, I, t, Ia, '--'); xlabel('t [s]'); ylabel('I [A]')
subplot(2,1,2)
for h = [0.05 0.3 0.5]
    o = sim('model', 'Solver', 'ode1', 'FixedStep', num2str(h));
    plot(o.I_out.Time, o.I_out.Data, 'o-'); hold on
    fprintf('h = %.2f: I(end of run) = %.1f A\n', h, o.I_out.Data(end))
end
legend('h=0.05', 'h=0.3', 'h=0.5'); saveas(gcf, 'output.png')
```

Final current about 500 A, measured $\tau \approx 0.2$ s $= L/R$. `ode1` gives about 499.9 A ($h=0.05$, smooth), 515.6 A ($h=0.3$, damped oscillation) and 2187.5 A ($h=0.5$, growing oscillation). Each step multiplies the error by $1-h/\tau$, so it is stable for $|1-h/\tau|<1$, i.e. $h < 2\tau = 0.4$ s.
</details>
