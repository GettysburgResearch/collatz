# Real and ternary TV overlap for moving dyadic translations

**Explore · PROPOSED, source-qualified.** We use [PR 250, Ties (1)][ties]
for a common fair tape, after clearing a ternary denominator.
The resulting bounds hold for the joint law itself, even without
projection. They concern small diagonal dyadic shifts with
controlled denominator. They do not apply to arbitrary small
translations. For the opposite extreme of a fixed nonzero integer
shift see [AffineCoding][ac] (1) and [PR 252, Solenoid][sol].

## 1. Statements

Use $L=\log2,\ D=\log3,\ G_0=L-D/2>0$. In
$G=\mathbb R\times\mathbb Z_3$ take the fair joint law $\mu$ of
[AffineCoding][ac]. Equivalently, with independent fair bits,
it is the law of the infinite composition limit from the two maps
$$
                      L_b(z)=(3^b z+b)/2.
$$
Diagonal dyadic rational shifts act in both coordinates. Write
$d_{\rm TV}$ for the supremum over measurable events of the
absolute difference of probabilities. The assertions are as
follows for
$$
               \delta=\frac{m3^k}{2^n},\qquad
               m\in\mathbb Z,\quad k\ge0,\quad n\ge1 .
$$

* At every fixed $\epsilon>0$, uniformly when $k\ge\epsilon n$
  and $|\delta|_{\mathbb R}\le e^{-\epsilon n}$, there is
  $c_\epsilon>0$ such that for all sufficiently large $n$
  $$
          \boxed{d_{\rm TV}(\mu,\mu+\delta)\le1-c_\epsilon.}       \tag{1}
  $$
* Let $M=\sqrt n+|k-n/2|+\log(2+|m|)$. When $M\le n$,
  $$
    \boxed{d_{\rm TV}(\mu,\mu+\delta)
           \ll\sqrt{M/n}.}                  \tag{2}
  $$
  Thus the distance tends to zero for $k=n/2+o(n)$ and
  $\log(2+|m|)=o(n)$.

Both bounds also hold for the uniform law on the real intercepts
of the $2^n$ words of length $n$, counted with multiplicity,
using those intercepts in both coordinates. For example, to
translate by $3^{\lfloor n/2\rfloor}/2^n$, all but a fraction
$O(n^{-1/4})$ of the word mass admits an exact
match to another intercept of the same grade.

## 2. Exact overlap from a counted meeting

Use the shortcut $T(2v)=v,\ T(2v+1)=3v+2$, also on binary
integers or rationals with odd denominator. Write $Q_j$ for
the number of odd departures in $j$ steps. Given a uniform
binary integer $x$ (independent fair bits), the chronological
parity tape is fair by the parity bijection. Fix $q\in[0,n]$
and put
$$
                  \xi=m3^{k-q},\qquad y=x-\xi .
$$
The second input is also uniform in the binary integers.
Write $E_q$ for the event that the two paths have the same
state **and** count at date $N\le n$, a common cutoff to be
specified. This event is determined by the first $N$ bits of $x$.
Indeed after exposing them the two states are affine functions of
the unread tape with slopes $3^{Q_N(x)},3^{Q_N(y)}$, identical
whenever the counts agree.

On $E_q$ with $Q_n(x)=q$ the two states and grades also agree
at date $n$. For the intercept numerators $D_x,D_y$ over
the first $n$ shortcuts this gives
$$
       3^q x+D_x=3^q(x-\xi)+D_y,\qquad D_y=D_x+m3^k .             \tag{3}
$$
Here $D_x$ is the numerator in $(3^q x+D_x)/2^n$, and likewise
for $D_y$. At fixed $q$ the map on initial residues
$x\bmod2^n\mapsto x-\xi\bmod2^n$ is a permutation. Across
different $q$ the successful images are disjoint by their grades.
For the corresponding words of the random composition, read
the shortcut parities in reverse chronological order. Relation
(3) matches the two entire affine maps after translating the
first output by $\delta$. Each word carries mass $2^{-n}$ and
the further tail can be identical in the two terms. Therefore
$$
            d_{\rm TV}(\mu,\mu+\delta)
               \le 1-\sum_{q=0}^n\Pr(E_q,\ Q_n(x)=q).             \tag{4}
