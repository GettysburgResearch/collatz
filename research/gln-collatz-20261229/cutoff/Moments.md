# Keeping the constants in an elementary mean value argument

**Explore · PROPOSED.** This is a classical Vinogradov mean
value iteration with deliberately loose constants, written
out to avoid applying a fixed-degree theorem nonuniformly.
The exponential sum deduction will be used in
[Long powers](LongPowers.md). The input about primes is
only Bertrand's postulate. No new mean value estimate is
claimed.

## 1. Counting equal sums of powers

Take integers $k\ge2$, $K=k(k+1)/2$. Write $J_s(H)$ for
the number of pairs of ordered s-tuples from $[1,H]$
with the first k sums of powers equal, H a positive
integer. Equivalently it is the integral on the k-torus of
$|F|^{2s}$ with $F(\alpha)=\sum_{j=1}^H e(\sum_{l=1}^k
\alpha_l j^l)$. For $s=2k^2+bk$ with integer $b\ge0$ we
have the deliberately crude bound
$$
 J_s(H)\le \exp(C(1+b)(k+1)^6(s+1))
            H^{2s-K+K(1-1/k)^b},                               \tag{V1}
$$
with an absolute C.

For $b=0$ this follows by counting everything.
We give the step from s to $s+k$. For
$H\le\exp(100(k+1)^4)$ the exponential factor at the next
level absorbs $H^K$. Above that height, take
$R=2k^3$ distinct primes between $H^{1/k}$ and
$2^{R+1}H^{1/k}$, using successive doubled intervals
and Bertrand. They are all greater than k and less than H.

In $F^k$ write G for the terms with distinct variables.
Whenever $|F|\ge H^{3/4}$ one has $|F|^k\le 2|G|$.
Indeed inclusion-exclusion over the equalities of pairs
bounds the discrepancy by
$$
     2^{\binom k2}|F|^k H^{-1/2}.
$$
For each nonempty set of equalities, singletons contribute
F and a block of j identified variables costs at most H,
at most $H^{-1/2}|F|^j$ for $j\ge2$.

Assign each ordered distinct tuple to the first of our
primes p for which all its coordinates are distinct modulo
p. This is possible since the product of its positive
absolute pair differences is at most $H^{\binom k2}$.
Let $G_p$ be the corresponding subsum. Use the trivial
bound on the small values of F and Cauchy–Schwarz on the
rest. Writing $F_a$ for F restricted to inputs congruent
to a modulo p, we get
$$
 J_{s+k}(H)\le H^{3(s+k)/2}
  +4R\sum_p p^{2s-1}\sum_{a\bmod p}
                      \int|G_p|^2 |F_a|^{2s}.                   \tag{V2}
$$
The exponent of the first term is at most $2(s+k)-K$.


For a pair of k-tuples $x,y$ in the expanded integral,
a nonzero contribution requires
$$
      \sum_i(y_i-a)^j\equiv\sum_i(x_i-a)^j\pmod{p^j},
                      \qquad 1\le j\le k ,
$$
by translating the equations and using the remaining
variables in class a. At fixed x, lift the right sides to
modulus $p^k$ at cost $p^{k(k-1)/2}$. Each lifted list
of powers has at most $k!$ ordered solutions y. Modulo p
the multiset is determined by Newton identities and its
elements are distinct. Each solution lifts uniquely at
each further digit by the nonsingular matrix
$(j(y_i-a)^{j-1})_{j,i}$ over the field. This follows by
expanding the powers after adding multiples of $p^l$ to
lift from precision l to $l+1$. And $p^k>H$.
For each remaining pair the integral of the twisted
$|F_a|^{2s}$ is bounded by its untwisted integral, at
most $J_s(\lceil H/p\rceil)$ by translating and scaling
the equations.

Thus the second term in (V2) costs at most
$$
   4R^2 k! H^k
      \max_p p^{2s+k(k-1)/2} J_s(\lceil H/p\rceil).
$$
With $\Delta=K(1-1/k)^b$ insert (V1) and use
$\lceil H/p\rceil\le2H/p$. The residual power of p is
$k^2-\Delta\ge0$. Replacing p by $2^{R+1}H^{1/k}$
gives exponent
$$
       k+2s-K+\Delta+(k^2-\Delta)/k
                   = 2(s+k)-K+(1-1/k)\Delta
$$
on H. All new constant factors together cost
$\exp(O(s+k^5))$, absorbed by increasing the induction
index in the exponential of (V1). This proves (V1).

