# The quarter exponent for binary displacements

**PROPOSED.** The lower bound uses the [uniform near-quadratic
digit-change estimate in Cinna Davis's project][D]. We state the
unrefereed input precisely and use it conditionally. It in turn
uses the S-adic Subspace Theorem. The upper example uses
[Clearing](../orbit/CLEARING.md). The elementary predecessor
of the lower bound is [Hexagonal](../orbit/HEXAGONAL.md).
The binary source in this note is random. There is no individual
positive trajectory assertion.

## 1. Statement

Let X be Haar on the binary integers and $p_t(x)$ count odd
departures before t under the shortcut $T(x)=(3^u x+u)/2$,
$u=x\bmod2$. For a nonzero binary integer D write
$$
    K(D)=\lim_{t\to\infty}\mathbb E|p_t(X+D)-p_t(X)|.
$$
For $D=a/3^P$ in reduced form with ordinary nonzero integer
a and $P\ge0$ use the size
$$
             L=P+\log_2(2+|D|)
                   \asymp 1+\log_2\max(|a|,3^P).
$$
Here $|D|$ is the ordinary real size. For any fixed
$0<\epsilon<1/4$,
$$
              \boxed{K(D)\gg_\epsilon L^{1/4-\epsilon}.}       \tag{1}
$$
Outside $\mathbb Z[1/3]$ the limit is infinite. On the other hand
$$
                   \boxed{K((4/3)^j)\ll j^{1/4}\quad(j\ge1).}   \tag{2}
$$
Consequently the lower exponent is best possible up to
arbitrarily small losses on $\mathbb Z[1/3]$. The family (2)
has a growing denominator. For **ordinary integers** we get
(1) but the optimal lower exponent remains open here.

## 2. The outside input

Use distance to the nearest integer. For any $\eta>0$ and
large integer W put $M=\lceil512W/\log_2 3\rceil$. The
[specialization $b=2,c=3$ of the line estimate][D] is
$$
 \#\{(h,i):1\le h\le W,\ 0\le i<M,\
             \|m3^i/2^h\|\ge1/24\}\gg_\eta W^{2-\eta}           \tag{3}
$$
uniformly over positive odd integers m. Only m modulo $2^W$
matters. This extends (3) to odd binary integers by taking
the positive representative and interpreting the test by its
residue. It also holds with the rows shifted by any nonnegative
integer, since the corresponding initial power of three can be
absorbed into m. Both uniformities are necessary.

The source bounds side lengths of the small-residue triangles
intersecting one line. At a fixed ratio of largest to smallest
retained length, it uses a subspace theorem on a bounded number
of differences of rational approximants. The roots of those
differences may vary with the place. The height control uses
the local span and therefore tolerates a growing multiplier.
Aggregation across scales gives (3). Neither a bound just at
$m=1$ nor a qualitative density-one assertion with an unspecified
dependence on m would justify the next step.

## 3. The test after a known shared run

Use the notation of [Triangles §§3–5](../orbit/TRIANGLES.md).
At a count tie the difference d is known from the revealed
prefix, since the slopes on the unread quotient cancel.
If $d=2^H m$ with m an odd binary unit, there are exactly H
shared steps before the next departure. At their end the
difference is $3^A m$ for $A\sim\operatorname{Bin}(H,1/2)$.
The first state is still Haar independently of A, conditionally
on the original history. Reset time to zero at this end.
Count as active each step with nonzero entering count gap and
each departure from a tie. Write $J_w,U_w$ for the numbers of
departures and active steps in the first w dates from this reset.
By [Triangles (5)](../orbit/TRIANGLES.md),
$$
    \mathbb E U_w\ll\sqrt w\,\mathbb E J_w,\qquad
    \mathbb E J_w=\mathbb E|\Delta_w| .                         \tag{4}
$$
Here $\Delta_w$ is the count gap. These bounds follow from the
embedded fair walk and the tail of a single active excursion.

Put
$$
   W=\max(1,\lfloor\sqrt H/1024\rfloor),\quad
   M=\lceil512W/\log_2 3\rceil,\quad
   B=\lceil20\log_2(2+W)\rceil .
