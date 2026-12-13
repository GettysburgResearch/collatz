# The ordinary correction law down to a diverging number of lattice spacings

**PROPOSED written theorem.** Sample ordinary positive integers of size
$X$. Record the first cyclic site or the escaping component, together
with the product of the real corrections up to that site or on the
whole escaping path. Their joint distribution converges against tests
on the product at resolution $M/X$ for **every** $M\to\infty$.
With a smooth size weight the error is smaller than every fixed inverse
power of $\log M$. The test may vary independently for each label.
The law need not have a Lebesgue density.

The argument uses the single trit bound
[PR 237, TAO (1)](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md),
with its input [Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
and the classical finite irrationality measure for $\log 2/\log 3$,
for instance by [Matveev](https://doi.org/10.1070/IM2000v064n06ABEH000314).
Compare the reciprocal correction laws in
[PR 237, MOMENTS](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/renewal/MOMENTS.md)
and the signed source in
[PR 231, RECORD_CONES (8)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
We take a signed difference directly at the real coordinate
$\log(x/U)$, which is known exactly from a short joint endpoint.
This avoids a sum over possible times, grades or roots.

## 1. Statement

Use $T(2v)=v$, $T(2v+1)=3v+2$ and natural logs. Count odd
departures through $r$ steps by $q_r$. Fix a set $P$ of positive
integers satisfying
$$
              \#(P\cap[1,Y])\le C Y^{1-\eta}\qquad(Y\ge1)
                                                               \tag{1}
$$
for some fixed $C\ge1$, $0<\eta<1$. For a starting integer $x$,
stop on its first visit to $P$, allowing time zero. Include all
such starts. Also include starts that avoid $P$ and escape to
infinity. Denote the resulting domain by $A$. The label $d(x)$
is the site of the first visit in the first case, and in the second
case the component determined by eventual intersection of forward
trajectories. Use disjoint labels for the two cases. Define
$$
 U(x)=\prod_{\substack{0\le i<\tau(x)\\T^ix\ {\rm odd}}}
            \frac{3T^ix}{3T^ix+1},\qquad
 \ell(x)=\log(x/U(x)),
$$
where $\tau$ is the stopping date, infinite on included escaping
paths. We have $c_*\le U(x)\le1$ for an absolute $c_*>0$.

**Theorem.** There is a positive measure $\sigma$ of mass at most
one on the countable discrete labels times $[c_*,1]$. For every
$W\in C_c^\infty((0,\infty))$, $B>0$, $1\le M\le X$, and every
complex test with
$$
             |g|\le1,\qquad \sup_d {\rm Lip}_u\,g(d,u)\le X/M
$$
we have
$$
 \boxed{\displaystyle
 \frac1X\sum_{x\in A} W(x/X)g(d(x),U(x))
   = \left(\int_0^\infty W(v)\,dv\right)\sigma(g)
         +O_{B,W,C,\eta}\big((1+\log M)^{-B}\big).}             \tag{2}
$$
This is simultaneous over all $P$ in (1), with their corresponding
laws. On replacing $W$ by the indicator of a fixed bounded interval
in $[0,\infty)$, the error is $o(1)$ as $M\to\infty$ uniformly in
these choices. Taking fixed Lipschitz tests and averaging the
ordinary counts by partial summation identifies $\sigma$ with the
limit using weight $1/(x\log X)$ on $x\le X$. On a nonperiodic
target or an escaping component this is the normalization in
MOMENTS divided by $\nu=\log2-\tfrac12\log3$.

Taking $P$ to be all periodic sites gives all ordinary starts and
a probability measure. One may instead use a single representative
per cycle, or an individual target without making any assumption
on its orbit. In the last case discard the labels other than that
target by the test. For example (2) includes joint Fourier tests
at any frequencies $|\xi_d|\le X/M$ in the product coordinate.
It also compares the laws convolved on that coordinate with a
fixed smooth compactly supported probability kernel dilated to
scale $M/X$, in total variation summed over labels, by duality.

## 2. Two elementary bounds

For completeness, either the set of all periodic sites or the
sites on any one finite simple segment have $O(Y^{1-\eta_0})$
members up to $Y$ for some absolute $\eta_0>0$. Take
$m=\lfloor\log_2 Y\rfloor$. On a finite segment discard the final
$m$ sites. Among sites up to $Y$, the number with
$q_m>.60m$ is $O(Y^{H_2(.60)})$ by the binary parity bijection
and the binomial tail, where $H_2$ is binary entropy in bits.
The others have
$$
       T^m x\le Y(3^{.60}/2)^m+(3/2)^m<Y/2
$$
for all sufficiently large $Y$, by the affine expansion. The
common shift is injective on the retained segment, and also on
the union of all cycles. Take the supremum over these choices
and iterate at $Y/2,Y/4,\ldots$ to get the bound. The reciprocal
sum on a simple path is therefore uniformly bounded by octave
summation. Up to the stopping date each included path is simple,
so $\log(1+1/(3v))\le 1/(3v)$ proves the lower bound on $U$.

Outside $P$ we have $x\in A$ if and only if $Tx\in A$, and
$d(x)=d(Tx)$ for included starts. Write
$$
           a=\log 2,\qquad b=\log 3,\qquad c=a-b<0 .
$$
The one-step formula for the product gives, for $0\le r\le\tau(x)$,
$$
       \ell(x)=\ell(T^rx)+ar-bq_r(x),\qquad d(x)=d(T^rx).
                                                               \tag{3}
$$
In particular the real logarithm on the right uses only the joint
endpoint $(q_r,T^r x)$. Within a short interval in $x$ we can then
use $U(x)=x\exp(-\ell(x))$.

## 3. A signed difference on unit strips

Consider measures on $(s,d,u)$ with
$$
 V=\sum_{x\in A}\frac1x\delta_{(\ell(x),d(x),U(x))},\qquad
 p=\tfrac12(\delta_a+\delta_c),\qquad S=V-p*V ,
$$
where convolution translates only $s$. These measures have
uniformly bounded total variation on any strip of width one,
since $c_*e^s\le x\le e^s$ on $V$. Also $S$ is supported on
$s\ge c$. For $j\ge1$, $0\le h\le j$, and any test $F$ supported
in $j\le s<j+1$ with $|F|\le1$, we claim
$$
 \boxed{\displaystyle
   \sup_{s,d}{\rm Lip}_u\,F(s,d,u)\le e^{j-h}
       \quad\Longrightarrow\quad
   |S(F)|\ll_{B,C,\eta}(1+h)^{-B}
          \quad\text{for every } B>0 .}                         \tag{4}
$$
No regularity in $s$ or $d$ is used.

Write the first term $V(F)$ by predecessors of $y\in A$.
For $x=2y$ the weight is $1/(2y)$ and the mark is unchanged.
For $x=(2y-1)/3$ require $y\equiv2\bmod3$. The weight is
$3/(2y-1)$, the product becomes $(1-1/(2y))U(y)$, and the
shift of $\ell$ is exactly $c$. A predecessor in $P$ is an
exception. Its actual contribution and any spurious contribution
from these formulas total $O_{C,\eta}(e^{-\eta j})$ by (1), since
either contribution requires $x\asymp e^j$. In the other odd
terms replace the weight and product by $3/(2y)$ and $U(y)$.
The summed error is $O(e^{-j}+e^{-h})$ by strip mass and the
Lipschitz bound. Subtracting $p*V$ leaves
$$
       \frac12\sum_{y\in A}\frac{D(y)}{y}\,
                   F(\ell(y)+c,d(y),U(y)),\qquad
       D(y)=3\mathbf1_{y\equiv2\bmod3}-1.                         \tag{5}
$$

Restrict $y$ to an enclosing interval $[c_1e^j,c_2e^j]$ with
fixed positive endpoints after rescaling. Choose a sufficiently
small $\epsilon>0$ depending only on $\eta$ and put
$N=\lfloor e^{\epsilon h}\rfloor$,
$r=\lfloor(\log_2 N)/4\rfloor$. Partition into intervals of $N$
integers and a last shorter piece. The last piece costs
$O(e^{\epsilon h-j})$, and bounded $h$ is harmless. Discard
temporarily all $y$ that hit $P$ before step $r$. The number of
such $y$ is at most
$$
   \sum_{0\le i<r} 2^i C\big(C_1 e^j(3/2)^i\big)^{1-\eta}
             \ll_{C,\eta}e^{(1-\eta/2)j} .
$$
Indeed $T^i y+1\le(3/2)^i(y+1)$ and each step has at most two
preimages. The displayed inequality follows by taking $\epsilon$
small and using $h\le j$.

On a full interval with left endpoint $y_0$, replace $1/y$ by
$1/y_0$. Away from discarded starts, membership in $A$ is now
tested on $T^r y$. By (3) both $\ell$ and $d$ are read from the
joint endpoint. Replace $U(y)$ by $y_0e^{-\ell(y)}$, clipped to
$[c_*,1]$. The total replacement cost over all intervals is
$O(N e^{-j}+N e^{-h})$. Use this joint-endpoint test on the
whole interval, including the discarded positions, whose
original and replacement weights cost $O_{C,\eta}(e^{-\eta j/2})$.
Equation (1) of TAO gives, for each full interval $I$,
$$
  \sup_{|f|\le1}\left|\sum_{y\in I}D(y)f(q_r(y),T^ry)\right|
                    \ll_B N(1+\log N)^{-B}.
$$
Multiplication by $1/y_0$ and summation prove (4).

## 4. A smooth renewal estimate with two real steps

For $K\in C_c^\infty(\mathbb R)$ put
$$
    G(t)=\sum_{n\ge0}\int K(t+v)\,dp^{*n}(v),\qquad
    k=\int K,\qquad \nu=(a+c)/2>0 .
$$
For every $B>0$ we use
$$
        G(t)=\frac{k}{\nu}\mathbf1_{t<0}
                +O_{K,B}((1+|t|)^{-B}),\qquad
        \|G'\|_\infty\ll_K1.                                    \tag{6}
$$
Here is a proof to specify the small-divisor input. Let
$D(s)=1-(e^{-as}+e^{-cs})/2$. For $0<\Re s<1$ we have
$|(e^{-as}+e^{-cs})/2|<1$ by strict convexity on the real line
and the equalities at 0 and 1. At zero $D'(0)=\nu$. For real
$|\xi|\ge1$ we have $|D(i\xi)|\gg(1+|\xi|)^{-C_2}$ for some
absolute $C_2$. In fact the real part controls the sum of the
squares of the distances of $a\xi,c\xi$ to $2\pi\mathbb Z$.
If both distances are small, their nearest integer multiples
give a nonzero integer linear form in $\log2,\log3$ with
coefficients $O(1+|\xi|)$ of size at most a constant times the
sum of the distances. Apply the cited linear form bound and use
irrationality on bounded compact sets away from zero.
The same polynomial lower bound holds for $D(\sigma+i\xi)$,
$0\le\sigma\le1/2$, as the real part contains the nonnegative
$D(\sigma)$ plus the same two cosine deficits with positive
coefficients bounded below.

Take a smooth $J$ equal to 1 on $(-\infty,-1]$ and 0 on
$[1,\infty)$. With transform
$\widehat K(s)=\int e^{st}K(t)\,dt$ the transform of
$G-(k/\nu)J$ for $0<\Re s<1$ is
$$
             \widehat K(s)/D(s)+(k/\nu)\widehat{J'}(s)/s .
$$
Absolute convergence on each such line follows from the same
geometric series with $|K|$. The singularity at 0 cancels since
$\widehat{J'}(0)=-1$. The polynomial bound and differentiation
show that this expression and all frequency derivatives on the
lines $0\le\Re s\le1/2$ decay faster than any power of frequency,
uniformly. Fourier inversion and passage to the boundary by
dominated convergence give a Schwartz remainder. The defining
series and its derivatives converge locally uniformly, for example
by the exponential-moment bound on any fixed line $0<\Re s<1$.
This proves (6).

## 5. Applying the strip bound

Let $L=\log X$, $H=\log M$, $K(t)=e^tW(e^t)$, so $k=\int W$.
For fixed bounded label tests Lipschitz in $u$ with a uniform
finite constant, define
$$
          \sigma(g)=\frac1\nu\sum_{j\ge-1}
                   S\big(\mathbf1_{[j,j+1)}(s)g(d,u)\big).       \tag{7}
$$
The strip series converges absolutely after grouping as written,
by (4) on sufficiently late strips. There is no claim of finite
total variation of $S$ on the entire half-line.

The left side of (2) is $V(K(s+\log u-L)g(d,u))$. It equals
$$
                     S\big(G(s+\log u-L)g(d,u)\big)              \tag{8}
$$
by the one-step identity for $G$ and the definition of $S$.
The decay at positive infinity in (6) justifies both integrals
against $V$ and $p*V$ for each $L$. Subtract $k$ times (7).
On $j\le L-H/2$ the difference multiplier $G-k/\nu$ costs
$O_{K,B}((1+(L-j)_+)^{-B-2})$ on each such strip by (6).
Their total contribution is $O_{K,B}((1+H)^{-B})$. On later
strips the product with $g$ is bounded and has Lipschitz constant
in $u$ at most $C_K e^{L-H}$, by (6) and $u\ge c_*$. Apply
(4) after dividing out a fixed constant, with $h=j-L+H$
and exponent $B+2$. Here $H/2<h\le j$. Any strips of bounded
index are harmless. Summation proves (2).

For nonnegative $g$, take $W\ge0$ of integral one and let
$X\to\infty$ first at fixed $g$. This gives positivity of (7)
and a bound by one for its mass. On each label the positive
functional extends by uniform approximation to continuous tests,
giving a measure on the compact interval. There is no loss on
summing over labels. Indeed, for $|g|\le1$ constant in $u$ the
tail of (7) beyond $j=J$ is $O_B((1+J)^{-B})$ by (4), and
only finitely many labels occur through $J$. Apply positivity
to bound every omitted label contribution. This proves the
measure assertion. Finally approximate a fixed bounded interval
from above and below in ordinary rescaled integer counts, allowing
a small initial interval at zero. The cost is at most its
Lebesgue approximation error plus $o(1)$ by $|g|\le1$. Taking
the approximation error to zero proves the sharp size statement.

## 6. Boundary of the result

The factor $M$ in (2) can grow arbitrarily slowly. The proof
uses that growth to extract cancellation from a complete interval
of ordinary integers in (5). At fixed $M$ the proof gives a
bounded error only. Even with the arbitrarily slow divergence
allowed here, (2) identifies a limiting measure with unknown
component masses. It leaves open whether all mass belongs to the
standard basin.
