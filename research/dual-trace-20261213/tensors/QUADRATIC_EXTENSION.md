# A finite recurrence certificate for actual periodicity

**PROPOSED written theorems.** Use the shortcut map
\(T(2v)=v,\ T(2v+1)=3v+2\), \(x_t=T^t x_0\) on positive integers.
Count the even and odd departures strictly before time t by
\(e_t,o_t\), respectively. Write
\[
             g_t=3^{e_t},\qquad
             f_t=g_t{\bf1}_{x_t\ {\rm even}}=(g_{t+1}-g_t)/2.
\]
These are determined by the parity word alone. All ranks and
recurrences are over the rationals.

There are two unconditional tests.

* If \(g_0,\ldots,g_N\) fits a recurrence of order r with
  \[
           N\ge r(r+1)/2,\qquad 2^N>(x_0+1)12^r,                  \tag{1}
  \]
  **the actual trajectory is periodic from a date strictly below r**.
  If the constant coefficient of the recurrence is nonzero it
  is periodic from date zero. The period is at most \(2^{r-1}\).
* In the last \(2\log_3(x_N+1)+O(1)\) **odd** departures there is
  a matrix of translates of f with rank at least
  \((1/2)\log_3(x_N+1)-O(1)\), given enough earlier dates as
  specified in Section 3. A version allowing fewer earlier dates
  gives rank at least \(.45\log_3(x_N+1)\) for fixed start as
  \(x_N\to\infty\).

In particular any escaping orbit has rational linear complexity
at least \((1-o(1))\sqrt{2N}\) on the first N departures for
either sequence. The second test can be stronger for rapid growth.
Neither estimate rules out high complexity.

## 1. Propagating a quadratic identity

A recurrence of order r means a rational polynomial \(p\) of degree
\(r\ge1\) such that \(p(E)g\) vanishes at every available date
\(0,\ldots,N-r\), where E is the forward shift. Take \(j\) to be
the order of vanishing of p at zero. We have \(j<r\) by positivity.
Remove \(X^j\), restart at \(x_j\), and divide g by \(g_j\).
The remaining order \(d=r-j\) and length \(L=N-j\) satisfy
\[
           L\ge d(d+1)/2,\qquad 2^{L-d}>(x_j+1)6^d,
\]
since \(x_j+1\le(3/2)^j(x_0+1)\). We now relabel the new launch as
\(y_0\), its trajectory as \(y_t\), and its normalized sequence
again as g.

Continue g to an infinite sequence by this recurrence with
nonzero constant coefficient. On the available departures
\[
                (g_{t+1}-g_t)(g_{t+1}-3g_t)=0 .                  \tag{2}
\]
The left side at all dates obeys a recurrence of order at most
\(d(d+1)/2\). Indeed the vector of d consecutive entries evolves
by an invertible rational matrix. Its pair products, one for
each unordered pair with repetition, evolve by a fixed linear
map. Both \(g_t\) and \(g_{t+1}\) are linear functionals of the
original vector, also when \(d=1\). Apply Cayley–Hamilton to
the pair products. Thus (2) holds for every t.

In particular the extension is positive, and all successive
ratios are 1 or 3. After normalizing each d-vector by its
first entry, there are at most \(2^{d-1}\) possibilities.
The projective evolution is invertible. A repetition therefore
implies a return to the initial projective point with lag
\(1\le h\le2^{d-1}\). For some integer \(0\le m\le h\),
\[
                  g_{t+h}=3^m g_t\qquad(t\ge0).                   \tag{3}
\]
Let P be the monic minimal annihilator over the rationals of
this infinite sequence, of degree k. Polynomial division shows
that P divides both the recurrence polynomial and \(X^h-3^m\).
Thus \(1\le k\le d\), P is integral by Gauss's lemma, and
each root has absolute value \(3^{m/h}\le3\).

## 2. Why the extension gives an integer orbit

A periodic continuation of the parity word by itself would be
insufficient. Put \(Y_t=g_t(y_t+1)\) on the known segment.
Direct substitution gives
\[
           (2E-3)Y=\tfrac32(E-1)g,\qquad
                         0<Y_t\le3^t(y_0+1).                      \tag{4}
\]
For the bound, use \(Y_{t+1}=(3/2)(Y_t+f_t)\) and \(f_t\le Y_t\).
For the integers \(v_t=(P(E)Y)_t\) we obtain
\(2v_{t+1}=3v_t\) while defined, whence \(2^{L-k}\mid v_0\).
Writing \(P_i\) for the coefficients,
\[
   |v_0|\le(y_0+1)\sum_i |P_i|3^i
             \le(y_0+1)6^k < 2^{L-k}.
\]
The middle bound follows by expanding P in terms of its roots.
So all the known \(v_t\) vanish. Continue Y by P. This extension
is integral because P is monic integral. Both sequences in (4)
are annihilated by P and agree for the first k entries of the
equation, so (4) continues to hold. Also \(Y_{t+h}=3^mY_t\).