$$
For $H\to\infty$ we have $W\asymp M\asymp\sqrt H$.
For each $B<h\le W$ set $t=h-B$. Write $p_t$ for the first
arm's count since the reset. The random row $A+p_t$ has law
$\operatorname{Bin}(H+t,1/2)$. On each row of
$[\lfloor H/2\rfloor,\lfloor H/2\rfloor+M)$ its probability
is at least $c/M$ for an absolute $c>0$ by the central
binomial estimate, uniformly in t in this range. Sum (3)
over h with this lower weight. Omitting the first B columns
costs $O(B)$ after weighting. It follows that
$$
     \sum_{B<h\le W}\Pr\{\|3^{A+p_t}m/2^h\|\ge1/24\}
                         \gg_\eta W^{1-\eta}                    \tag{5}
$$
for fixed $0<\eta<1/2$.

As in Triangles, the intrinsic affine intercepts of both arms
since the reset lie in $[0,W^5]$ through W except on an event
of probability $O(W^{-3})$. Indeed each has mean $t/4$ at
date t by the fresh fair parity. If all steps in $[t,h)$
are inactive, the counts agree at t, and the difference of
the states at t is divisible in the binary integers by $2^B$.
Multiplying the two affine words by $2^t$ and subtracting yields
$$
             3^{A+p_t}m+C_t\equiv0\pmod{2^h},
             \qquad |C_t|\le 2^t W^5
$$
on the good event, with $C_t$ an ordinary integer. This gives
distance at most $W^5\,2^{-B}<1/24$. Thus every event on
the left in (5) requires activity in the corresponding window,
apart from the charged exception. There is no conditioning of
the binomial law on inactivity.

Each active excursion contributes at most its truncated length
plus B to the number of such windows. By (4),
$$
   W^{1-\eta}\ll_\eta
     \mathbb E U_W+B\mathbb E J_W+O(W^{-2})
                \ll \sqrt W\,\mathbb E J_W+O(W^{-2}).
$$
Taking $\eta=2\epsilon$ gives, uniformly in the entering
difference and past,
$$
                \mathbb E J_W\gg_\epsilon H^{1/4-\epsilon}.    \tag{6}
$$
All smaller positive H can be included by adjusting constants,
since the first reset step necessarily departs.

## 4. Every displacement

By (4) the limit K is the expected total number of departures.
If this is finite, almost surely a first merger in both endpoint
and count occurs at a finite date. An active excursion is finite
almost surely and a nonzero difference cannot stay inactive
forever. At such a merger of count q, $3^qD$ is an ordinary
integer by the affine formulas. This proves the assertion
outside $\mathbb Z[1/3]$. In reduced form $q\ge P$ and the date
is at least $\log_2|D|$ since the intrinsic offsets normalized
by the common slope lie between zero and two to the power of
that date. Thus there is a deterministic integer $n\asymp L$
reached no later than the first merger.

For each dyadic H test the last H steps of every finite tied
hold of length at least $2H$ before merger, applying (6) to
the following W steps. These starts are predictable from the
remaining valuation. For this fixed H the test windows are
disjoint since consecutive tested ends are at least $2H$
apart. Sum conditional expectations to bound the expected
number of such holds by $O_\epsilon(K(D)H^{-1/4+\epsilon})$.
Sum geometrically as in [Triangles §5](../orbit/TRIANGLES.md).
The expected sum of hold lengths truncated at n is at most
$O_\epsilon(K(D)n^{3/4+\epsilon})$. Meanwhile the expected
active time through n is at most $O(\sqrt n K(D))$. Together
they cover n steps, proving (1).

## 5. A matching rational family

By [Clearing (1)](../orbit/CLEARING.md),
$K(3^i)\ll\sqrt{1+|i|}$ for every integer i, including negative
i. Take $D=2^{2j}3^{-j}$. After exactly $2j$ shared steps
the difference is $3^{A-j}$ with $A\sim\operatorname{Bin}(2j,1/2)$
and fresh Haar first arm. Thus by monotone convergence
$$
      K(D)=\mathbb E K(3^{A-j})
          \ll\mathbb E\sqrt{1+|A-j|}\ll j^{1/4}.
$$
This proves (2). To improve the exponent on the ordinary
integer line one must exploit a restriction absent in this
family, such as the small initial denominator.

[D]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/
