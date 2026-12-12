# Which iterates can have an extra positive fixed point?

**Proposed written theorem with finite checks.** Use the shortcut map
$T(2x)=x,\ T(2x+1)=3x+2$ on the positive integers. Define

$$
 \mathcal E=\{n\ge1:\ \text{some } x>2 \text{ satisfies }T^n x=x\}.
$$

A member of this set would disprove Collatz. The following upper
bound uses the external computation of convergence through $2^{71}-1$
and the [joint charge estimate](../charge/DELAY_CHARGES.md) with
its separate finite checks. For **every** integer $N\ge1$,

$$
  \boxed{\displaystyle
    \#(\mathcal E\cap[1,N]) < \frac{N}{20\,000\,000}.}                 \tag{1}
$$

Thus a uniformly sampled iterate from any initial interval has
probability below one in twenty million of having even one extra
positive fixed point, wherever that fixed point might be. This
samples **iteration numbers**. There is no sampling of starting
values. If a cycle of period p exists, it alone contributes
density $1/p$, which can be much smaller than the bound.

We also get a sub-square-root count of **distinct least periods**
up to P. Using the proposed interval occupation bound and an
external logarithm estimate, this count is
$O(P^{0.49168})$. Counting distinct reduced odd-step fractions
instead gives $O(P^{0.48364})$ without the logarithm estimate.
Section 4 gives weaker versions and a bound with cycles counted
separately. None of these estimates assumes a bound on cycle height
in terms of its period.

## 1. Charge per reduced direction

Let C range over positive cycles other than the usual pair.
Use a full lap of least length $p_C$ with $m_C$ odd steps.
Write

$$
 a=\log_3 2,\quad
 b_C=p_C a-m_C
 = \frac{1}{\log 3}\sum_{x\in C,\ x\text{ odd}}
                         \log(1+1/(3x))>0.
$$

This is just the product identity on the lap, with natural
logarithms on the right. Under the two inputs to (1),

$$
 \sum_C b_C < B=0.012,\qquad
 0<a-m_C/p_C\le\frac{m_C/p_C}{3\cdot 2^{71}\log 3}
       < d=82\cdot10^{-24}.                                          \tag{2}
$$

Indeed the total natural logarithmic correction for all extra cycles
is below $0.012724$, and $a<0.631$, $\log 3>1.09$.
The high-floor computation in the linked note is used here. The
separate finite delay record used elsewhere in that note is unnecessary.

Retain each distinct fraction $r=m_C/p_C$ once, reducing it to
$u_r/q_r$. Put $e_r=q_r a-u_r$. A cycle realizing r pays at
least $e_r$, so $\sum_r e_r<B$. All its fixed-point times are
multiples of $q_r$. Replacing $p_C$ by $q_r$ here lets **one**
divisibility test cover all cycles on this direction, even if their
periods and heights are unrelated.

For the first possible denominator observe that

$$
 \frac{6586818670}{10439860591}<a-d<r<a<
 \frac{65470613321}{103768467013}.
$$

The outer fractions have determinant one. Every intermediate
fraction has denominator at least the sum $114208327604$.
[CheckCycleLengths.py](CheckCycleLengths.py) verifies the strict
bounds by exact rational enclosures. For $n=2,3$ it takes the
first 60 terms of
$\log n=2\sum_{j\ge0}z^{2j+1}/(2j+1)$, $z=(n-1)/(n+1)$,
and bounds the error using the first omitted denominator
and the geometric series of ratio $z^2$.
[CycleLengths.farey](CycleLengths.lean) proves the denominator step.

## 2. Two bounds for the same counting function

Let $A(X)=\#\{r:q_r\le X\}$. First,

$$
                       A(X)\le 1+dX^2 .                             \tag{3}
$$

Any two fractions with denominator at most X are separated by at
least $X^{-2}$. For the second estimate place a point at
$(q_r,e_r)$ for each such r. The determinant of two distinct
points is a nonzero integer, because the terms involving a cancel.
Of the points in the rectangle $(0,X]\times(0,h]$ there are
at most $1+2Xh$. In fact, order them by slope about the origin.
Each pair of consecutive radii spans a triangle of area at least
$1/2$. Their interiors are disjoint and all triangles lie in the
rectangle.

Order the errors of the $A=A(X)$ directions by increasing size.
The j-th is therefore at least $(j-1)/(2X)$. Sum them and use (2):

$$
 \frac{A(A-1)}{4X}\le B,\qquad A(X)\le1+2\sqrt{BX}.                 \tag{4}
$$

The last step appears as `count_bound` in [CycleLengths.lean](CycleLengths.lean).

## 3. A uniform bound for all initial intervals

By positivity and the lower denominator bound, for $R=2\cdot10^{14}$

$$
 \begin{aligned}
  \frac1N\#(\mathcal E\cap[1,N])
  &\le \sum_r\frac{\lfloor N/q_r\rfloor}{N}
  \le \sum_r\frac1{q_r}
  =\int_{10^{10}}^\infty\frac{A(X)}{X^2}\,dX \\
  &\le 10^{-10}+dR+4\sqrt{B/R}<\frac{1}{20\,000\,000}.
 \end{aligned}                                                     \tag{5}
$$

Use (3) up to R and (4) thereafter. The numerical comparison is
[CycleLengths.numeric](CycleLengths.lean).

The natural density of $\mathcal E$ exists. Each r has only
finitely many periods since a multiple k of the reduced pair
costs $k e_r$. For a finite set of r, the corresponding union of
multiples is periodic. Omitting other directions costs at most
the tail of the convergent sum in (5), uniformly in N.
The density is positive if and only if some extra cycle exists.
In fact the existence argument needs only $\sum_C b_C<\infty$
by (4), so it is independent of the numerical premises by §4.

## 4. Counting least periods, including repeated directions

Suppose the union of positive cycles has $O(X^\theta)$ members
up to X, with $\theta<1$. An elementary choice is $\theta=0.98$.
Indeed on $[1,2^k]$ the k-bit parity map is bijective, by lifting
one bit at a time. There are at most $2^{kH_2(0.6)}$ words with
at least $0.6k$ odd steps, by the binomial bound with binary
entropy $H_2(0.6)<0.98$. The other inputs have k-th iterate at
most $3^{0.6k}+(3/2)^k$, by the affine formula and comparison
of intercepts with the all-odd word. The k-th iterate is injective
on the union of cycles, and $0.6\log_2 3<0.98$. This proves
the claim. The proposed stronger choice $\theta=0.9366$ uses
[the two-block estimate](../occupation/DYNAMICS_TWOBLOCK.md).

For $\theta<s<1$, concavity and disjointness of distinct cycles give

$$
 \sum_C b_C^s \ll \sum_{x\text{ on a positive cycle}} x^{-s}
                                                     <\infty .      \tag{6}
$$

This also proves convergence for $s=1$. There are $O_s(h^{-s})$
cycles with $b_C>h$. If counting only different reduced directions
with $q_r\le P$, split instead according to $e_r>h$ and apply
the triangle bound for $e_r\le h$. Taking $h=P^{-1/(1+s)}$
gives $A(P)=O_s(P^{s/(1+s)})$.

For **distinct least periods** up to P with $b_C\le h$, again
group by direction and assign to each direction r the number $w_r$
of distinct period multiples present. Their largest multiple is
at least $w_r$, so

$$
                 w_r q_r\le P,\qquad w_r e_r\le h .                \tag{7}
$$

If at least two directions occur, use the same triangles for
$(w_r q_r,w_r e_r)$. Their doubled areas between consecutive
directions r and t are at least $w_r w_t$. Each weight is a
positive integer. Summing and using $w_r+w_t\le 2w_r w_t$
gives $\sum w_r\le4Ph$.

For a single direction set
$c_P=\min_{1\le q\le P} q^2(qa-\lfloor qa\rfloor)>0$.
We have $q_r^2 e_r\ge c_P$ and (7) gives
$c_P w_r^3\le P^2 h$.
[CycleLengths.alternative](CycleLengths.lean) proves the
two-case bound, with $8Ph$ in the first case by a one-dimensional
packing argument. It takes the grouped weights, (7), positivity,
the distinct fraction comparisons and the lower measure as inputs.
It uses the coordinate $4Ph\cdot Pe_r/(h q_r+P e_r)$.
The distance between any two coordinates is at least the
product of their two weights.

Now import the $n=2,\ h_0=0$ case of
[Chudnovsky, Theorem 1.1](https://arxiv.org/abs/2611.30820),
on $\log 2,\log 3$. This asserts $c_P\gg_\eta P^{-\eta}$
for every $\eta>0$ after division by $\log 3$.
The preprint reports a Lean proof. It was not replayed here.
The external estimate has exponent $2+\eta$ for the linear
form. We do not assume exponent $1+\eta$.

Combining the split and choosing
$h=P^{-2/(1+3s)}$ gives the following count of distinct least
periods, for every $\epsilon>0$:

$$
 \begin{aligned}
 \#\{p_C:p_C\le P\}
 &\ll_s h^{-s}+Ph+(P^2 h/c_P)^{1/3} \\
 &\ll_{\theta,\epsilon} P^{2\theta/(1+3\theta)+\epsilon}.
 \end{aligned}                                                     \tag{8}
$$

Here s is chosen sufficiently close to $\theta$ from above and
$\eta$ sufficiently small. With $\theta=0.9366$ the two exponents
before losses are $0.4836311\ldots$ for directions and
$0.49167935\ldots$ for periods. With $\theta=0.98$ the latter
is still below $0.498$. In particular the sum of $p^{-1/2}$
over **distinct** least periods converges.

With cycles counted separately, (6) and
$b_C\gg_\eta P^{-2-\eta}$ give only
$O_\epsilon(P^{2\theta+\epsilon})$ cycles through period P.
In this last estimate and in (8), the constants are ineffective.
The numerical result (1) uses neither the logarithm theorem nor
the stronger occupation exponent.

## 5. What the test misses

Averaging over iterates can lose every trace of a very long cycle
unless the upper bound tends to zero. Equation (1) gives a fixed
positive constant. No part of this argument addresses orbits with
no repetitions. All counting and analytic steps outside the named
Lean results and the exact rational checker are written arguments.
