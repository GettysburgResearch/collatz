# A mandatory jump in the derivative of a moment exponent

**Explore · PROPOSED.** This is a first-order transition criterion.
The first family below is finite and tests all positive failures.
The second gives an exact dichotomy for escape, independent of
what cycles exist. A failure forces many complex zeros of the
corresponding moment sums near one positive real exponent.
[Pinching](Pinching.md) gives the zero counts. No upper regularity
at the critical exponent is proved.

Use $T(2u)=u,T(2u+1)=3u+2$ on positive integers. Define
$$
  \lambda=\log_3 2,\qquad \kappa=1-H_2(\lambda)=0.050044\ldots,
$$
where $H_2$ is binary entropy in bits. We give elementary
arguments. Compare the record-cone methods of
[PR 237, Floor][floor] on moments of ordinary minima, and
[PR 224, Ordinary Hardy][hardy] on powers of the survival
product. See also [PR 224, Thermal Pressure][thermal] for
the component-wise abscissa dual to (P2) and
[Conductors](Conductors.md) for an application to its
critical laws. These sources give stronger arithmetic
inputs in several estimates.

## 1. Three choices of weight

Let $L\ge1$ be integral and $X=2^L$. Use **one** of the
following positive weights on $1\le x\le X$.

1. **Finite.** Measure the minimum through $L^2$ steps relative
   to the launch, with 1 subtracted before scaling,
   $$
         w_L(x)=1+\frac Xx\min_{0\le j\le L^2}(T^j x-1).
                                                                  \tag{P1}
   $$
2. **Escape.** Use the reciprocal of the total log correction,
   $$
       u(x)=\sum_{j\ge0\, :\,T^jx\text{ odd}}
                    \log(1+1/(3T^j x)),\qquad w_L(x)=1+1/u(x).
                                                                  \tag{P2}
   $$
   Here $1/\infty=0$. The weight is the decreasing limit after
   truncating the sum once the first odd step is included.
3. **Unbounded minima.** Take $w_L(x)=\min_{j\ge0} T^j x$.

In each family put
$$
     Z_L(s)=\sum_{x\le 2^L} w_L(x)^s,\qquad
     P(a)=\limsup_{L\to\infty}\frac{\log Z_L(a)}{L\log 2}
                                      \quad (a\ge0).             \tag{P3}
$$
The real logarithm of the positive weight defines the complex
power. The exponents P are convex, nondecreasing, 1-Lipschitz,
and equal 1 on $[0,\kappa]$.

**Claim.** Each of the following hypotheses forces a point
$a_*\in[\kappa,1]$ at which
$$
 P(a_*)=1,\qquad P'_-(a_*)=0,\qquad
         P'_+(a_*)\ge\kappa/a_* .                                \tag{P4}
$$

| Family | Sufficient hypothesis for (P4) |
|---|---|
| (P1) | Any failure to hit 1 |
| (P2) | Any trajectory tending to infinity |
| Unbounded minima | Any escape or infinitely many distinct positive cycles |

For the last two families the respective hypothesis is also
**necessary**. For (P1) even a uniform bound on a second moment
under certain changes of weights would prove ordinary Collatz,
as explained in §5. We make no converse claim there. Very late
successful arrivals have not been excluded as a source of a
transition for the finite family.

## 2. A short descent loses an exponential factor

Write $p=P(a)$. All weights are between 1 and $C X$.
In (P2) use the first odd state $y\le x$ and
$u(x)\ge\log(1+1/(3y))\ge1/(3y+1)$. Thus finite-volume
convexity by Hölder passes to the limsup, as do monotonicity
and the Lipschitz bound with limiting constant one. In particular
$1\le P(a)\le1+a$. Both weights independent of L are
nondecreasing under T.

Assume $p>1$ and, for (P1) only, $p>a$. We will prove for
**every** $b>a$ that
$$
      P(b)\ \ge\ 1-\kappa+\frac ba\,(p-1+\kappa).               \tag{P5}
$$
This calculation is the key. It bounds the slope by using the
size of the set carrying the excess moment, even when p is
arbitrarily close to 1.

