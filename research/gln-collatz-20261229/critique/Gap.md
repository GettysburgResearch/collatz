# Separating first hits from the next standard lap

**Explore · PROPOSED · elementary with finite computation.**
Let $T(2u)=u$, $T(2u+1)=3u+2$ be the positive integer
shortcut. For each simple path $x_0,\ldots,x_t$ with
all vertices at least two,
$$
  \boxed{\displaystyle
   \sum_{i<t,\ x_i\ \rm odd}\log(1+1/(3x_i))<.2864<\log(4/3),
    \qquad U_t=\prod_{i<t,\ x_i\ \rm odd}\frac{3x_i}{3x_i+1}
                     >.7509>3/4 .}                              \tag{C78}
$$
The same bound holds through first arrival at 1 from above,
since the last departure is from 2. All checks used here
are included. They do not require the external delay input
of [PR 237, Ceiling][ceil]. This proves the strict separation
asked for by that approach with a somewhat smaller open gap.
It strengthens [Third](Third.md). It does not show that all
starts reach the standard cycle.

Write
$$
      L=2^{34},\qquad B=3645\cdot2^{35},\qquad
      \rho=2047/2048,\qquad K=2^{20}.
$$
The high cost from B upwards is [Adaptive (C75)](Adaptive.md).
The low part below L uses [Third §1](Third.md) and
[half.cpp](half.cpp). For the range in between we use an
induction that can replace a start by a smaller ancestor
of **any early image**, with an explicit reserve for the
cost before the merge.

## 1. Induction for intermediate heights

For a unit $x\bmod 3$ with $L\le x<B$, let $F(x)$ be the sum of
$1/(3v)$ at odd sources v up to the first hit below L,
counting only sources before that hit. We prove both existence
of the hit and
$$
                      F(x)\le K(2/L-1/x).                         \tag{C79}
$$
The certificate in §2 gives at least one of these two
alternatives for every such x.

1. A drop to a value $z\le\rho x$ in at most 1534 steps.
2. A date $0\le t\le34$ at which $Y=T^t x$ is also reached
   by a positive unit $z\le\rho x$.

In either case if there is a drop by the indicated date,
take the first such drop. Every earlier source exceeds
$\rho x$, so the cost through that date is at most
$1534/(3\rho x)$. If $z\ge L$ it is a smaller unit, and
adding the inductive bound at z suffices since
$$
              1534/(3\rho) < K(1/\rho-1).
$$
For $z<L$ the initial cost alone suffices.

Otherwise in case 2 all states through Y exceed $\rho x$.
If one falls below L before or at that date we are done.
If the path from z through Y also stays at least L,
then $F(Y)\le F(z)$ by induction at z. This comparison
only uses that the two paths have the same suffix from Y.
If the path from z through Y visits below L, take its
last such vertex w. Then $w<L$ and $Tw\ge L$, so
$w\ge(2L-1)/3$. The halving check of Third shows that w
reaches at most $w/2$ within $31\cdot18=558$ steps. Hence
Y hits below L in at most 558 more steps and
$F(Y)\le558/(3L)$. The cost of the initial segment plus
this upper is less than $K/L$. This proves (C79).

## 2. Checking drops and mergers

[descent.cpp](descent.cpp) gives the certificate. For
$x\equiv2,8\pmod9$, the predecessor $(2x-1)/3$ is a unit
smaller than $\rho x$. This is case 2 at date zero. The
other unit classes are $1,4,5,7\pmod9$.

The procedure `process` starts with these four classes. At
date t it knows one class modulo $9\cdot2^t$ with smallest
positive representative v, its grade q through t steps,
and $y=T^t v$. The general start $x=v+9\cdot2^t j$ has image
$$
                         Y=y+3^{q+2}j .
$$
This follows from the parity bijection and the affine slope.
Taking j even and odd splits into the two child classes
by using $v$ and $v+9\cdot2^t$ before the next step.

Set $A=3^q2^{-t}$ and $\epsilon=(3/2)^{34}/L$. For $x\ge L$
and $t\le34$, $Ax\le Y\le (A+\epsilon)x$ since the largest
affine intercept uses only odd bits. If $A\le1023/1024$,
the upper is below $\rho x$, giving case 1.

The inverse test uses, for $1\le i\le11$, a table on units
modulo $3^{i+1}$. Its value at Y is a total g of i legal
inverse gaps starting at Y and ending at a unit z, through
units. A single inverse gap j takes $Y$ to
$(2^jY-1)/3$ if integral and prime to three. The resulting
integer is positive and odd and maps forward in j steps
to Y. Admissibility and the next residue modulo $3^i$ are
determined by the displayed trits. The table is built by
minimizing the sum of this j and the preceding table at the
new residue, taking $1\le j\le22$ and using zero at length
zero. Existence with total at most 44 is checked. No assertion
of optimality among unrestricted gaps is required.

At nodes with $t<34$, $q\le11$ and $i\le q$, any such
table value is valid throughout the class, since $Y\equiv
y\pmod{3^{i+1}}$. When $R=3^i2^{-g}>(1025/1024)A$ we
obtain case 2 because $Rz\le Y$ and
$$
    z/x\le(A+\epsilon)/R
               <(1+\epsilon/(1023/1024))/(1025/1024)<\rho .
$$
The test occurs after the first slope deletion.
All comparisons use integral cross products.

