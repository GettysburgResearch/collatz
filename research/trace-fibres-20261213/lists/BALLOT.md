# The local law when every prefix passes

**PROPOSED written lemma for [CLUSTERS](CLUSTERS.md).**
We give details of the random walk inputs, including the moving
endpoint phase. We use classical ballot factorization, derived
below, and the elementary binomial estimates from Stirling's
formula. All logs are binary.

Keep p, $\gamma$, H and $\mathcal B_n$ from [LISTS](LISTS.md).
In the auxiliary iid experiment write $S_j=Q_j-pj$ and use the
law $\mathbb P$ with probability p of a one. Let $P_n$ denote
the **uniform** law on the passing words. Set
$w=\log(p/(1-p))>0$. For any event A on these n bits
$$
 P_n(A)=\frac{\mathbb E[1_A 1_{\min_{j\le n}S_j\ge0}2^{-wS_n}]}
                    {\mathbb E[1_{\min_{j\le n}S_j\ge0}2^{-wS_n}]} .     \tag{1}
$$

## 1. The killed kernel

For $x,y\ge0$ let $K_n(x,y)$ be the probability to go from x
to y in n steps staying nonnegative. Define $U^\pm_j(z)$ as
the probability that the walk $\pm S$ is strictly positive
at dates 1 through j and equals z at date j. Use unit mass
at zero for $j=0$. Write
$$
        V^\pm(z)=\sum_{j\ge0}\sum_{0\le u\le z}U^\pm_j(u),
$$
with sums over atoms. Use zero for negative z. For any $\lambda>0$,
$$
 \begin{split}
   \sum_z 2^{-\lambda z} U^\pm_n(z)&\ll_\lambda(n+1)^{-3/2},
           \qquad V^\pm(z)\ll_\lambda 2^{\lambda z},\\
   K_n(x,y)&\ll_\lambda 2^{\lambda(x+y)}(n+1)^{-3/2}.              \tag{2}
 \end{split}
$$
Uniformly for bounded x,y with $y-x+pn$ integral, writing
$c=(2\pi p(1-p))^{-1/2}$,
$$
         K_n(x,y)=c n^{-3/2}\big(V^-(x)V^+(y)+o(1)\big).          \tag{3}
$$

Here is a derivation. Since p is irrational, the minimum time
of any nonempty word, including time zero as a candidate, is
unique. Read the part left of the minimum backwards with
increments negated. The kernel is the sum
$$
  \sum_{i+j=n}\sum_{x-u=y-v\ge0} U^-_i(u)U^+_j(v).                 \tag{4}
$$
Without the floor requirement this factors the unrestricted
walk series $\sum_{n\ge0}z^n\mathcal L(S_n)$ into the negative
(reflected displacement of $U^-$) and positive series. Use
convolution multiplication of measures in the coefficients.
The series is also the inverse of $1-z\mathcal L(S_1)$.
Taking the formal logarithm and separating strictly positive
and strictly negative displacements proves
$$
     U^\pm=\exp_*\bigg(\sum_{j\ge1}
              z^j\mathcal L(\pm S_j)|_{(0,\infty)}/j\bigg).
$$
Indeed every positive-order term of the log of each factor
has the corresponding strict sign.

After weighting displacements by $2^{-\lambda u}$, the total
mass of each order j in the exponent is at most
$C_\lambda(j+1)^{-3/2}$ by the uniform $O(j^{-1/2})$ binomial
atom bound and a geometric series. Convolving this scalar
majorant with itself costs a constant factor, by splitting
at half the index. Summing all powers with factorial denominators
gives the first part of (2), and (4) gives the rest.

For bounded $z>0$ in the appropriate lattice at date n,
$$
                U^\pm_n(z)=c n^{-3/2}(V^\pm(z)+o(1)).             \tag{5}
$$
In any fixed convolution power of the exponential, only one
large time matters. Indeed one index is at least n divided by
the power, and after its $O(n^{-3/2})$ bound, the contribution
with any second index above M is $O(n^{-3/2}M^{-1/2})$ with
constant depending on the power and endpoint bound. For the
other indices fixed, the binomial local estimate on the long
index is $c n^{-3/2}(1+o(1))$ including its reciprocal length
factor, provided the remaining displacement is strictly positive.
There is one choice of large index per factor, cancelling the
last factorial factor. The other terms therefore sum to the
cumulative U. Their total displacement cannot equal z at any
earlier total date by irrationality. The bounds proving (2)
dominate the powers after multiplication by $n^{3/2}$, giving
uniform convergence including near jumps.

Apply this argument once more in (4), keeping either i or j
bounded, then raising the bound. In the first case one counts
pairs of bounded-time atoms $u\le x,v\le y$ with $x-u\le y-v$,
using (5) on the long side and the cumulative measure from it.
In the second case the inequality reverses. Equality would
require the two bounded dates to sum to n, again by irrationality.
The removed tails are uniformly small by (2). This gives (3).

