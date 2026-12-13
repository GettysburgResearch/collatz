# A test with only rational inputs and no unspecified limit value

**PROPOSED written theorem.** Use [SERIES](SERIES.md) with
its hypotheses, including the uniform strict-cone estimate.
Choose **any** positive integers $h_m\to\infty$, however
slowly. Take $l_m=\lfloor m\log_2 3\rfloor$ and
$$
    \boxed{\displaystyle
       b_m=3^{-m}F_{l_m+h_m}(1-3^{-m}) .}                         \tag{1}
$$
The value in (1) is rational and uses just the finite binary
sum in SERIES (1). It is enough to prove that $b_m$
**converges**, even without evaluating its limit.
In fact the following statements are equivalent.

1. Every positive start reaches 1.
2. $(b_m)$ converges.
3. $\liminf_{m\to\infty}(b_{m+1}-b_m)\ge0$.
4. $\limsup_{m\to\infty}(b_{m+1}-b_m)\le0$.

If there is even one failure the values have strictly
positive lower limit and their cluster set is a
nondegenerate interval. There exist $\epsilon>0$ and
a finite K such that **every** sufficiently late block
of K indices contains both an increase by $\epsilon$
or more and a decrease by $\epsilon$ or more. The same
is true using any fixed base $B\ge2$ in place of three
in (1), provided B is an integer other than a power of
two, with $l_m=\lfloor m\log_2 B\rfloor$.
For base two the sequence always converges.

## 1. Why a short additional horizon works

Use $\mathcal R_d$ for the positive integers with every
prefix score nonpositive up to date d. Thus $\mathcal R_0$
is all the positive integers. The finite version of
SERIES (4) is the exact identity
$$
             F_n(z)=\sum_{t=0}^n 2^t
                \sum_{y\in\mathcal R_{n-t}} A_t(y)z^{2^t y}.       \tag{2}
$$
There is no first-visit restriction. The word from an x
is cut uniquely, even in the presence of repetitions.
For every $Y\ge1$,
$$
        \#(\mathcal R_d\cap[1,Y])\ll
                   Y\cdot 2^{-0.007\min(d,\log_2 Y)},              \tag{3}
$$
by the complete-period argument of SERIES §2 at the smaller
integer length.

Let $u=a2^{-l}\to0$ with $1\le a\le2$ and $n=l+h$, where
$h\to\infty$. In SERIES (5) one can use the finite $F_n$
in place of F, and even
$$
                  u F_n\big(\xi(1-us)\big)
$$
on any compact subset of $\Re s>0$, for all sufficiently
small u. To check this, substitute $t=l+j$ in (2).
For fixed $j,y$ the root test stabilizes, $A_{l+j}(y)\to A(y)$,
and
$(1-us)^{2^{l+j}y}=\exp(-a2^jys+o(1))$.
The same holds exactly in the exponent for the exponential
input. For $j\ge0$ the bound on each j line, after multiplication
by u, is $O(2^j\exp(-c2^j))$ by uniform boundedness
and geometric summation, for some $c>0$ on the compact set.
For $j<0$ the length of the root test is $h-j\ge-j$.
Partition y into consecutive intervals of length $2^{-j}$.
The count up to the end of interval i, numbering from one,
is $O(i2^{-j}2^{0.007j})$ by (3). Thus the whole j line costs
$O(2^{0.007j})$ using the exponential tail in i. This gives
a summable bound uniform in l, h and the angle. It proves
the claim and gives **exactly** the same oscillation conclusion
as SERIES (6) for these finite rational functions. In particular
when $u=2^{-l}$, $\xi=1$, $1\le s\le2$ one may use just
an increasingly fine rational grid of s in that test.
Local uniform convergence along subsequences suffices.

## 2. The dyadic profile

For $\xi$ any fixed dyadic root of unity the phase limits
in SERIES (5) all equal one. Define the continuous function
of period one
$$
 \begin{split}
          P(v)&=\sum_{y\in\mathcal R}\frac{A(y)}{y}
                            K(v+\log_2 y),\\
          K(v)&=\sum_{j\in\mathbb Z}2^{v+j}e^{-2^{v+j}} .
 \end{split}
$$
The first series converges absolutely and uniformly by
SERIES §2. Thus uniformly as $l\to\infty$, $h\to\infty$,
$$
      u F_{l+h}(\xi(1-u))=P(\log_2 u)+o(1).                        \tag{4}
$$
This follows by passing to subsequences of the scale a
above, absorbing integer shifts into the period. For
$u=B^{-m}$ the choice of l in (1) differs from the one
normalizing a above by at most one. This makes no difference.

Under a failure P is everywhere positive. It is nonconstant
by SERIES §3. For a direct Fourier calculation use
$\widehat P(k)=\int_0^1 P(v)e^{-2\pi ikv}\,dv$. Then
$$
   \widehat P(k)=
        \frac{\Gamma(1-2\pi i k/\log2)}{\log 2}
               \sum_{y\in\mathcal R}\frac{A(y)}{y}
                              e^{2\pi i k\log_2 y}.                \tag{5}
$$
Unfold the sum over j and use the integral for the gamma
function. Gamma is nonzero here. The finite positive measure
in (5) has a nonzero atom, so it cannot have all nonconstant
Fourier coefficients zero. In particular the small size of
the gamma factor for nonzero k is no justification for
discarding the oscillation.

For B as in the assertion $\log_2 B$ is irrational, so the
cluster set is exactly the range of P. The continuous function
$P(v-\log_2 B)-P(v)$ has zero integral but is not identically
zero by density of the irrational rotation. Thus it has
strictly positive and negative values on two open intervals,
with magnitude bounded below there. Each interval is visited
with bounded gaps by the rotation, by compactness applied to
its backward translates. Equation (4) proves the asserted
oscillations. Under convergence $P\equiv0$, completing the
equivalences.

For example any variation bound
$\sum_{m\le M}|b_{m+1}-b_m|=o(M)$ on an unbounded subsequence
would suffice. Its normalized limit is exactly
$\int_0^1|P(v-\log_2 3)-P(v)|\,dv$ by uniform distribution.
We do not know that this vanishes.

[Finite checks](check_series.py) compare the first 4096
coefficients through depth 13 from the geometric expansion,
the forward maximum rule and a backward suffix test. They
also check the exact residue at one of each finite sum.
They do not test an infinite root condition or the limits.

## 3. A failed monotonicity shortcut

A comparison valid at **each** fixed n over the whole
radius range would have been useful for the simultaneous
test. Even simple monotonicity of $uF_n(1-u)$ fails. At
$n=4$ the exact rational calculation in the control gives
$$
 \begin{array}{c|c}
       u & uF_4(1-u)\\ \hline
       1/9 & <1\\
       1/27 & (1.075,1.076)\\
       1/81 & (1.050,1.051)
 \end{array}
$$
These numbers come from the 16 geometric terms, without
truncating their series. This example concerns a fixed
function. It does not obstruct eventual one-sided bounds
for the diagonal sequence (1).