For each class reaching $t=34$ without a deletion, `check`
visits every representative in $[L,B)$. Each image Y is
advanced in at most 100 blocks of 15 exact steps, stopping
by a drop to $\lfloor\rho x\rfloor$. This gives case 1
since $34+100\cdot15=1534$. One block uses the table
$T^{15}(2^{15}u+r)=m_r u+a_r$ for $0\le r<2^{15}$ as in
Third. Both entries fit in 24 bits since $3^{15}<2^{24}$
and $T^{15}r\le3^{15}-1$ by comparison to all odd steps.
Hence the fast path $Y<2^{55}$ works in 64 bits. Otherwise
the code uses 128 bits with an explicit size check and can
abort on unsupported size. Its target
$x-\lfloor x/2048\rfloor-\mathbf1_{2048\nmid x}$ is the
same integer as on the fast path.

For the early classes the image of the least representative
is less than $3^{q+2}+(3/2)^{34}$, with $3^{36}<2^{58}$.
Thus even both increments in the lifting loop and the
one-step numerator fit in 64 bits. The largest shifted
trit numerator in the small table is below $3^{12}2^{22}$.
The comparisons in `faster` have at most $11+54+44$ bits.
The first image for each checked start is formed by the
class progression in 128 bits, reverting to 64-bit updates
only if the value one step beyond the progression still
fits. This preliminary bound is below $2^{80}$ since the
progression has fewer than 1024 terms. The launch itself
is below $2^{47}$, so the fast target numerator also fits.

## 3. Combining the ranges

On a unit trajectory apply (C75) to the initial segment of
sources at least B. The segment is simple by hypothesis.
Then apply (C79) from the first entry below B if that
vertex is at least L. Excursions above B on this latter
part are included in (C79). On reaching below L use the
halving blocks and the low check of Third. A shorter path
stopping anywhere in any of these segments has no larger
cost. If the start is a multiple of three, only the first
odd departure can require payment before the unit calculation.
Use $1/(3L)$ if it occurs at or above L and start the unit
calculation after it. If it occurs below L one can use the
low calculation immediately. All earlier halvings cost zero.

Thus before the final range below $2^{24}$ the log correction
has upper
$$
           D=.060426+2K/L+1/(3L)+93/2097152 .
$$
Below $2^{24}$ we have the low product greater than $.7979$.
The rational checks in [check_gap.py](check_gap.py) give
$.7979e^{-D}>.750988448$ and
$.7979e^{.2864-D}>1$. This proves (C78).

In particular, every nonstandard cycle must have all
vertices at least B, since units below B reach the standard
cycle. Applying (C75) to their union sharpens the joint bound
[Slopes (C65)](Slopes.md) and hence its consequences to
$$
       \sum_{C\ \rm nonstandard}
          (p_C\log2-q_C\log3)\le .060426                         \tag{C80}
$$
where $p_C$ and $q_C$ count shortcuts and odd departures in
one period. All vertices of a positive cycle are units since
it contains an odd departure and subsequent states stay units.

## 4. Reproduction

Use GCC or a compatible compiler with unsigned 128-bit
arithmetic. The last computation is much larger than
the preceding ones. OpenMP parallelizes independent subtrees
at depth 16. The scheduling affects intermediate progress
counts but has no role in the certificate.

```sh
python3 -B check_gap.py
c++ -O3 -std=c++17 half.cpp -o half
./half
c++ -O3 -std=c++17 adaptive.cpp -o adaptive
./adaptive
c++ -O3 -std=c++17 -fopenmp descent.cpp -o descent
OMP_NUM_THREADS=4 ./descent
```

For `half` the minimum low numerator and maximum block
count must meet [Third §2](Third.md). For `adaptive` see
[Adaptive §3](Adaptive.md). Both checks are separate from
`descent`. The run of `descent` gave

```text
subtrees 6164
through 6164 subtrees, 465444452 residues, 376958290115 launches, 47 blocks
PASS
```

## 5. Two consequences for ordinary launches

Put $a=\log(4/3)$ and $I=(.2864,a)$. The test of
[PR 237, Ceiling (1)][ceil] now holds with this I using
only the included checks. For any positive odd start x,
let $t_n(x)$ be the sum of log corrections through its
first n odd departures. Then
$$
   t_n(x)\bmod a\in I\ \text{ for some } n
       \quad\Longleftrightarrow\quad
          x\text{ enters a nonstandard cycle}.
$$
At such a date the cycle has already been entered. Indeed
a simple path avoiding 1 is covered by (C78). On reaching 1
the subsequent odd departures only add a. For any other
cycle (C80) gives $0<P_C<a$. The quotient $P_C/a$ is
irrational, since a rational quotient forces $p_C=2q_C$
by independence of $\log2,\log3$, giving $P_C=q_Ca$.
Whole laps thus visit the gap infinitely often. This
argument is the same as in Ceiling.

There is also exact separation of **all** successive
standard visits by the nominal value alone. At a visit
to 1, put $r=x3^q2^{-s}$ for q odd departures over s
shortcuts. For an arbitrary positive start x, if it is
the $(j+1)$-th visit, then
$$
       .7509(3/4)^j<r\le(3/4)^j,\qquad
            j=\left\lfloor\frac{\log(1/r)}a\right\rfloor .
$$
The intervals are even disjoint after taking closures.
At a visit to 2 before any visit to 1 we have
$r>1.5018$. At a visit to 2 after 1 we have $r\le1.5$.
At every other endpoint of a simple path avoiding 1,
$r>1.5018$ by (C78). Thus a nominal value in
$(1.5,1.5018]$ at **any** shortcut date already implies a
nonstandard periodic endpoint, regardless of parity.
The narrow interval need not be hit by the geometric
progression argument alone. [Central](Central.md) uses
a wider interval with an extra parity condition for a
two-way criterion.

[ceil]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/CEILING.md
