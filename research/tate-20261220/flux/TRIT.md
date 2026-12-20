# The second binary digit of a random ternary residue

**PROPOSED written theorem.** This result concerns escape. A cycle
of any length gives zero limiting weight. The only previous estimate
used below is boundedness of the sum of reciprocals along a simple
positive shortcut orbit. For example, take $m=0$ in
[the Lean packing bound](../synchronous/Packing.lean) and pass to
the limit. No input about natural densities, transfer on long
intervals or mixing is required.

The random trit approach was suggested by
[PR 246, Flux, §1](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md)
and the second tilt in [Crossing Spectrum, §1](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/CROSSING_SPECTRUM.md).
Here the second tilt is used on the **whole word**. It gives a
summable weight at individual starts and an irrational rotation
that can be observed through just one binary digit.

## 1. A bounded sequence and a signed test

Take independent $G_i$ with $\Pr(G_i=g)=3/4^g$ for $g=1,2,\ldots$,
put $S_j=\sum_{i\le j}G_i$ and let $X_n$ be the unique positive odd
representative below $2\cdot3^n$ of
$$
             \sum_{j=1}^n3^{j-1}2^{-S_j}\pmod {3^n}.
$$
Use $X_0=1$. All inverses are taken modulo the displayed power.
Put $\alpha=\log_2(3/2)$,
$L(y)=\{\log_2 y\}$, and $c(y)=\mathbf1_{L(y)<\alpha}$.
Thus $c$ tests whether the second most significant binary digit
is zero, padding 1 on the right with a zero. Define
$$
   U_n=3^n\mathbf E X_n^{-2},\qquad
   B_n=3^n\mathbf E\,[X_n^{-2}c(X_n)],\qquad
   J_n=B_n-\alpha U_n .
$$
Both $U_n$ and $B_n$ lie in $[0,\pi^2/8]$. The total $U_n$ has
a limit. The signed sequence has bounded sums over **all** finite
intervals of dates, unconditionally. Yet
$$
   \boxed{\quad\lim_{N\to\infty}\frac1N\sum_{n<N} J_n^2=0
       \quad\Longleftrightarrow\quad
             \text{there is no escaping positive orbit}.\quad}      \tag{1}
$$
The limit exists. A single escaping orbit makes $B_n$ fail even
to have a limit. More precisely it produces a positive asymptotic
variance in every sufficiently long interval of dates, uniformly
in its initial date. Its entire limiting weighted phase measure is
recoverable from $B_n$.

A second test uses the **next trit** under the same sampling law.
With $R_n=3\mathbf1_{X_{n+1}=X_n}-1$ define
$$
                 A_n=3^n\mathbf E[X_n^{-2}c(X_n) R_n].
$$
Then (1) also holds with $A_n$ replacing $J_n$. The corresponding
average *without the digit*, $3^n\mathbf E[X_n^{-2} R_n]$, tends
to zero and is absolutely summable whether or not there is escape.
This identifies an actual cancellation that survives concentration
and the extra sign restriction for which the problem is open.

## 2. Exact change of measure

Write $\Phi x=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers and
$w_n(x)=\prod_{j<n}3\Phi^j x/(3\Phi^j x+1)$, $w_0=1$.
For any bounded function $f$ on positive odd integers let
$$
 C_n(f)=\sum_{x\ {\rm odd}\ge1}m_n(x)f(\Phi^n x),
 \qquad m_n(x)=\frac{w_n(x)^2}{x^2}.
$$
We have
$$
 \begin{split}
 C_n(f)&=\sum_{y\ {\rm odd}\ge1}
       \frac{3^n\Pr(X_n\equiv y\bmod 3^n)}{y^2} f(y),\\
 \left|C_n(f)-3^n\mathbf E[f(X_n)/X_n^2]\right|
        &\le\frac{\pi^2}{24\cdot3^n}\|f\|_\infty .                \tag{2}
 \end{split}
$$
Indeed, read the gaps in reverse from target $y$ by taking
$v\mapsto(2^g v-1)/3$ in sampling order. The congruence is
necessary and sufficient for each step to be integral, as one
sees by multiplying by $2^{G_1}$, subtracting 1, dividing by
3 and inducting. All these predecessors are positive odd, with
the prescribed exact forward valuation. Each word has probability
$3^n4^{-S_n}$, so the numerator contributed in (2) is
$(3^n2^{-S_n})^2$. Dividing by $y^2$ gives $m_n(x)$ by multiplying
the forward identities. Every start is counted once. The omitted
lifts are $X_n+2j3^n$ with $j\ge1$, giving the error bound.

The weights decrease to $m(x)=w(x)^2/x^2$ with $w=\lim w_n$.
They converge in sum norm by domination. The limit is zero for
all eventually periodic starts, and positive for every escaping
odd start by the simple-path reciprocal bound. Even starts first
halve to an odd one. Hence
$$
             U_n\longrightarrow M=\sum_{x\ {\rm odd}\ge1}m(x)
$$
and $M>0$ exactly in the presence of escape. The total variation
$\sum_n|U_{n+1}-U_n|$ is finite by monotonicity of $C_n(1)$
and (2). On the same infinite gap sequence, $X_{n+1}$ is either
$X_n$ or exceeds $2\cdot3^n$. This gives
$$
             A_n=B_{n+1}-B_n+O(3^{-n})