Set \(R_t=Y_t/g_t\), which has odd denominator at every date.
Starting with \(R_0=y_0+1\), the following two equations inductively
force \(R_t-1\) to be a positive integer following T.

* If \(g_{t+1}=g_t\), then \(2R_{t+1}=3R_t\).
  As \(R_t\) is integral and \(R_{t+1}\) has odd denominator,
  \(R_t\) is even. This is the odd departure of \(R_t-1\).
* If \(g_{t+1}=3g_t\), then \(2R_{t+1}=R_t+1\).
  This forces \(R_t\) odd and gives the even departure.

Finally \(R_{t+h}=R_t\) proves actual periodicity starting at
\(x_j\), as asserted. For an escaping orbit the two conditions
in (1) must therefore fail to hold together. A recurrence of
order r for \(f_0,\ldots,f_{N-1}\) gives one of order \(r+1\)
for g by multiplication by \(X-1\). This proves the claimed
square-root lower bound for both records.

The size condition in (1) matters. With \(x_0=2^N-1\), the first
N departures are all odd, so the initial g is constant. The
nonzero constant coefficient of \(X-1\) would force periodicity
from launch under the test. For even \(N\ge2\) the launch is a
multiple of three, impossible on a positive cycle since an odd
departure leaves that residue class forever.

### A conditional consequence for simple finite paths

Assume the external irrationality-exponent theorem as applied in
[PR 242, CLOCK](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/cycle/CLOCK.md).
The relevant statement in
[openai/math](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64)
was inspected without rebuilding that development.
For fixed \(\eta>0\), any pairwise distinct
\(x_0,\ldots,x_{N-1}\) with \(x_0+1\le 2^{(1-\eta)N}\) have
linear complexity at least \(N^{1/2-o(1)}\) in either record.

In fact, if an order \(r\le N^{1/2-\epsilon}\) for g were
possible along an unbounded sequence for some \(\epsilon>0\),
the above proof would apply. Let b be the primitive shortcut
period of \(y_0\). Then \(b\ge N-j\). With p odd departures
on this cycle, \(p/b=1-m/h\). The integer
\(|P(0)|=3^{mk/h}\) shows that the reduced denominator q of
\(p/b\) divides k, by unique factorization. Multiplication of
the shortcut equations on the primitive cycle gives
\[
   0<\log_3 2-p/b
    =\frac1b\sum_{t<b:\ y_t\ {\rm odd}}\log_3(1+1/(3y_t))
    \ll \frac{\log(2b)}b
\]
by distinctness and the harmonic sum bound. Thus q tends to
infinity. The quoted theorem applies also to \(\log_3 2\)
by taking the reciprocal in the same field. It gives
\(q^{-2-o(1)}\ll\log(2b)/b\), contradicting \(q\le r\).
The loss of one in passing from f to g is immaterial.

## 3. A local linear lower bound at large terminals

This proof is independent of Sections 1 and 2 and works with
arbitrary finite positive trajectories, including cycles.
Put \(\ell=\log_3(x_N+1)\). Choose integers \(K\ge1\),
\(K+1\le\ell\), \(B=\lceil\ell\rceil+K+1\). Assume at least B
odd departures and write s for the date of the B-th most recent
one. For any \(1\le a\le\min(K,s)\) form the matrix
\[
                  V=(f_{t-i})_{s\le t<N,\ 0\le i<a}.
\]
Then
\[
   \boxed{\qquad
          \operatorname{rank} V\ \ge\
                       \frac{aK-a(a-1)/2}{K+\log_3(3/2)}.
          \qquad}                                                  \tag{5}
\]
Consequently the same lower bound holds for the order of any
recurrence for f on the suffix \(s-a+1,\ldots,N-1\). Indeed after
reversing columns each later column from the recurrence order
onward is a linear combination of its predecessors.

