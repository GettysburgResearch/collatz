# Uniform contraction after an affine change of a tilted parity source

**Proposed written theorem with a finite Lean certificate.** Write
\(T(x)=(3^\epsilon x+\epsilon)/2\) on \(\mathbb Z_2\), where
\(\epsilon=x\bmod 2\). Write \(Q_n(x)\) for the number of odd
departures in the first n steps. Let the input \(X\) have independent
parity bits with probability \(3/4\) of one. For every
\[
        L\in\mathbb Z_2,\quad L\bmod8\in\{5,7\},\qquad
        B\in\mathbb Z_2,
\]
and every \(\delta>0\), there are constants independent of \(L,B,n\)
such that
\[
   \Pr\{Q_n(LX+B)>(0.5895+\delta)n\}
                 \le C_\delta e^{-c_\delta n}.                    \tag{1}
\]
In contrast \(Q_n(X)/n\to3/4\) almost surely. In particular the
estimate applies to **every** negative slope \(-3^j\), \(j\in\mathbb Z\).
The cutoff in (1) lies strictly below \(\log_3 2\), so these
transformed parities typically contract the linear part.

Here is an ordinary-integer consequence. For a word e of n
independent bits of the same bias, evaluate the prescribed shortcut
branches \(F_i(x)=(3^i x+i)/2\) chronologically, ignoring parity,
and take the integer numerator
\[
                N_e(y)=2^n F_e(y)=3^{Q(e)}y+A_e .
\]
For **every specified positive integer** y, except for a set of
words of probability \(O(e^{-cn})\), the actual first n shortcut
steps on this numerator satisfy
\[
                     T^n(N_e(y))\le 2^{-n/20} N_e(y).             \tag{2}
\]
Constants are uniform in y. This also works simultaneously for
a prescribed list of \(\exp(o(n))\) seeds. The bias here is the
one in [DYNAMICS_TRACE](DYNAMICS_TRACE.md). The numerator represents
an ordinary competitor by taking n zero bits from it.

This gives a strong restriction on typical tilted words. A
prescribed ordinary parity sequence can be exceptional in (1) or (2).
We have no proof here of descent for every initial integer.

## 1. The evolving affine map

The parity permutation gives the law of X. At every finite n the
first n parity bits determine one residue modulo \(2^n\) and
conversely. This follows by lifting one bit and using that the
new displacement at date n is odd. In particular the current
value \(X_i=T^i X\) has a fresh parity bit u with probability
\(3/4\) of one, conditional on all previous parities.

Given those previous parities there are known coefficients
\(L_i,B_i\in\mathbb Z_2\) such that
\[
              T^i(LX+B)=L_i X_i+B_i .
\]
Initially these are \(L,B\). For the current parity u set
\(v=(u+B_i)\bmod2\). Direct substitution gives
\[
 L_{i+1}=3^{v-u}L_i,\qquad
 B_{i+1}=(3^vB_i+v-L_{i+1}u)/2.                                    \tag{3}
\]
The numerator is even. The allowed two slope residues modulo
eight are preserved. This is the affine two-path update also used
for the fair-input comparisons in this project. In the present
biased case the proportion of mismatches affects the mean drift.

## 2. A bounded correction

For \(l=L_i\bmod32\) in the ordered list
\((5,7,13,15,21,23,29,31)\) and \(b=B_i\bmod16\), take \(V_i\)
from the corresponding row and column of the following table.
Columns are numbered from zero.

\[
\begin{array}{r|rrrrrrrr}
 l&0&1&2&3&4&5&6&7\\\hline
5&1226&2047&1725&1858&437&3217&1892&2333\\
7&788&2457&883&2668&1900&917&1271&3528\\
13&1448&2755&2507&1609&776&3144&1287&2803\\
15&1856&2546&1755&3235&1944&1807&1061&2710\\
21&1124&1584&1485&1970&647&3034&1611&1933\\
23&1128&2842&1072&2767&2151&1557&1250&3345\\
29&1358&2694&2382&1713&999&2953&1464&2813\\
31&1583&2365&1623&2866&1805&1635&1051&2295
\end{array}
\]