Fix $0<\eta<\kappa$ and a sufficiently small fixed $d>0$ to
be chosen in §3. Write $L'=\lfloor(1-d)L\rfloor$ and
$Y=2^{L'}$. Take $0<c<d$ so small that $ac<d(p-1)/2$.
First discard all $x\le X^{1-c}$. For weights independent of
L, the sum of their a-powers is at most
$X^{(1-c)p+o(1)}$. For (P1), on $2^{j-1}<x\le2^j$ one has
$w_L(x)\le2^{L-j} w_j(x)$, since the minimum at the later
horizon cannot be larger. Summing these bounds gives
$X^{a+(1-c)(p-a)+o(1)}$, including the harmless term at 1.
In both uses of the limsup, for any fixed error in the exponent
one has the upper bound for every sufficiently large index.
The bounded initial indices can be included with a constant.

Among the remaining starts consider the first $h\le L$ with
$y=T^h x\le Y$. Then $Y/2<y\le Y$. For each pair of h and
grade $q=Q_h(x)$ the number of preimages of this y under
consideration is $O(LX/Y)$. Indeed multiplying the step
factors gives
$$
        x=\frac{2^h y}{3^q}\exp(-R),\qquad
                           0\le R\le L/(3Y).
$$
If the interval contains an allowed x, its upper end is at
most $X\exp(L/(3Y))$. Thus its length is $O(LX/Y)$, and
the integer count has the same bound. This uses the first
crossing. Counting all dates and grades costs at most another
$O(L^2)$.

We have $w_L(x)\le X^c w_{L'}(y)$. For (P1), use
$h+(L')^2\le L^2$ for large L and
$(X/x)/(Y/y)\le X^c$. For the other weights monotonicity
along the path suffices. The sum on these starts is therefore
at most
$$
      O(L^3)\frac XY X^{ac} Z_{L'}(a)
                       \le X^{p-d(p-1)+ac+o(1)} .
$$
Both discarded sets have a fixed exponential loss in L
compared with $X^p$.

## 3. A small carrier for the remaining moment

For x remaining above Y through date L,
$$
     Q_L(x)\ge \frac{L'\log2}{\log(3+1/Y)} .
$$
Indeed $Y<T^L x\le(3+1/Y)^{Q_L(x)}x/2^L$.
The count distribution on the whole period $1\le x\le2^L$
is binomial by the parity bijection recalled in
[Normal §1](Normal.md). Since $\lambda>1/2$, take d so small
that $1-H_2((1-d)\lambda)>\eta$ and $(1-d)\lambda>1/2$.
The binomial bound puts at most $X^{1-\eta}$ starts in
this remaining set for all large L.

Along a sequence attaining p these starts carry
$X^{p+o(1)}$ in the a-moment. In particular
$p\le1-\eta+a$. Hölder also gives
$$
     p\le(1-\eta)(1-a/b)+(a/b)P(b).
$$
Increase $\eta$ to $\kappa$ to obtain (P5). This proves
$P(a)=1$ for $0\le a\le\kappa$, since $p>1$ there would
automatically give $p>a$ as well.

The exact same implication permits a stronger numerical
constant on a source-qualified basis. If
[PR 237, Floor (3)][floor] is used with its stated inputs, use
$170L$ for the short crossing horizon in §2. For every
$j\le170L$ a remaining start satisfies
$Q_j(x)\ge\lambda j-O(d L+1)$ by the preceding argument.
Take d small enough for that source's barrier. This permits
$0.08873$ in place of $\kappa$ in (P4)–(P5) and the flat
initial interval, independently of the packing argument below.
Using instead the parameters of [PR 237, Layer][layer]
with its inputs and finite certificate gives $0.08947$
by the same argument with $300L$ in place of $170L$.

## 4. Why the transition must occur by exponent one

For (P1) a fixed failure v has $w_L(v)\ge X/v$ once present,
hence $P(a)\ge a$. For unbounded minima, there are arbitrarily
large y with $y=\min_{j\ge0}T^j y$ if there is an escaping
path or an infinite family of disjoint cycles. Take tail minima
on the path, or least cycle points. Use $X\in[y,2y)$ along
a subsequence to obtain $P(a)\ge a$ again.

For (P2) we give a separate calculation. On any cycle u is
infinite, since at least one odd state recurs. The same holds
for a path entering a cycle. Every path without a repeat tends
to infinity, and on each such path we have the uniform tail
bound
$$
          \sum_{j:\ T^j x>X}1/T^j x \ll X^{-1/40}.               \tag{P6}
$$
To see this, in $[2^l,2^{l+1})$ the number of states with
$Q_l>3l/5$ is at most $2^{H_2(3/5)l}$ by the binomial tail.
The others have distinct l-step images of size at most
$2\cdot 3^{3l/5}+(3/2)^l$, by the affine formula and by
bounding every remaining multiplier of an intercept term
by $3/2$. Both exponents $H_2(3/5)$ and $(3/5)\log_2 3$
are less than $39/40$. Divide by $2^l$ and sum the octaves.
This also proves finiteness of u on an escape.

Fix one escaping orbit $y_i=T^i x$ and put $u_i=u(y_i)$.
These positive numbers tend to zero. Their drops
$u_i-u_{i+1}$ are at most $1/(3y_i)$, and
$u_{i+1}\ge1/(3y_{i+1}+1)$. Since $y_{i+1}\le2y_i$ and
$y_i\ge3$, the ratios $u_i/u_{i+1}$ are at most four.
Choose $C\ge1$ bounding the implied constant in (P6).
For large X set $s=C X^{-1/40}$ and take the first i
with $u_i\le 8s$. Then $u_i>2s$. Telescoping the drops
after i and discarding all $y_j>X$ leaves at least s in
the sum of drops at $y_j\le X$. On these dates
$w_L(y_j)\ge1/(8s)$. By distinctness this proves
$$
       \sum_{y\le X}\frac{w_L(y)^a}{y}
                   \gg_a s^{1-a} \gg_a X^{(a-1)/40}
                   \qquad (a>1).
$$
An octave summation of the upper bound from (P3) is
$X^{P(a)-1+o(1)}$ for this sum, using independence of the
weight from L. Hence $P(a)\ge1+(a-1)/40$ for $a>1$.

In all three cases the right endpoint $a_*$ of the interval
where P is one now lies in $[\kappa,1]$. For $a_*<1$, take
$a\downarrow a_*$ in (P5). The same works at 1 for the two
weights independent of L. For (P1) at 1 use $P(a)\ge a$
directly. This proves (P4). Without escape, (P2) gives
$w_L=1$ everywhere. With neither escape nor infinitely many
cycles, all the ordinary minima are bounded by the largest
among finitely many cycle minima. This proves the necessity
statements.

## 5. The missing variance bound

At real a let $\mathbb P_{L,a}$ weight each x by
$w_L(x)^a/Z_L(a)$ and set
$$
              V_L(a)=\frac{\operatorname{Var}_{L,a}(\log w_L)}
                                      {L\log2}.
$$
This is exactly the second derivative of the normalized finite
log sum in (P3). Under any of the hypotheses of §1, for every
open interval I containing $a_*$,
$$
    \limsup_L\int_I V_L(a)\,da\ge\kappa/a_*,
    \qquad \limsup_L\int_I V_L(a)^q\,da=\infty
                                                      \quad(q>1). \tag{P7}
$$
Indeed choose $b>a_*$ in I and take a subsequence attaining
$P(b)$. The finite first derivative at b is at least the chord
slope from $a_*$ to b. The derivative at $a_*$ might be nonzero,
so instead use a fixed point strictly to its left inside
$I\cap(0,a_*)$, where the derivative tends to zero by
convexity and the flat limiting values nearby. This proves
the first bound. Apply Hölder on arbitrarily short such
neighborhoods for the second.

In particular uniform integrability of $V_L$ near $[\kappa,1]$
for (P1) would settle ordinary Collatz. The elementary bound
$\int_0^2 V_L(a)\,da\le1+O(1/L)$ only bounds the total mass.
It permits concentration at a single real exponent. Replacing
the log by a limsup before differentiating would miss this issue.

[floor]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md
[hardy]: https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md
[layer]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/LAYER.md
[thermal]: https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/THERMAL_PRESSURE_AND_SPINE_SPEED.md