$$
The argument also applies with any identical independent tail
law in place of $\mu$, including the point mass at zero.

## 3. Clearing the denominator

Expose the first $t<N$ bits of $x=x_0+2^t U$ with
$0\le x_0<2^t$ and $U$ fresh. Write $a=Q_t(x),b=Q_t(y)$.
After $t$ steps the two states are
$$
  3^a U+3^a x_0/2^t+R_x,\qquad
  3^b U+3^b(x_0-\xi)/2^t+R_y,
$$
where $R_x,R_y$ are the corresponding real intercepts at $t$.
The constant terms are ordinary integers if $b\ge q-k$. Indeed
the $3$-power denominator has then cleared and binary integrality
clears the $2$-power denominator. Ordering by grade, call the
states $X,3^h X+C$, with $h=|a-b|$ and $C\in\mathbb Z$.
The displacement of [Ties][ties] satisfies
$$
                 V=|C|/3^h\le R_x+R_y+3^{\min(a,b)}|\xi|/2^t.   \tag{5}
$$
Conditionally $X$ is uniform on the binary integers since its
coefficient of $U$ is odd. Each of $R_x,R_y$ has uniformly bounded
square root moment by
$(1+\sqrt3)/(2\sqrt2)<1$ and iteration of the random affine
maps with fair bits. We require no independence between them.
Each of $a,b$ is binomial with parameters $t,1/2$.

We use two consequences of [Ties (1)][ties], starting from the
ordered chart just given.

1. The conditional probability of failing to meet with equal
   grades in $l$ further steps is
   $O((1+h+\sqrt{\log(2+V)})/\sqrt l)$.
2. For fixed $K$ and sufficiently large $l$, if
   $h\le K\sqrt l,\ V\le K$, a counted meeting within $l$
   further steps has probability at least $c(K)>0$.

For the second, the first grade tie occurs by halfway with
probability bounded below. For gaps of order $\sqrt l$ use
the moving-gap survival limit in Ties, uniformly by taking a
subsequence of $h/\sqrt l$. When $h=o(\sqrt l)$ use the first
bound. At the first tie the square root of the absolute
displacement has bounded expectation by Ties, uniformly here.
Thus a tie by halfway with displacement bounded by a sufficiently
large constant has probability bounded below. Conditional on
such a tie, the first bound gives subsequent merger with
probability tending to one.

## 4. Uniform positive overlap

Assume the hypotheses of (1), and take $m\ne0$. Use all grades
$|q-n/2|\le\sqrt n$. Choose fixed $0<\rho<1$ close enough to one
that
$$
                (1-\rho)/2<\epsilon,\qquad
                (1-\rho)G_0<\epsilon.
$$
Take $t=\lfloor\rho n\rfloor$ and $N=\lfloor(1+\rho)n/2\rfloor$.
With probability at least $1/2$, both $a,b$ differ from $t/2$
by at most $K\sqrt n$ and $R_x,R_y$ are at most $K$, for a
sufficiently large constant $K$. On this event $b\ge q-k$ for
all large $n$. The last term of (5) has log bounded above by
$$
  \log|\delta|_{\mathbb R}+(n-t)L+(\min(a,b)-q)D
         \le -\epsilon n+(1-\rho)G_0 n+O(K\sqrt n).
$$
It follows from §3, with constants depending on $\epsilon$, that
$\Pr(E_q)$ is bounded below uniformly. By the binomial tail bound
we may further require $|Q_N(x)-N/2|\le K_\epsilon\sqrt n$ and
retain a positive lower bound. On this restricted event the fresh
remaining $n-N$ parities give $Q_n(x)=q$ with conditional probability
at least $c'_\epsilon/\sqrt n$ by the central binomial estimate.
Summing over $q$ in (4) proves (1).

