# A relative law at a logarithmic number of standard deviations

**PROPOSED written result.** This note extends the comparison
of [EARLIER](../local/EARLIER.md) to a smaller tail, allows
a prescribed progression, and gives a phase-free reciprocal
version. It uses [PROGRESSIONS](../local/PROGRESSIONS.md)
and the underlying [TRIANGLES](../local/TRIANGLES.md)
estimate with [EARLIER](../local/EARLIER.md),
[SAMPLING](../local/SAMPLING.md) and their component
identities. An optional strengthening uses PR 233 below.
The required bias estimate to settle Collatz is open.

## 1. Tests

Write $T(2x)=x$, $T(2x+1)=3x+2$, and use natural logs. Put
$$
 L=\log3,\qquad a=L/2,\qquad \nu=\log2-a,\qquad
 X=\exp(\nu n+a s\sqrt n),\qquad R=\Phi(-s),
$$
where $\Phi$ is the standard normal distribution function.
Take $n\to\infty$. For some absolute $c,\delta>0$ we allow
$$
  1+\log M\le\delta n,\qquad
       0\le s\le c\sqrt{(\log n)\log(n/(1+\log M))}.              \tag{1}
$$
For $M=1$ this permits $s=c\log n$, so
$R\sim e^{-c^2(\log n)^2/2}/(c\sqrt{2\pi}\log n)$.
With the additional input of
[PR 233, OVERHANG (1)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/OVERHANG.md),
one can instead take
$$
           \log M\le n^{1-\eta},\qquad
                    0\le s\le C\log n                            \tag{2}
$$
for **any** fixed $0<\eta<1$ and $C>0$.

Take any residue class modulo M. Write $M=2^h D$ with D odd.
All integers in this class share the first h departure
parities, say with q odd. Put $Y=X2^h3^{-q}$. From inputs
in this class sample by either rule

* A, reciprocal weights $1/x$ on $Y/3<x\le Y$,
* B, equal weights on $1\le x\le Y$,

normalized to probability. At date $n+h$ let $P_A,P_B$ be
the probabilities of an odd state. Let $d_E$ be the logarithmic
density of positive starts that never visit one, and put
$\rho=\log 2/\log(10/3)>1/2$. Then uniformly in these choices
$$
 \boxed{\begin{split}
  (\rho-1/2)d_E&\le\liminf\frac{P_A-1/2}{R}
                 \le\limsup\frac{P_A-1/2}{R}\le d_E/2,\\
      d_E^{21}&\ll\liminf\frac{P_B-1/2}{R}
                 \le\limsup\frac{P_B-1/2}{R}\le d_E/2 .
 \end{split}}                                                     \tag{3}
$$
The further lower terms in [GAP](../local/GAP.md) hold in
the second line too, with its optional exponent under its
extra hypothesis. Since every failure has $d_E>0$ by
[CURRENT §3](../harmonic/CURRENT.md), it suffices to prove
$P_A\le1/2+o(R)$ or $P_B\le1/2+o(R)$ on **any** sequence
allowed here. The ordinary limits $P_A,P_B\to1/2$ when
$s\to\infty$ follow from (3) regardless of convergence.

## 2. Law and precision of the arithmetic input

The full modular and history law [EARLIER (2)](../local/EARLIER.md)
holds for B with its $n,X,s,R$ as above and with
$F_{n+h}$ in place of $F_n$ on the left. Its terminal modulus
is independent of the population modulus M here. The same
holds for A with **every** $h_C$ in that formula replaced by 1.
Thus for A, with $l+\log M_{\rm end}=o(\sqrt n/(1+s))$,
$u=\lceil 2l+2n^{1/8}\rceil$ and $|F|\le1$ on the last l
departure bits and terminal residue modulo $M_{\rm end}$,
$$
 \mathbb E_A F_{n+h}=(1-R)\omega_{M_{\rm end},l}(F)
        +\sum_C d_C\sum_{u\le j<n}K(j)F_j(m_C)+o(R),\qquad
 K(j)=\frac{\nu}{a\sqrt n}\phi\left(s+\frac{\nu j}{a\sqrt n}\right). \tag{4}
