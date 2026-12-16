# The cost of a cover by frequency intervals

**Proposed characterization.** Assume the S-adic argument in
[Diagonal frequencies](../dual/DIAGONAL_FREQUENCIES.md). Its method
comes from the [reciprocal estimate of Cinna Davis's project][Rec].
The argument below turns a defect at a **single** frequency into
activity on a whole interval of the binary pair process. It gives a
two-sided estimate for every displacement. No conclusion about a
specified positive Collatz trajectory is drawn.

## 1. Statement

Use binary Haar $X$, the shortcut odd count $p_t$ and
$$
   K(D)=\lim_{t\to\infty}\mathbb E|p_t(X+D)-p_t(X)|.
$$
Let $D\in\mathbb Z[1/3]\setminus\{0\}$ have reduced denominator
$3^P$, and put $L=P+\log(2+|D|)$. For each $j\ge0$ let $r_j$
be the ordinary integer in $[-4^j/2,4^j/2)$ congruent to $3^jD$
modulo $4^j$ in $\mathbb Z_2$. Put
$$
       S=S(D)=\{j\ge1: |r_j|\ge 4^j/7\}.
$$
For ordinary integer D this is precisely the set on which
$\|D(3/4)^j\|\ge1/7$, with $\|\cdot\|$ distance to the nearest
integer. For a nonempty finite set of positive integers use the cost
$$
  \mathcal C(S)=
       \min_{\bigcup I\supset S}\sum_I
                \sqrt{|I|+\sqrt{\max I}},
$$
where I ranges over finite intervals of positive integers and $|I|$
is cardinality. One can restrict to disjoint intervals with endpoints
in S by merging intersecting intervals and shortening them.

For every $\epsilon>0$ the result is
$$
        \boxed{\qquad
         L^{-\epsilon}\mathcal C(S(D))\ll_\epsilon K(D)
                           \ll\mathcal C(S(D)) .
        \qquad}                                                \tag{1}
$$
The upper bound is elementary. The loss on the lower bound comes
from the arithmetic input and logarithms. In particular, for the
purpose of any fixed exponent gain above a quarter on **ordinary
integers**, one can study just this cost of covering the Fourier
defects. The cost of a single point $j$ has size $(1+j)^{1/4}$.
Many points in a short interval can be paid for together.

## 2. Reconstruction and the upper bound

We have $r_0=0$ and $r_j=3^jD$ for all sufficiently large j,
in fact for $j\ge C L$. The signed digits
$$
   c_j=\frac{r_{j+1}-3r_j}{4^j}\in\mathbb Z,\qquad |c_j|\le3
$$
therefore give a finite expansion
$$
              D=\sum_{j\ge0} c_j\,4^j3^{-j-1}.                 \tag{2}
$$
The integrality follows by reduction modulo $4^j$, and the expansion
by telescoping $r_j/3^j$. Every nonzero digit is at a position j
with $j$ or $j+1$ in S, since otherwise $|c_j|<(4+3)/7$.
Thus S is nonempty and $\max S\asymp L$. For the lower comparison
use (2) to bound $P\le1+\max S$ and $|D|\ll(4/3)^{\max S}$.

To each covering interval $I=[a,b]$ assign those nonzero digits it
pays for, allocating each digit only once. Its subsum in (2) is
$$
                       D_I=(4/3)^{a-1} d_I ,
$$
where $d_I$ has denominator dividing $3^{|I|+1}$ and
$|d_I|\ll(4/3)^{|I|}$. The first $2(a-1)$ steps from shift $D_I$
are shared. Their odd count A has binomial law with parameters
$2(a-1),1/2$, and they leave a fresh Haar first state with shift
$3^{A-a+1}d_I$. By [Clearing (1)](CLEARING.md) and Jensen,
$$
        K(D_I)\ll\mathbb E\sqrt{1+|I|+|A-a+1|}
                       \ll \sqrt{|I|+\sqrt b}.
$$
The identity averaging K over these shifts follows at a finite time
by conditioning, then by monotone convergence of the expectations.
Use subadditivity from translation invariance of Haar measure and
the triangle inequality. This proves the upper half of (1).

## 3. A local grid around an arbitrary real number

For every $\eta>0$, real x with $\|x\|\ge1/7$, and integer $M\ge1$,
we claim
$$
     \boxed{\quad
       \sum_{|u|,|b|\le M}\|3^u2^b x\|^2
                               \gg_\eta M^{2-\eta}.
      \quad}                                                   \tag{3}
$$
The input from [Diagonal frequencies (1)](../dual/DIAGONAL_FREQUENCIES.md)
at $k=2,l=1$ is
$$
    \sum_{i=0}^{n-1}\sum_{h=1}^n
            \|m3^{i+h}/4^h\|^2\gg_\eta n^{2-\eta}
                         \quad(m\text{ an odd integer}).       \tag{4}
$$
Indeed apply Cauchy–Schwarz to the reciprocal estimate and subtract
n, using an exponent below one. For bounded n use the term $h=1$.
The sign of m does not matter. One can also use the rectangular
[Davis estimate][Line] with a change of dimensions in the boxes
below.

Here are details of the passage from (4) to (3). Assume M is
large. For each row $u=-a$ with $0\le a\le M/4$, call a column b
a defect if $\|3^u2^b x\|\ge1/8$. There is at least one defect
$b_0$ in $[0,M/2]$. Indeed $\|x/3^a\|\ge 1/(7\cdot3^a)$ and the
distance doubles on each binary shift as long as it stays below
$1/8$.

Partition the integer range $[b_0,M]$ into consecutive intervals
starting at each of its defects and ending just before the next
one, or at M for the last. For an interval starting at b with length
r let $y=3^u2^b x$. If $r\ge2$, the numbers $2^q y$,
$1\le q<r$, all have distance less than $1/8$. Thus
$$
               |2y-m|\le 2^{-(r-2)}/8
$$
for some **odd** integer m. The assertion about size follows by
doubling the error. An even m would contradict the starting defect.

For large r take $n=\lfloor r/16\rfloor$. Map the terms of (4)
injectively into the grid of (3) by
$$
                    (i,h)\longmapsto (u+i+h,\ b+1-2h).
$$
All these sites are within the grid and within distance $O(r)$ of
$(u,b)$ in each coordinate. Their arguments differ from those of
(4) by at most $3^{2n}2^{-(r-2)}/8$, exponentially small in r.
Squared distance is Lipschitz, so their energy is
$\gg_\eta r^{2-\eta}$. For bounded r use the starting defect alone,
with a change in the implied constant.

For each dyadic $R\le r<2R$ a given site is charged by only
$O(R)$ intervals. There are $O(R)$ possible rows of origin, and
within a row the starts at this scale are separated by at least R.
Writing E for the left side of (3), we get
$$
        \sum_{\text{intervals of this scale}} r
                                    \ll_\eta R^\eta E .
$$
The sum of lengths in all rows under consideration is
$\gg M^2$. Summing the geometric bound over scales proves (3).
This argument allows x to be arbitrarily large or very close to
a rational with a small denominator. Only its distance from the
integers is prescribed.

## 4. A single defect forces activity nearby

Use the terminology of [Triangles §3](TRIANGLES.md). A date is
active if it begins with a nonzero count gap or is a departure
from a tie. For a set of dates A let $U(A)$ count active dates
in A. Put
$$
       B_j=\{t\in\mathbb Z_{\ge0}: |t-2j|\le 3\sqrt j\}.
$$
We prove, uniformly for large $j\in S$,
$$
          \mathbb E U(B_j)\gg_\eta j^{1/2-\eta}.                \tag{5}
$$

Take $M=\lfloor\sqrt j\rfloor$ and let R be any ordinary integer
congruent to $3^{j-M}D$ modulo $2^{2j+M}$. The real number
$x=3^M R/2^{2j}$ has $\|x\|=|r_j|/4^j\ge1/7$. For $|u|,|b|\le M$
the argument $3^u2^b x$ modulo one equals the binary residue
of $3^{j+u}D$ modulo $2^{2j-b}$ divided by $2^{2j-b}$. This
choice of R works even before the ternary denominator is cleared.

Write $t=2j-b$, $q=\lceil20\log_2(2+j)\rceil$ and $s=t-q$.
The first-arm count $p_s$ is $\operatorname{Bin}(s,1/2)$.
Every $j+u$ in the specified range has probability $\gg1/M$,
uniformly in b, by the central binomial bounds. With $Z_t$ the
distance from the nearest integer of the binary residue of
$3^{p_s}D$ modulo $2^t$ divided by $2^t$, (3) gives
$$
           \sum_{|t-2j|\le M}\mathbb E Z_t^2
                               \gg_\eta M^{1-\eta}.            \tag{6}
$$

When all dates in $[s,t)$ are inactive the counts agree at s
and the state difference at s is divisible by $2^q$. The affine
words give
$$
        3^{p_s}D+2^s(R_s^{(2)}-R_s^{(1)})\equiv0\pmod{2^t}
$$
for the intrinsic real corrections $R_s^{(i)}$. The second
term is an ordinary integer. Each correction is nonnegative with
expectation $s/4$ as in Triangles §3. Consequently
$$
  \mathbb E Z_t^2\le
     \Pr\{U([s,t))>0\}+O(j2^{-q}),
$$
using $Z_t^2\le Z_t\le2^{-q}(R_s^{(1)}+R_s^{(2)})$ in the
inactive case. No binomial law after conditioning on activity
is needed. These windows all lie in $B_j$ for j large, and
a date belongs to at most q windows. Summing and using (6)
gives (5), since $M^{1-\eta}/q\gg_\eta j^{1/2-\eta}$.

## 5. Putting the windows together

The following elementary form of the mass distribution argument
takes care of overlap between widely different interval sizes.
There are nonnegative weights $\mu_j$ supported on S such that
$$
       \sum_j\mu_j\ge\mathcal C(S),\qquad
       \sum_{j\in I}\mu_j\ll\sqrt{|I|+\sqrt{\max I}}
                                \quad\text{for every interval }I.
                                                                  \tag{7}
$$
Indeed use a full binary tree of dyadic intervals starting with
$[1,2^m]\supset S$, $2^m<2\max S$ unless $\max S=1$. Give each
node the smaller of its own cost and the sum of the optimal
costs in its two children, with zero cost for empty leaves and
the indicated cost for occupied leaves. The root value is the
optimal dyadic cover cost. Pass this mass to children in any
way respecting their values and continue down to the leaves.
This proves the bounds first for dyadic nodes. Any interval
inside the root meets at most two dyadic nodes at the next
larger scale, each of length at most $2|I|$ and right endpoint
at most $\max I+2|I|$. Intersecting with the root first proves
(7) in full.

Discard the bounded initial indices where (5) is unavailable,
at a cost $O_\eta(1)$ by (7). Spread each remaining weight
uniformly on its window, writing
$$
                f(t)=\sum_{j:t\in B_j}\frac{\mu_j}{|B_j|}.
$$
Then for every interval J of h consecutive nonnegative dates,
$$
                        \sum_{t\in J}f(t)\ll\sqrt h.            \tag{8}
$$
To see this put $T=1+\max J$. The indices j with windows
meeting J lie in an interval of length $O(h+\sqrt T)$ ending
at $O(T)$. If $h\ge\sqrt T$ this proves (8) from (7).
For $h<\sqrt T$ use the pointwise bound
$f(t)\ll(1+t)^{-1/4}$, obtained by applying (7) to the
$O(\sqrt{1+t})$ possible indices, whose window lengths are
$\asymp\sqrt{1+t}$. This proves (8) in both ranges.

Since $\max S\ll L$, all weighted dates are in the first
$N=\lceil C L\rceil$ steps for an absolute C. From (5),
$$
       L^{-\eta}\big(\mathcal C(S)-O_\eta(1)\big)
             \ll_\eta
             \mathbb E\sum_{t<N,\ t\ {\rm active}} f(t).
$$
Split the active set into excursions from a count tie, each
starting with a departure. By (8) an excursion truncated at
the horizon with duration V contributes $O(\sqrt V)$.
Conditionally on a departure the duration tail is $O(v^{-1/2})$
uniformly by [Clearing §2](CLEARING.md). Thus the conditional
expectation of $\sqrt V$ is $O(\log(2+N))$ by dyadic summation.
The expected number of departures is at most $K(D)$, by the
absolute gap drift identity. This proves the lower bound in (1)
with $\eta=\epsilon/2$, absorbing the bounded error by $K(D)\ge1$.

## 6. Range of the characterization

The cost is always between constant multiples of $L^{1/4}$
and $L^{1/2}$ as lower and upper bounds respectively, by
$\max S\asymp L$. For $D=(4/3)^m$ the residues are zero
through $j=m$, and at $j=m+h$ the normalized distance is
$\|(3/4)^h\|$. Thus S lies in a bounded interval starting at
$m+1$, giving cost of order $m^{1/4}$. This exhibits the
rational obstruction from [Quarter](../dual/QUARTER.md).

For ordinary integers D, $|S|\le49\mathcal B(D)$ in the notation
of [Frequencies](FREQUENCIES.md). The cover estimate retains
the positions as well as the number of defects. It does not
by itself rule out a very thin cover for some large integers.

[Rec]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/reciprocals/
[Line]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/