## 2. Limits and uniform bounds

The denominator in (1) is
$$
 c n^{-3/2}\left(\sum_{\substack{y\ge0\\ y+pn\in\mathbb Z}}
                   2^{-wy} V^+(y)+o(1)\right)\asymp n^{-3/2}.    \tag{6}
$$
This follows by (2)–(3) with $x=0$ and $0<\lambda<w$.
The sum is uniformly bounded away from zero by its first term.
For any fixed length j the probability of a specified prefix
under $P_n$ converges to
$$
    \mathbb P(\text{prefix})\,
       1_{\min_{i\le j}S_i\ge0}V^-(S_j).                           \tag{7}
$$
Indeed use $K_{n-j}(S_j,y)$ in the numerator with **the same**
endpoint phase $y+pn\in\mathbb Z$. Its sum cancels (6).
This defines a consistent infinite law $P_\infty$ by the limits.
For a passing prefix at $j\le n/2$, its probability relative
to the iid law is bounded by $C_\lambda 2^{\lambda S_j}$
for each $0<\lambda<w$, by (2).

Under $P_n$ the real correction
$$
        R_n=\sum_{i<n} e_i2^i/3^{Q_{i+1}}
                \le\sum_{i<n}2^{-\gamma S_i}
$$
has **uniformly bounded moments of every fixed order**. In
fact for k nondecreasing times $i_1,\dots,i_k$, insert at each
time the weight $2^{-\gamma S_{i_j}}$ into (1). Apply (2)
on each intervening interval with $2\lambda<\min(w,\gamma)$.
Summing over the k positions in space and the endpoint costs a
constant to the power $k+1$ by geometric summation on each lattice.
The time gaps contribute the $(k+1)$-fold convolution of
$(j+1)^{-3/2}$ at n. By the same scalar bound and (6),
$\mathbb E_{P_n} R_n^k\le k! A^{k+1}$ for an absolute A.
In particular the tails are uniformly exponential.

Finally $\max_{j\le n} S_j/\sqrt n$ is tight under $P_n$.
For either sign of the iid walk, the probability starting at
$x\ge0$ of staying nonnegative through m is
$O_\lambda(2^{\lambda x}/\sqrt{m+1})$. To see this from (4),
the survival from zero is the total mass of U for that sign
at m. In the scalar exponential formula its logarithm has
coefficients $1/(2j)+O(j^{-3/2})$ by the binomial normal
approximation with $O(j^{-1/2})$ error. The first term exponentiates
to $(1-z)^{-1/2}$ with coefficients $O((m+1)^{-1/2})$,
and the absolute error series exponentiates with coefficients
$O((m+1)^{-3/2})$ as above. Convolve with the other sign's mass
restricted to $u\le x$ by (2). Consequently a killed transition
from any x to y over m dates costs $O_\lambda(2^{\lambda y}/m)$
by reversing the last half for survival and using the unrestricted
atom bound on the first half, or $O_\lambda(2^{\lambda x}/m)$
by the forward version. For a visit above $K\sqrt n$ before
$n/2$, stop the iid walk from zero on hitting this height or
falling below zero, truncated at half time. The hitting probability
is at most $1/(K\sqrt n)$ by the mean-zero identity and bounded
overshoot below. Complete to y by the reversed survival estimate.
For a visit in the other half start from y in reverse, at cost
$(y+1)/(K\sqrt n)$ by the same stopping argument, and complete
to zero. Summing with $2^{-wy}$ and dividing by (6) gives
$O(1/K)$, as required.

## 3. A polynomial prefix cost

We record a strengthening used for late mergers. Survival for
m steps from $x\ge0$ is $O((1+x)/\sqrt{m+1})$ for either sign.
For $x<\sqrt m$ stop on exiting $[0,\sqrt m)$ or at m. The
probability of exiting above is at most $(x+1)/\sqrt m$ by
the mean identity. At the stopping time the state lies in
$[-1,\sqrt m+1]$ and has mean x, so its second moment is
$O((x+1)\sqrt m)$. Subtracting the initial square and dividing
by $p(1-p)$ gives the expected stopping time. This bounds the
probability of no exit by the same order as the upper exit.
For larger x use the trivial bound. Splitting a killed transition
into thirds and using survival on the first and reversed last
thirds and the unconditional point probability in the middle,
$$
    K_m(x,y)\ll (1+x)(1+y)(m+1)^{-3/2}.
$$
Thus on passing prefixes of length $j\le n/2$, $P_n$ relative
to the iid law is at most $O(1+S_j)$. The same holds for
$P_\infty$ by (7).