## 2. Sampling a polynomial phase at many shifts

Let $n=\log_2 X$, $k=\lfloor n^{.0003}\rfloor$,
$\epsilon=n^{-.0014}$. For sufficiently large integral X
and real $P(v)=\sum_{a=1}^k \beta_a v^a$ assume
$$
  \max|\beta_a|\le X^{-\epsilon/2},\qquad
  T_0=\max_a X^a|\beta_a|\ge X^{\epsilon/4}.
$$
Then
$$
      \boxed{\quad
        X^{-1}\left|\sum_{X\le v<2X}e(P(v))\right|
                         \le X^{-2n^{-.0022}} .\quad}            \tag{V3}
$$

Use the construction of (M4) in [Moving powers](MovingPowers.md)
with derivative order j in place of the letter k used there,
and $\theta=\epsilon/16$. The degree bound is now k.
The interpolation proof is unchanged because
$k\log(2k)=o(\theta\log X/k)$. Thus
$$
   -1-\theta<\log_X(T_0 X^{-j})\le-\theta
$$
and, off $O(k)$ intervals of total length at most
$X^{1-\theta/(32k)}$, the magnitude of the j-th derivative
is within factors $X^{\pm\theta/16}$ of $T_0 X^{-j}$.
For $j=1$ the first-derivative proof there suffices.


Suppose $j\ge2$. Put $H=\lfloor\sqrt X\rfloor$ and
$$
   \alpha_l(v)=P^{(l)}(v)/l!\bmod1,\qquad 1\le l\le k.
$$
By averaging translates by $1\le h\le H$ and Taylor's
exact identity the left side of (V3) is bounded by
$$
       2H/X + X^{-1}\sum_v |F(\alpha(v))|/H .                    \tag{V4}
$$
Discard the bad intervals from this average at their
relative size plus $O(k/X)$. For the good integer
arguments the preimage of **any** interval of length
at most $H^{-1}$ in coordinate $j-1$ has cardinality
at most $X^{1-\theta/2}$, for large X. Indeed on one
good interval the unwrapped coordinate is monotone, with
derivative magnitude between $\Lambda X^{-\theta/16}$
and $\Lambda X^{\theta/16}$, where
$\Lambda=T_0 X^{-j}/(j-1)!$. Thus the count over all
pieces is at most
$$
    C k (1+ X\Lambda X^{\theta/16})
            (1+H^{-1}\Lambda^{-1} X^{\theta/16}).
$$
Use $\Lambda\le X^{-\theta}$ and
$\Lambda^{-1}\le X^{1+\theta+\theta/16}$ to get the
claimed bound.

Take $b=\lceil10 k\log n\rceil$ and $s=2k^2+bk$.
Partition the torus into boxes of side lengths
$1/M_l$ with $M_l=sH^l$. We use
$$
       \sum_{\rm boxes}\sup_{\rm box}|F|^{2s}
                      \le C^k s^k H^K J_s(H).                   \tag{V5}
$$
In fact $|F|^{2s}$ has frequencies bounded by $M_l$ in
each coordinate. Reproduce it by convolution with the
product of $2K_{2M_l}-K_{M_l}$ for the Fejér kernels
$K_m(t)=m^{-1}|\sum_{i=0}^{m-1}e(it)|^2$.
The absolute value of each factor is bounded by
$CM_l/(1+M_l^2\|t\|^2)$ with distance to integers.
Summing its translated suprema over the intervals in
that coordinate costs $O(M_l)$ uniformly. Integrate to
obtain (V5).


Hölder and the occupation bound now show the contribution
of good v to (V4) is at most
$$
 \left[X^{-\theta/2} C^k s^k H^{K-2s} J_s(H)\right]^{1/(2s)}
                      \le X^{-\theta/(6s)} .
$$
Indeed $K(1-1/k)^b\le K n^{-10}=o(\theta)$ and the log
of the remaining factors in (V1) and (V5) is
$O((k+1)^9(1+\log n)^2)=o(\theta\log X)$.
Finally $s=O(n^{.0006}\log n)$ so the displayed saving
and the discarded interval saving are both more than
enough for (V3).

This argument uses a mean value of the **full** polynomial
at small translates. It only has to keep one coefficient
dispersed on the circle. The continuous integral bound
in Moving powers §2 remains valid at this degree with the
same right side as (V3), by using the first derivative
there, including the stated constant multiplicative
changes to individual coefficients.
