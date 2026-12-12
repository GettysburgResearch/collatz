# A seven-bit window forced on every high positive trajectory

**PROPOSED.** The finite, all-scale bound below is checked in Lean 4.36.0 with Std alone. It is a restriction on possible escapes and high cycles. Collatz convergence is open.

Write the ordinary positive odd states in order, with
\[
              2^{e_t}x_{t+1}=3x_t+1,\qquad e_t\ge1 .
\]
Number bits from zero at the least significant end. Fix any integer \(A\ge0\) and put \(B=30\cdot2^A\). Suppose \(x_t\ge B\) for \(0\le t\le n\). Count a date \(t\) once if its state has two consecutive ones wholly inside positions \(A,\ldots,A+6\), including both ends. Let \(K\) be the count among these \(n+1\) dates. Then
\[
 \boxed{\left\lfloor n/B\right\rfloor\le
       \lfloor\log_2 x_0\rfloor+2(A+5)K.}
\]
The exact statement is `SevenBand.seven_positions`. The denominators in the frequency consequences below count **odd** dates. The input equations allow arbitrary gaps between them.

In particular the lower frequency along every escaping positive orbit is at least \(1/(60\cdot 2^A(A+5))\) for each fixed \(A\). Discard the finite prefix before it stays above \(B\), divide by the number of odd departures and take the lower limit. A cycle above the cutoff satisfies the same estimate by repetition. These limiting deductions are written here. No step forces a pair at one prescribed pair of positions.

[PR229's 56-position result](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/pointwise/Pointwise63Sparse.md) motivated this question. The proof below uses a bounded function of the current state and a one-step estimate. It needs no earlier Collatz theorem or external arithmetic input.

## Finding the bounded function

For \(A=a+2\), let \(S=2^a, M=512S\), and set
\[
  i(x)=\lfloor x/S\rfloor\bmod512,\quad d(x)=3x\bmod M,\quad
  f(x)=\min\{d(x), S c_{i(x)}\}.
\]
Call a slice \(i\) clear if bits 2 through 8 contain no adjacent ones. For a clear slice, \(c_i\) is an integer from 2 through 59. When a slice is not clear use value 1 instead of the displayed function.

The key statement `one_step` allows **every positive integer S** and has no upper bound on the number of halvings. When both slices are clear, \(2^e y=3x+1\) and \(y\) is odd,
\[
                        2^e f(y)\ge 3f(x)+3.                    \tag{1}
\]
There are two independent checks, one for each term of the minimum at \(y\).

* Write \(u=3i\bmod512\). Either \(d(x)<3S\), or \(uS\le d(x)<(u+3)S\). The integer \(2^e d(y)\) is positive, congruent to \(3d(x)+3\) modulo \(M\). For every clear slice the table satisfies at least one of
\[
 3u+9\le512,\qquad
 512+3c_i\le3u\le1024-9,\qquad
 1024+3c_i\le3u .
\]
  In the small case and in the first alternative there is no loss of a modulus. In the second at most one modulus can be lost, in the third at most two. Subtracting that many from \(3d(x)+3\) still gives at least \(3f(x)+3\). Strict positivity matters at the right endpoints.

* Write \(b=2^e\), \(j=i(y)\). For \(b\ge128\) the cap bounds suffice. Otherwise the exact division identity gives
\[
       j\bmod(512/b)=\left\lfloor\frac{(3i+h)\bmod512}{b}\right\rfloor
         \quad\text{for some } h\in\{0,1,2\}.
\]
  All corresponding clear pairs satisfy
\[
       b c_j\ge 3\min(c_i,u+3)+3 .
\]
  Multiply by \(S\) and use \(S\ge1\).

The second inequality suggests a finite search. Start every clear cap at 2 and raise target caps just enough for incoming inequalities until stable. Then check the first condition separately. The arrays are stored as little-endian bytes of integers. The Lean kernel checks both conditions from the arrays, including the auxiliary lower bounds for every congruence class. The Python file reconstructs the arrays independently of this derivation inside Lean. A blank congruence class has lower bound 255 by convention, used only when there is no possible clear target.

## From the local bound to frequencies

When \(A=0\) charge a date if the low pair is 11. When \(A=1\) use positions 1 through 4. In these cases take \(f(x)=1\) for \(x\equiv3\pmod4\), and 3 otherwise. Direct congruences give (1) between uncharged dates. In the remaining cases charge every nonclear slice. In every case \(1\le f(x)\le B/2\) at odd states, and every charge is a counted pair in the requested seven positions.

On an edge with neither endpoint charged, (1) gives
\[
              (B+1)y f(x)\le Bx f(y)
\]
by \(x\ge B\) and \(2 f(x)\le B\). Always \(y\le2x\), hence \(yf(x)\le Bx f(y)\). Multiply the edge inequalities. Each charge costs at most two factors \(B+1\). Cancel the interior terms and use \(f(x_n)\le x_n\), \(f(x_0)\ge1\) to get
\[
               (B+1)^n \le B^n x_0 (B+1)^{2K}.
\]
Bernoulli's inequality gives \((B+1)^B\ge2B^B\). Grouping the \(n\) factors in blocks of \(B\), then using \(B+1\le2^{A+5}\), yields the stated bound.

## Replay and scope

Run in this directory with Lean 4.36.0 and Python 3.

```sh
lean -DwarningAsError=true SevenBand.lean
python3 -B seven_band_check.py
python3 -OB seven_band_check.py
```

The compiler printed only `propext`, `Classical.choice` and `Quot.sound` for the three reported roots. Both Python modes reproduced the same 136 clear slices, 4,394 directed constraints, caps 2 through 59 and both byte arrays. Python is unnecessary for the Lean proof.

The gap to universal descent remains substantial. The estimate forces recurring adjacent pairs in fixed windows. It leaves their exact positions and the average of the halving counts unconstrained at the critical level \(\log_2 3\). In particular the class \(7\bmod8\) at odd dates remains a separate target.
