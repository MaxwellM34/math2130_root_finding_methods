# MATH*2130 Root-Finding Assignment

MATLAB scripts exploring nonlinear root solvers (bisection, false position, Newton, secant, fixed-point) used in a MATH*2130 assignment. Drivers set up symbolic functions and parameters, then call the method-specific helpers while printing convergence metrics.

## Layout
- `ASS 2/1A CODES/`: final MATLAB scripts and PDFs.
  - `BisectionAndFalsePositionMainTerminal1B.m`: set `f(x)`, interval `a/b`, error target `err`, digit tolerance `p`, `nmax`, and optional true root `r`; switch the call between `bisection1B` and `FalsePosition1B`.
  - `OpenMethodsMainTerminal.m`: defines `f`, `df`, and `g` for fixed-point; configure guesses `x0/x1`, digit tolerance `p`, and `nmax`, then invoke `Secant`, `Newton`, or `FixedPoint`.
  - Helpers: `bisection1B.m`, `FalsePosition1B.m`, `FixedPoint.m`, `Newton.m`, `Secant.m`.
- `ASS 2/*`: earlier drafts/checkpoints of the same methods.
- `__ASS 2/` and `___All_Errors.txt`: sync/download error logs.

## Run the scripts
1) Open MATLAB with the working directory set to `ASS 2/1A CODES`.
2) Edit the main script you want to run to set the function and parameters.
3) Execute `BisectionAndFalsePositionMainTerminal1B` for bracketing methods or `OpenMethodsMainTerminal` for open methods.
4) Check the command window output for iteration counts, interval lengths, and convergence diagnostics.

## Method notes
- Bracketing methods require `f(a)` and `f(b)` to have opposite signs; `err` controls when the interval is small enough.
- Open methods stop when successive estimates agree to `p` digits or when `nmax` is reached; `FixedPoint` expects `g(x)` defined so that `g(x)=x` at the root.
- Part 1B scripts print per-iteration deltas to the previous estimate and (optionally) to a known root `r` for analysis.
