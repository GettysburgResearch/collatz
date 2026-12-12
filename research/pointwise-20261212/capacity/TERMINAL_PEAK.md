# Individual terminal grades have polynomial Fourier peaks

**Proposed written theorem with an integer certificate.**
Let $T(2x)=x$, $T(2x+1)=3x+2$ and let $Q_t$ count odd
departures through t steps. Use the grade-resolved functions
and normalized Fourier transform of
[TERMINAL_ARCSINE](TERMINAL_ARCSINE.md),
$$
    f_{t,q}(x)=1_{Q_t(x)=q}(-1)^{T^t x},\qquad
    \widehat f_{t,q}(j)=\mathbb E_{x\bmod 2^{t+1}}
                        f_{t,q}(x)e^{-2\pi i jx/2^{t+1}} .
$$
For each fixed B, uniformly for $|q-t/2|\le B\sqrt t$,
$$
 \boxed{\quad
     \widehat f_{t,q}(3^q)=
             2^{-t}\binom tq (C+o(1)),\qquad
        \operatorname{Im} C>1/10 .
 \quad}                                                          \tag{1}
$$
In fact the relative limit holds along every sequence $q/t\to1/2$.
Thus $\max_j |\widehat f_{t,q}(j)|\asymp_B t^{-1/2}$
throughout the indicated central band by the trivial upper bound
and Stirling. In particular there is no exponential bound on the
individual coefficients, or on the maximum over j of the sum of
absolute values over grades. There is also no exponential bound
uniform in the phase per odd step, since integrating against that
phase extracts each grade. The calculation does not give this
conclusion for the particular sum over grades with all phases equal.

## 1. A single intercept characteristic function

Write $e(u)=\exp(2\pi i u)$. The affine identity on the parity word is
$$
             T^t x = 3^{Q_t(x)}2^{-t}x+E_t .
$$
The phase at $j=3^q$ on the given grade reduces exactly to
$e(E_t/2)$. All t-bit parity words are equally likely by the
usual binary prefix bijection. Reading their bits $b_i$ in reverse
chronological order, put $S_k=b_1+\cdots+b_k$. Then
$$
             E_t=\sum_{i=1}^t b_i 3^{S_{i-1}}2^{-i}.
$$
On conditioning $S_t=q$, a fixed number of the first bits
converges to iid fair bits whenever $q/t\to1/2$. The tails of
this real sum are uniformly negligible in square-root moment.
Indeed expand the product of $1+(\sqrt3-1)b_j$ for $j<i$.
The conditional probability that an indicated set of k bits are
all one is at most $(q/t)^k$ by sampling without replacement.
Consequently
$$
     \mathbb E[3^{S_{i-1}/2}\mid S_t=q]
                \le (1+(\sqrt3-1)q/t)^{i-1},
$$
whose base stays bounded away from $\sqrt2$ on the lower side.
Use subadditivity of square roots and sum a geometric series.

It follows that the limiting constant in (1) is
$$
                 C=\mathbb E e(E_\infty/2)
$$
for the same series with independent fair bits. For
$r=(1+\sqrt3)/(2\sqrt2)<967/1000$ and $m\ge0$ we have
$$
      \mathbb E\sqrt{E_\infty-E_m}
             \le \frac{r^m}{2\sqrt2(1-r)}.
$$
This also proves almost sure convergence. Since
$|e(v/2)-1|\le\min(2,\pi|v|)\le3\sqrt{|v|}$,
the truncation error in C at $m=320$ is at most
$60(967/1000)^{320}<2/1000$.

## 2. Certificate

[CheckTerminalPeak.py](CheckTerminalPeak.py) uses only integers.
With $m=320$ put $R_{m,q}=1$ for $0\le q\le m$. For
$k=m-1,\ldots,0$ compute
$$
       R_{k,q}=\tfrac12\left(R_{k+1,q}+
           e(3^q/2^{k+2})R_{k+1,q+1}\right),\qquad 0\le q\le k .
$$
This conditions on the next bit at $S_k=q$ and sums its term
and all later ones, so $R_{0,0}=\mathbb E e(E_m/2)$.

With scale $S=10^{20}$ the script returns the following integer
real and imaginary parts for its approximation to $S R_{0,0}$:
$$
               -831698542777223338,\qquad
               10813606022878029439 .
$$
Here is a bound for rounding and truncation in this integer
calculation.

1. Machin's identity $\pi=16\arctan(1/5)-4\arctan(1/239)$
   and 32 alternating terms give the checked enclosure within
   $1000/S$ of the stored constant. Reduce each phase to a signed
   residue first. Its rounded angle differs from the exact one
   by at most $1001/S$, and has absolute value below four.
2. The exponential of the imaginary angle is evaluated through
   degree 36 by Horner's rule, starting at one and repeatedly
   replacing z by $1+i\theta z/k$ for $k=36,\ldots,1$.
   The Taylor error on the real axis is at most $4^{37}/37!$
   by the integral remainder. Rounding downward in each coordinate
   at every step contributes at most
   $(2/S)\sum_{j=0}^{35}4^j/j!<110/S$ after propagation.
   Including the angle error gives total absolute error below
   $10^{-15}$ per phase.
3. The exact $R_{k,q}$ have modulus at most one. Thus a maximum
   absolute error D on one row becomes at most
   $(1+10^{-15})D+10^{-15}+2/S$ on the preceding row.
   Over 320 rows the error is less than $10^{-10}$.

The checked imaginary part is between $0.108$ and $0.109$ in
unscaled units. Restoring both bounds proves (1).