$$
Here $\phi$ is the normal density, C ranges over all components
of paths that meet, $d_C,m_C$ are their logarithmic densities
and minima, and $\omega$ uses the reversed independent fair
bits of EARLIER §1. For the full integer instead of a residue,
the initial terms are respectively $A^0,B^0$ of SAMPLING §2.
All errors are uniform over tests, i.e. in counting sum norm.

For (1) we will use
$$
 \sup_{|G|\le1}\left|\sum_{x\in I}
      (3\mathbf1_{x\equiv2\ (3)}-1)G(T^t x)\right|
       \ll H\exp(-b(\log\log H)^2)                                 \tag{5}
$$
on intervals I of H consecutive positive integers at
$t\ge\lfloor(\log_2 H)/4\rfloor$, for some absolute $b>0$
and large H. This follows from PROGRESSIONS (1) with modulus
three by allowing for the residue count rounding. We need
also its full estimate for a single odd class with $M$ there
replaced by $3^qD$ and $H$ of order $X$ or at least
$X^{1/3}$. Its sum-norm error is
$$
            \ll\exp[-b'(\log n)\log(n/(1+\log M))]               \tag{6}
$$
for an absolute $b'>0$ since $\log(3^qD)\ll\log M$ and
$\log X\sim\nu n$, after shrinking $\delta$.

Under the optional input in (2), use (5) with any fixed b
and (6) with $\exp(-b'(\log n)^2)$ for any fixed $b'>0$.
Indeed for m geometric gaps and any odd $M'$ with
$\log M'\le m^{1-\eta/2}$, OVERHANG (1) at real frequency
zero gives summed error $O_{A,\eta}(e^{-A(\log m)^2})$
for any A after keeping only the total as mark. Its
comparison uses uniform lifts from $\lfloor m/2\rfloor$
trits to modulus $3^m M'$. Projecting to m trits and then
lifting uniformly to the same modulus fixes this reference
measure. By contraction and the triangle inequality the same
bound holds for comparison to uniform lifts of the actual
m-trit law. This replaces PROGRESSIONS (4) there. Its §4
uses $m\asymp\log H$ and loses only a bounded factor and
an error exponentially small in $\log H$. The displayed
restriction holds at $M'=3$ and also at $M'=3^qD$ in (6).
This proves the asserted input bounds in the optional case.

For B, [PREFIX §1](../local/PREFIX.md) now permits discarding
the prescribed progression with its first h bits, changing
the population to the whole interval through X and the date
to n with error $o(R)$. More precisely, apply (6) after the
affine map for those h bits, retaining the endpoint at
date $n-l$. The omitted endpoint shift costs
$O((M+3^h)/Y)=O(e^{-c_0 n})$ for small enough $\delta$
as in PREFIX. For A apply the same comparison to every
terminal subinterval of $(Y/3,Y]$ with length $\ge Y^{1/2}$.
Its length after affine rescaling is at least $X^{1/3}$
for small $\delta$ and the boundary cost as a fraction of
the whole population remains exponentially small. For
shorter intervals use their exponentially small total
proportions in both populations. Thus the resulting
unnormalized cumulative sums on corresponding intervals,
divided by $Y/M$ and X respectively, differ by at most
the error (6) plus an exponentially small term. The
count rounding costs $O(M/Y+1/X)$. Partial summation with
the common weight $Y/x$ on the original interval, or
$X/y$ in the rescaled one, costs a bounded factor. This
proves the reduction for A also, since the normalizing
mass tends to L. All the date conditions of PROGRESSIONS
hold since $n-l\sim n$ and $\log X\sim\nu n$.
In (1) take $c^2/2<b'$ with a strict margin to have
(6) equal to $o(R)$ by the normal tail estimate
$R\asymp e^{-s^2/2}/(1+s)$. In (2) take $b'>C^2/2$.

## 3. Transport on complete intervals

Now $M=1$ for the population modulus. We detail the changes
to EARLIER §§2–4 because a bound smaller than every
inverse polynomial need not be $o(R)$. Use the expansion
[SAMPLING (4)](../local/SAMPLING.md) for each sampling rule.
Throughout $s\le C\log n$. On octaves of index $i\le n^{1/4}$,
the kernel bounds EARLIER (3) still hold. For A replace its B
phase function by 1.

Indeed in that proof use the cutoff $d\le A(\log n)^2$ in
the geometric sum for B, with $A\log 3>C^2/2+1$.
For A only $d=0$ occurs with coefficient $1/L$. For
$j>n^{11/20}$ the same $O(e^{-c_1 n^{1/10}})$ estimate
suffices. Below it the standardized binomial argument still
has magnitude $O(n^{1/20})$ and rounding error $O(n^{-1/4})$
as in EARLIER. Relative Stirling errors are $o(1)$ uniformly,
and $\sum_{u\le j<n}K(j)=R+o(R)$ by integration with maximum
$O((1+s)R/\sqrt n)$.

For the signed forcing tail $x\ge2^I$, split at octave
$n^{1/4}$. On the lower octaves follow SAMPLING §4 with
the kernel variation sum $O(R)$ just proved, giving
$O_A(R I^{-A})$ for any A. On the upper octaves use
SAMPLING (5) with its bound $O(1)$. The edge and reciprocal
errors cost $O(2^{-n^{1/4}})$ in total up to a constant.
For the trit term at each date j and octave i, put
$r=\min(i,j-l)$. Apply (5) here on consecutive pieces of
$2^{\lfloor r/2\rfloor}$ integers and bound an incomplete
piece trivially. Every prefix of that octave has trit sum
divided by $2^i$ bounded by
$$
                 O\left(e^{-b_0(\log r)^2}\right)               \tag{7}
$$
for some $b_0>0$, by (5), since $F_j$ is a function of
$T^{j-l}$ and the incomplete piece costs $O(2^{-i/2})$.
In the optional case $b_0$ can be arbitrarily large.
On the lower octaves this argument suffices for the preceding
$O_A(R I^{-A})$ bound as well, using $r\ge\min(i,n^{1/8})$.
On the upper octaves $r\ge n^{1/8}$, so partial summation
and the $O(n)$ octaves give total cost
$O(n e^{-(b_0/64)(\log n)^2})$. Choose $c^2/2<b_0/64$ in
(1), or $b_0/64>C^2/2$ in (2), to make this $o(R)$.
In particular the relative forcing tail of EARLIER (4)
is available for both sampling rules.

On fixed octaves the proof in EARLIER §3 now works unchanged
for B. For A use directly that shifting the weights $K/R$
by a fixed number of dates costs $o(1)$ in sum norm, and
$u-l\to\infty$. Hence the tests at any fixed starts in
one component agree in weighted mean up to $o(1)$ after
matching their paths. The grouped coefficients are
$\nu d_C$ in sum norm by [TERMINALS §5](../local/TERMINALS.md)
as I grows. The constant phase of A and the preceding
tail bound give the second term of (4). This proves both
full-integer laws.

For a modular test use the period means in EARLIER §4.
The sum of successive differences for dates $j\ge u$
is bounded by $\sum_{j\ge u}O(e^{-b_0(\log(j-l))^2})$
by (5), reducing $b_0$ if needed. This is $o(R)$ with the
same strict margin above. To avoid boundary errors, average
on a common multiple of the periods divisible also by
$2^{j-l}$ and use pieces of exactly that length.
In the binomial initial term use the cutoff
$$
               Z=e^{A(\log n)^2}2^u M_{\rm end},
                 \qquad A>C^2/2+1 ,
$$
in place of $n^A2^u M_{\rm end}$ in EARLIER. The two
standardized thresholds still differ from $-s$ by
$o(1/(1+s))$ since $u+\log M_{\rm end}=o(\sqrt n/(1+s))$.
The relative normal tail estimates there follow without
further changes. Above Z, averaging on the Y interval of
EARLIER §4 incurs $O(e^{-A(\log n)^2})$ by complete periods,
also for A by partial summation. This proves the initial
term in (4) and its B counterpart. Rounding X and the
reciprocal normalization cost $O(1/X)$.

Finally take the terminal parity as test. The initial
probability is $1/2$. On the standard pair the decreasing
weights $K/R$ give $1/2+o(1)$. On every other component
the first t departures from $m_C$ contain at least
$\rho t$ odd ones because the state never falls below
$m_C\ge3$ and an odd step multiplies it by at most $5/3$.
The weight before u is negligible, so partial summation gives
at least $\rho-o(1)$ on each such component in A. This proves
its part of (3). For B apply EARLIER §1 and GAP with the
same decreasing normalized weights and phase formula.