\[
\begin{array}{r|rrrrrrrr}
 l&8&9&10&11&12&13&14&15\\\hline
5&1224&2668&2903&2101&1010&3250&1655&2890\\
7&1688&2046&1457&2705&2066&1505&1223&2760\\
13&838&1884&1877&1986&0&3227&2010&2174\\
15&1075&2474&936&2725&1987&1200&1389&3659\\
21&954&2476&2713&1932&796&3130&1610&2677\\
23&1832&2190&1591&3125&2046&1513&1174&2766\\
29&967&2006&1917&2006&764&2937&2051&2373\\
31&1145&2158&875&2657&1931&1354&1040&3547
\end{array}
\]

Let \(I_i=1_{\{u\ne v\}}=B_i\bmod2\), known before u.
Let \(V_{i+1}^{(u)}\) denote the updated value under (3).
The entire certificate consists of the 256 inequalities
\[
       4 V_i+1284\ \le\
                4000 I_i+V_{i+1}^{(0)}+3V_{i+1}^{(1)}.             \tag{4}
\]
The two lifts of b modulo 32 must both pass, since (3) divides by two.
No further bits are needed. To check, use \(3^{-1}=11\bmod32\)
in the first formula of (3), then evaluate the second numerator
modulo 32 before dividing by two.
[DynamicsSlope.lean](DynamicsSlope.lean) checks (4) by kernel
reduction, packing the table in row order with 12 bits per entry
starting at the low end. The table was found by iterating a
minimum over the two lifts of b of the expected next correction
plus the mismatch indicator, subtracting the minimum over states
after each iteration, then scaling and rounding. Only (4) is needed.

## 3. Drift and concentration

With \(\mathcal H_i\) denoting the first i input parities, (4)
says
\[
 I_i+\mathbb E[(V_{i+1}-V_i)/1000\mid\mathcal H_i]\ge0.321 .
\]
Since \(\mathbb E[v\mid\mathcal H_i]=3/4-I_i/2\),
\[
      \mathbb E[v-(V_{i+1}-V_i)/2000\mid\mathcal H_i]\le0.5895.
\]
Consequently
\(Q_n(LX+B)-(V_n-V_0)/2000-0.5895n\)
is a supermartingale starting at zero with absolute increments
bounded by four. The correction in the sum has absolute value
at most two. The bounded-difference inequality proves (1), for
example with upper bound
\(\exp(-(\delta n-2)^2/(32n))\) when \(\delta n>2\).

## 4. Actual numerator descent

Couple e to the first n parities of X. Then
\(3^{Q(e)}X+A_e=2^n T^n X\), and hence
\[
               N_e(y)\equiv -3^{Q(e)}X+3^{Q(e)}y\pmod{2^n}.
\]
Although \(Q(e)\) depends on X, the \(n+1\) possible affine
changes are fixed in advance. Use the union bound in (1) with
\(\delta=0.0055\). Except with exponentially small probability,
\(Q_n(N_e(y))\le0.595 n\), by the parity permutation.
Also \(Q(e)\ge0.7n\) outside another exponentially small event,
by the binomial tail, giving \(N_e(y)\ge3^{0.7n}\) for \(y\ge1\).
The largest intercept over n actual shortcut steps is less than
\((3/2)^n\), by comparison from input zero with all ones. Thus
\[
 \frac{T^n(N_e(y))}{N_e(y)}
          \le (3^{0.595}/2)^n + ((3/2)3^{-0.7})^n
          \le 2^{-n/20}
\]
for all large n, since both bases are strictly below
\(2^{-1/20}\). This proves (2). The same union bound works over
the stated seed lists.

More generally under the uniform counting measure on residues,
(1) is exactly an exponentially small **weighted** proportion
\[
 4^{-n}\!\!\sum_{\substack{0\le x<2^n\\
                  Q_n(Lx+B)>(0.5895+\delta)n}}
                    3^{Q_n(x)} \le C_\delta e^{-c_\delta n}.
\]
This uses the exact probability \(3^{Q_n(x)}4^{-n}\) of each
input residue. The ordinary integer conclusion in (2) uses the
given integer numerator as written, before any reduction by a
common power of two.