## 5. Vanishing distance near the central scales

Take $N=\lfloor n/2\rfloor$ for $n$ large. For each $q$ put
$M_q=M+|q-n/2|$. We claim
$$
                       \Pr(E_q^c)\ll\sqrt{M_q/n}.                 \tag{6}
$$
Choose a large absolute constant $C_0$ and
$t=\lceil C_0 M_q\rceil$. We can assume $t\le n/4$, otherwise
the bound is trivial by enlarging the absolute constant. For
some small absolute $\lambda>0$ restrict $a,b$ to within
$\lambda t$ of $t/2$ at loss $O(e^{-c t})$. Now $b\ge q-k$
since $|k-q|\le M_q$, and the last term of (5) is at most one.
Indeed for $m\ne0$ its log is bounded by
$$
              (1+D)M_q-(G_0-\lambda D)t,
$$
negative for small enough $\lambda$, then large enough $C_0$.
Hence on the retained event the term $\sqrt{\log(2+V)}$ has
bounded first moment by the intercept estimate. Also
$\mathbb E|a-b|=O(\sqrt t)$ unconditionally. Applying the
first estimate in §3, then averaging and adding the discarded
probability, proves (6).

The same proof with any cutoff $1\le h\le N$ in place of $N$
gives, writing $E_q(h)$ for meeting by that date,
$$
               \Pr(E_q(h)^c)\ll\sqrt{M_q/h}.
$$
Indeed choose the same $t$ if $t\le h/2$, and otherwise use
the trivial bound. We show, with $w=|q-n/2|/\sqrt n$, that
$$
       \Pr(E_q^c,Q_n=q)
          \ll \frac{e^{-c w^2}}{\sqrt n}\sqrt{\frac{M_q}n}.       \tag{7}
$$
For $w\le1$ this is (6) and the maximum atom bound for the
last $n-N$ parities. For $w>1$, when
$|Q_N-N/2|\le w\sqrt n/2$ the same argument gives the extra
Gaussian factor from the local binomial upper bound.

For the complementary event partition the first $N$ parities
into blocks $(h_{i+1},h_i]$ with $h_i=\lfloor n/2^{i+1}\rfloor$,
ending at the first zero. In at least one of these blocks the
absolute deviation from half its length exceeds
$c_0 w\sqrt n\,2^{-i/4}$, with $c_0>0$ a small absolute constant,
by summing the geometric series. The probability for a specified
block is $O(\exp(-c_1 w^2 2^{i/2}))$ by the binomial tail.
The earlier event $E_q(h_{i+1})^c$ is necessary for failure at
$N$ and independent of this block. Its probability is at most
$O(2^{i/2}\sqrt{M_q/n})$, using the trivial bound if $h_{i+1}=0$.
Still require $Q_n=q$ by paying $O(1/\sqrt n)$ on the independent
final $n-N$ parities. Sum over $i$ to obtain (7), since $w>1$.

Finally $M_q\le(1+w)M$. Sum (7) over all $q$ and apply (4)
to obtain (2).

## 6. Limitation

The translations in (1) are forced small relative to their
binary denominator in **both** coordinates. One cannot pass by
density to arbitrary translations of a given small size. In
particular (2) is compatible with the Haar singularity of the
joint law. Neither bound controls a specified integer along
a sparse or atypical parity path.

## 7. Finite checks

Run [check_translations.py](check_translations.py) with Python 3.
It tests the startup permutation of [Fibres](Fibres.md) and the
prefix matching in §2 through fifteen bits at selected shifts.
At fifteen bits and shift $3^7/2^{15}$, the cutoff at seven bits
gives $5246$ matched words out of $32768$, and the full cutoff
gives $8488$. The counts check the matching identities only and
do not establish the asymptotic rates.

[ac]: AffineCoding.md
[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
[sol]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SOLENOID.md