This is a different use of the division in
[PADE_RANK](PADE_RANK.md). No small-discrepancy or sparsity
hypothesis is required. Use \(z=2/3\) and
\[
 H(X)=x_0+1+\sum_{t<N} f_t X^t,\quad
 H(z)=z^N3^{e_N}(x_N+1)=2^N3^{-o_N}(x_N+1)
\]
by (4). Consider integer polynomials
\(Q(X)=\sum_{i<a} q_i X^i\) with
\[
           3^i\mid q_i,\qquad |q_i|<3^K.                           \tag{6}
\]
We show that no nonzero such vector can have \(Vq=0\).

Indeed \(QH=P+X^N L\) with \(\deg P<s\), since \(s\ge a\)
keeps the large constant out of all tested rows. Every coefficient
of \(QH\) at \(t<N\) is divisible by \(3^{e_t}\), since
\(i+e_{t-i}\ge e_t\). In particular \(3^{o_s}P(z)\) is integral.
It is divisible by \(2^N\) from the identity for \(QH\), clearing
any extra powers of three and using coprimality. But by positivity,
\[
  3^{o_s}|P(z)|<3^{o_s+K+1}H(z)
          \le 2^N,\qquad o_N-o_s=B .
\]
Here we used \(1/(1-z)=3\). Hence \(P(z)=0\).
Every coefficient of L has magnitude at most
\(3^K\sum_{t<N} f_t<3^{K+e_N}\), since the constant contribution
from \(x_0+1\) cannot reach this tail. Therefore
\[
             |Q(z)|=\frac{|L(z)|}{3^{e_N}(x_N+1)}
                    <\frac{3^{K+1}}{x_N+1}\le1.
\]
Condition (6) makes \(Q(z)\) an integer. So \(Q(z)=L(z)=0\).

Divide P,Q,L by \(3X-2\) in \(\mathbb Z[X]\). The resulting Q
still satisfies (6), by the coefficient bound of
[PADE_RANK](PADE_RANK.md) and the recursion
\(q_i=3u_{i-1}-2u_i\) on its quotient coefficients with
\(u_{-1}=0\). Indeed \(3^i\mid u_i\) by induction. The identity
and the degree cutoffs persist, so the argument repeats. This
excludes every nonzero Q as claimed.

Now take the nonnegative possibilities in (6), in number
\(3^{aK-a(a-1)/2}\). Projection of \(Vq\) to a basis of rows
must distinguish them by subtraction. The output at t is
a nonnegative multiple of \(3^{e_t}\) and is at most
\[
       (3^K-1)\sum_{j\le t}f_j
            =(3^K-1)(3^{e_{t+1}}-1)/2
            <(3^K-1)(3/2)3^{e_t}.
\]
Hence the output count is at most \(3^K(3/2)\). Comparing the
counts proves (5).

### Window size

Take \(K=\lfloor\ell\rfloor-1\). When \(s\ge K\), the choice
\(a=K\) gives rank at least \(K/2\). For instance any cycle
can be extended backwards enough to meet this condition.
The matrix is unchanged up to a global nonzero factor if one
restarts the count of even dates just before its first entry.

For fixed \(x_0\) and \(x_N\to\infty\) there are automatically
enough odd departures for
\[
             s\ge o_N-B\ge
          \left(\frac1{\log_3(3/2)}-2\right)\ell-O_{x_0}(1)
                     > .70\ell
\]
eventually. Indeed \(x_t+1\) multiplies by \(3/2\) at odd
departures and decreases at even ones. Thus \(a=\lfloor.70\ell\rfloor\)
in (5) gives \((.455-o(1))\ell\), proving the stated weaker form.

If \(x_N\ge x_s\) and \(x_s,\ldots,x_{N-1}\) are distinct, then
the row span in shortcut time satisfies
\[
          N-s\le B\log_2 3+O(\log(2B)).
\]
This follows by multiplying the equations from s to N, bounding
the sum of log corrections by \(O(\log(2B))\) from the B distinct
odd states. In particular at large records of an escaping orbit the
test uses only \(O(\log x_N)\) consecutive shortcut steps.

**First gap.** Unbounded trajectories can still have all these
lower bounds on complexity. Turning the quadratic continuation
into a contradiction would require an upper bound or a different
mechanism forcing an exact relation. Nothing here forces such a
relation for a general orbit.

## Finite controls

Run `python3 -B check_quadratic_extension.py` and
`lean -DwarningAsError=true QuadraticExtension.lean` with Lean
4.36.0 and Std. The Lean file checks finite arithmetic steps.
The matrix, recurrence, and asymptotic proofs above are written
arguments.