$$
and proves the assertion about the next trit without the digit.

## 3. Cancellation with a bounded primitive

On one odd step $v\mapsto y=\Phi v$, put
$\epsilon(v)=\log_2(1+1/(3v))$. Then, exactly,
$$
                c(y)-\alpha=L(v)-L(y)+\epsilon(v).                 \tag{3}
$$
Indeed $L(v)+\epsilon(v)<1$ since $v+1/3$ is below the next
binary power. Adding $\alpha$ crosses 1 exactly when the
resulting fractional part is below $\alpha$, including a crossing
with equality at 1. Therefore the contribution of the two $L$
terms in (3) over any interval of steps, with weights $m_{n+1}(x)$,
has absolute value at most $1/x^2$ by summation by parts. Moreover
$$
 m_{n+1}(x)\epsilon(\Phi^n x)
       \le \frac{m_n(x)-m_{n+1}(x)}{2\log 2}
$$
by $u\le e^u-1$. Sum over $x$ and use the summable errors in (2).
This proves the bounded sums assertion including date zero.

## 4. Reading every atom from a single digit

Use the circle of length one and the finite purely atomic measure
$$
            \mu=\sum_{x:\,m(x)>0}m(x)\,\delta_{L(x/w(x))},
 \qquad       H(s)=\int\mathbf1_{[0,\alpha)}(s+u)\,d\mu(u).
$$
Here $L$ is also used on positive reals. Then
$$
 \lim_{N\to\infty}\sup_{r\ge0}
   \frac1N\sum_{n=r}^{r+N-1}|B_n-H(n\alpha)|=0.                    \tag{4}
$$
Indeed $L(\Phi^n x)=n\alpha+L(x/w_n(x))\pmod1$ by the exact
affine product. Replacing $m_n$ by $m$ costs $o(1)$ in sum norm.
For each of finitely many escaping starts the phase perturbation
tends to zero. A digit error then requires proximity to one of two
boundaries. The irrational rotation visits such neighborhoods with
their lengths as limiting frequencies, uniformly in the starting
date, by the finite geometric sum for characters and approximation
of intervals. The finite initial dates cost $O(1/N)$, and the
remaining starts can be discarded at arbitrarily small total mass.
Use (2) to conclude (4).

Write $e(t)=\exp(2\pi i t)$. The function $H$ is a uniform sum of
weighted interval indicators and hence Riemann integrable. Its
Fourier coefficients are, for every $h\ne0$,
$$
  \lim_{N\to\infty}\frac1N\sum_{n<N}B_n e(-hn\alpha)
    =\frac{1-e(-h\alpha)}{2\pi i h}\int e(hu)\,d\mu(u).             \tag{5}
$$
The mean is $\alpha M$. None of the multipliers in (5) vanish.
This gives uniqueness by trigonometric approximation.

By (4) the mean squares in (1), with $J_n$ and with $A_n$
respectively, tend uniformly in the starting date to
$$
   \int_0^1 |H(s)-\alpha M|^2\,ds,\qquad
   \int_0^1 |H(s+\alpha)-H(s)|^2\,ds .
$$
Either being zero forces every nonconstant Fourier coefficient of
$\mu$ to vanish. This would give $\mu=M\,ds$, which for a purely
atomic measure implies $M=0$. The converse is immediate.

## 5. What remains

The trit law has independent gaps. Its next trit is generally
dependent on the prefix. The unsigned trit cancellation in §2 and
bounded signed sums in §3 do not imply small mean squares. To rule
out escape by (1) requires controlling the oscillation, even just
on a sequence of arbitrarily long intervals. Nothing in the proof
controls other cycles.

## 6. A failed sign argument and exact finite checks

The tempting inequality $A_n\le0$ holds for the first six transitions.
It fails already at $n=15$. In fact $A_{14}< -0.0020$,
$A_{15}>0.0011$, $A_{16}< -0.0017$ and $A_{17}>0.0017$.
These are rigorous finite inequalities from
[the check](check_trit.py), with no statistical error.

The first calculation stores
$h_n(r)=3^n\Pr(X_n\equiv r\bmod3^n)$ and solves
$$
   4h_n(r)=h_n(2r)+9\mathbf1_{r\equiv2\bmod3}h_{n-1}((2r-1)/3)
$$
on each doubling orbit modulo $3^n$, starting with $h_0=1$.
This follows by separating the first gap one and using geometric
memorylessness on longer gaps. The second calculation sums (2)
over the first 25,000 odd starts with the exact lift cutoff.
Its error is bounded using $\sum_{x>50000}x^{-2}\le1/50000$ and
directed integer rounding. The two computations agree within
that bound through row six. For the later signs use the second
calculation and the exact identity
$$
   A_n=C_{n+1}(c\mathbf1_{y<2\cdot3^n})-B_n .
$$
Both summands have one-sided errors, so their difference has
absolute error at most the larger bound. The sign changes rule
out one proof by monotonicity. They give no evidence of
nonzero limiting variance.
