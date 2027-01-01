# A shrinking margin at the threshold for forgetting the initial trits

**Explore · PROPOSED, source-qualified.** This combines the
determinant estimate [Rows](reciprocity/Rows.md), including its
inputs in [Columns](reciprocity/Columns.md), with
[PR 248, Sharp][sharp] and its [pair estimate (P)][pair].
No grand Riemann or reciprocity hypothesis is used.

The fixed-margin full-pair theorem is already in Sharp.
The new conclusions here are a shrinking relative margin
on a density-one set of dyadic scales and a rate there. Two
technical changes matter. A derivative of a vector polynomial
charges the **squared** norm at each cut even when the paths
interfere. Averaging the origin of a partition of the counts
costs no factor for the width of a bin.

## 1. Result

Take the positive shortcut $T(2u)=u,T(2u+1)=3u+2$.
Let $Q_n$ count odd departures before step $n$,
$\gamma=\log_2 3$, $\theta=1/\gamma-1/2$.
All logs here are binary. Fix
$$
  0<b<1/16,\qquad 2b<a<(1-2b)/7,\qquad 0<c<(a/2-b)/3 .
$$
Take a large integer $J$. For all but
$O_{a,b,c}(J^{7a+2b}\log J)$ integers $j\in[J,2J)$ the following
works **throughout** $2^j\le n<2^{j+1}$. For any integer
$0\le m\le(\theta-J^{-b})n$, let $X$ be uniform on *any*
$3^m2^n$ consecutive positive integers. Then uniformly over
every $r\bmod 3^m$,
$$
 \boxed{\displaystyle d_{\rm TV}\big(
   {\cal L}((Q_n(X),T^n X)\mid X\equiv r\bmod3^m),
   {\cal L}(Q_n(X),T^n X)\big)\ll_{a,b,c}J^{-c}.}               \tag{1}
$$
One choice is $a=1/10,b=1/32,c=1/200$.
By splitting into complete blocks, an interval of length $H$
works with additive error $O(3^m2^n/H)$ for represented classes.
The exceptional count is over **dyadic scales**, not integers
$n$. No estimate inside a square-root window is claimed.

## 2. A derivative bound for interfering paths

Suppose a chain of linear isometries carries a unit vector to $f$.
At consecutive cuts let $B_i$ be orthogonal projections on the
current spaces and $f_i$ the unmodified vectors at the cuts.
Insert $I-B_i+w B_i$ at all cuts using a single complex $w$.
Call the final vector polynomial $F(w)$. If a final orthogonal
projection $E$ satisfies $E F(w)=O(w^r)$ at zero, $r\ge1$, then
$$
                  r\|E f\|^2\le\sum_i\|B_i f_i\|^2.              \tag{2}
$$
Indeed $G(w)=(I-E)F(w)+w^{-r}E F(w)$ is a polynomial of norm
one on the unit circle and thus norm at most one on the disk.
Its squared norm has nonnegative outward radial derivative at
one. Half this derivative is
$\Re\langle f,F'(1)\rangle-r\|Ef\|^2$. In differentiating at
one all other insertions are identities, and later isometries
preserve each inner product. This gives (2). It is important
that the vanishing order belongs to the whole projection.
A count of paths cannot be interpreted as a probability.

## 3. Applying the exceptional-scale estimate

We spell out the parameter uniformity needed from Rows. For
integer $d$ large and $d^{-1}\le\lambda\le1/2$, the proof of
Rows gives at most
$$
                   O(d^7\lambda^{-2}\log d)                    \tag{3}
$$
exceptional dyadic bounds $M$. At other bounds, if at most $d$
nonzero terms $x_i=U_i z_i$ of absolute value $\le2^M$, $U_i$
a product of nonnegative powers of two and three and $z_i$ integral,
sum to zero without a vanishing proper nonempty subsum, then for
any two different indices $u,v$,
$$
           |x_u|/\gcd(U_u,U_v) < 2^{\lambda M}\prod_i|z_i|.
$$
For clarity, this is a use of its **proof** with $\delta=\lambda$,
not a substitution into an unspecified $O_\delta$ constant.
In Columns §2 the shortening inequality holds for $M\ge2^{d^2}$
and all inverse-polynomial margins here. In Rows §§2–4 the
variance constants and the loss factors are absolute,
$g=\lambda/(4d^2)$, and the required number of separated scales
is $t_0=\lceil C_0 d^3/g^2\rceil$ with absolute $C_0$. Both
$1/\epsilon$ and $1/\xi$ in Rows are polynomially bounded in
$d$ in this range. Hence $\log(t_0/\epsilon)=O(\log d)$ and all
polynomial factors in the nonvanishing and product inequalities
are absorbed by $\log M_1>C_1 t_0\log d$ with absolute $C_1$.
The ratio threshold costs $O(\log d)$ dyadic positions. These
are exactly the costs in (3).

Put
$$
   \delta=J^{-b},\quad d=\lfloor J^a\rfloor,\quad
   \lambda=\delta/1024,\quad M=2^{j+5}.
$$
Eventually $\lambda\ge1/d$. Exclude the $j$ in (3), giving the
claimed exceptional count. Fix a remaining $j$ and an $n$ in its
range. Reserve $L=\lfloor\delta n\rfloor$ steps and set $t=n-L$.
Then $t$ is large compared to any fixed power of $J$ and
$32n/2<M\le32n$, so $M\le64t$.

On $\mathbb Z/2^t$ use the frequency set
$$
 \mathcal E=\left\{ k:\ 3^h k\equiv r\bmod2^t,\quad
       1\le h\le t,\quad |r|\le2^{(1-\delta/2)t},\quad
                        3\nmid r\right\}.
$$
For $|z|=1$ let $F_s$ be the normalized Fourier transform
of $z^{Q_s(x)}$ on residues mod $2^s$. We claim
$$
             \sum_{k\in\mathcal E}|F_t(k)|^2
                            \ll (\delta d)^{-1/2}.              \tag{4}
$$

As in Sharp §§1–2, prepending a step is an isometry between
the normalized spaces because each parity maps uniformly
to the smaller group. On Fourier indices a nonzero entry
from $k_{s-1}$ to $k_s$ requires
$k_s\equiv3^e k_{s-1}\bmod 2^{s-1}$ for some $e=0,1$.
Use centered representatives. Split $t$ steps into
$K=\lceil100d/\delta\rceil$ consecutive blocks of lengths
$\lfloor t/K\rfloor$ or $l=\lceil t/K\rceil$. At each end $s$
let $B_i$ project on
$$
    |k_s|/2^s>2^{-10l}\qquad\text{or}\qquad v_3(k_s)<l ,
$$
with $v_3(0)=\infty$. From [Sharp (4)–(5)][sharp] on the actual
vectors, using (P), we get
$\|B_i F_s\|^2\ll i^{-1/2}$, using the trivial bound at the
first bounded number of cuts. In these estimates the constants
are absolute and $z$ is arbitrary on the unit circle.

Every path from zero ending in $\mathcal E$ has at least $d-1$
bad cuts. Indeed for a block $(u,v]$ with $q$ chosen ones,
$k_v=3^q k_u+2^u V$, $|V|\le3^l$. A good cut has $V=0$:
going backwards one divides by $3^e$ exactly, with ample room
in the centered interval and sufficient 3-adic divisibility.
If there were at most $d-2$ bad cuts, unrolling gives
$$
          r-\sum_i 2^{u_i}3^{h+q'_i} V_i=2^t w ,
$$
with at most $d-2$ nonzero $V_i$ and $q'_i$ the count after
block $i$. Here $w\ne0$ by reduction modulo three. All terms
are bounded by $2^M$ since $t\le n$, $h,q'_i\le t$ and
$K$ is polynomial in $J$. A minimal vanishing subsum containing
$r$ must include $2^t w$, again by reduction modulo three.
Apply (3) with these two indices, using $U_u=2^t,U_v=1$.
Cancel $|w|$ to obtain
$$
            2^t< 2^{\lambda M}|r|\,3^{l(d-2)}<2^t ,
$$
since $\lambda M\le\delta t/16$ and
$\gamma l d\le\delta t/20$ for large $J$. This contradiction
proves the path claim. Apply (2) with $r=d-1$ as vanishing
order. The resulting bound $O(\sqrt K/d)$ is (4).

## 4. Many narrow count bins at once

Set $R=\sqrt{10\log J}$, $B=\lceil J^{-c}\sqrt L\rceil$.
Partition the integer counts into bins of width $B$, using a
common offset mod $B$. Write $f_I=1_{\{Q_t\in I\}}$.
For some offset,
$$
       \sum_I\sum_{k\in\mathcal E}|\widehat f_I(k)|^2
                                  \ll (\delta d)^{-1/2}.        \tag{5}
$$
Average over the offset. For each $k$ this gives the sum of
the squared sliding bin sums divided by $B$. By Parseval in
the count variable this is the integral of $|F_t(k)|^2$
as a function of $z$ on the unit circle against
$|1+z+\dots+z^{B-1}|^2/B$. This kernel is nonnegative and
has integral one. Apply (4).

Retain the $O(R J^c/\sqrt\delta)$ bins meeting
$[t/2-R\sqrt t,t/2+R\sqrt t]$, discarding probability
$O(J^{-2})$ by the binomial bound. For each such bin let $q$
be its first grade and $N=3^{m+q}$. Then
$\log N\le(1-\delta)t$ for large $J$ since
$\gamma-\mu>1$ for $\mu=1-\gamma/2$, and the central error
is $o(\delta t)$.

We detail the uniform error in applying Sharp §§4–5 to these
many bins. For a fixed input class let $x=b_0+3^m l'$ with
$b_0$ its first representative and $0\le l'<2^n$. Add
independent $U$ with fixed smooth probability density supported
in $(0,1)$. Compare the sublaws
$$
          Q_t(x)\in I,\qquad 3^q x/2^t+U\quad\bmod 2^L N .
$$
As in Sharp (9), averaging the high $L$ bits of $l'$ leaves
only Fourier indices $2^L v$. For $3^m\mid v$ the coefficient
is independent of the class. Otherwise its modulus is
$|\psi(v/N)|\,|\widehat f_I(k)|$ with $3^m k\equiv v\bmod 2^t$
and $\psi$ the Fourier transform of the density of $U$.
For $|v|\le 2^{(1-\delta/2)t}$ these give distinct members
of $\mathcal E$ after removing the common power of three.
For the larger $v$, group by residues modulo $2^t$. In any
one residue the sum of $|\psi(v/N)|^2$ on the tail is
$O(2^{-\delta t})$, since $|v|/N\ge2^{\delta t/2}$ there,
the spacing after dividing by $N$ is at least one and
$|\psi(u)|\ll(1+|u|)^{-2}$. This avoids a smoothness constant
depending on $1/\delta$. The sum of $|\widehat f_I|^2$ over
all frequencies and bins is one.

Parseval, (5) and Cauchy–Schwarz over the retained bins now give
total variation between two such binned experiments at most
$$
 O\left((R J^c/\sqrt\delta)^{1/2}(\delta d)^{-1/4}\right)
                 +O(J^{-2})\ll J^{-c},
$$
by the strict choice of $c$. Unwrap at $3^q x_{\min}/2^t$
for the common interval start $x_{\min}$. The probability cost
per bin is at most $2^{-n}+1/(2^L N)$ from the uniform grid.

Finally take $X'$ the integer part of the unwrapped number
and use the output $(q+Q_L(X'),T^L X')$. Its discrepancy from
the true pair has probability $O(J^{-c})$ on the retained
experiment as a whole. Indeed given the low $t$ bits of $l'$
and $U$, the remaining $L$ bits give $X'$ uniform mod $2^L$
by its odd slope $N$. The actual state is $3^g X'+d'$ with
$g=Q_t-q<B$ and fixed $|d'|\le3^g+n^4$ except with probability
$O(n^{-2})$ by the square-root moment in Sharp §5. Thus (P)
bounds the cost by $O((1+B+\sqrt{\log n})/\sqrt L)$.
There is no factor for the number of bins in this coupling.
This proves (1) by averaging the second input class.

## 5. The odd-clock implication

For the notation of [Towers](positivity/Towers.md) let
$P$ be the law of the total $S_h$ of $h$ fair geometric gaps
and the reversed offset $Z_h$ modulo $3^{h+m}$, and let $U$
average a fibre over the last $m$ trits. For all but
$O(J^{7a+2b}\log J)$ scales $j\in[J,2J)$ and all
$2^j\le h<2^{j+1}$, one has
$$
    \|P-UP\|_1\ll J^{-c}
           \qquad \big(0\le m\le(2\theta-5J^{-b})h\big).         \tag{6}
$$
Indeed take $n=\lfloor (2-J^{-b})h\rfloor$ and allow the
two possible successive dyadic indices in selecting good scales,
using the same $J$ and (3). The same proof allows the one extra
index $2J$. Now $m+1\le(\theta-J^{-b})n$ eventually.
To sample a uniform odd positive input in a prescribed class
mod $3^m$, take its first shortcut step. The resulting population
is a consecutive progression of spacing $3^{m+1}$. Choose its
length a sufficiently large power of two, say $2^{5h}$, so it
is a union of full row blocks of (1). For all initial classes
use the odd inputs in the same interval $[1,2\cdot3^m 2^{5h}]$.
The first-step progression for each is one row of a common
interval of $3^{m+1}2^{5h}$ positions: initial odds are $2v+1$,
and their images are $3v+2$. Hence the pair after $n+1$ steps
can be compared in TV between a fixed row and the mixture.

Except with exponentially small probability in $J^{-2b}h$,
the number of odd departures so far is less than $h$, by the
binomial law after the initial odd departure. Thus one may
continue deterministically to the $h$th next odd state and
recover its total clock from the pair. Through $5h$ binary
digits after the first bit all words are exactly fair in every
class. The omitted event of total exceeding $5h$ has exponentially
small probability. Conditional on the initial class $r$, the
endpoint is $Z_h+3^h 2^{-S_h}r$ modulo $3^{h+m}$, with gaps
read backwards in $Z_h$. Taking $r=0$ gives $P$, averaging $r$
gives $UP$. This proves (6).

Above $m=(2\theta+\epsilon)h$ with any fixed positive
$\epsilon$, the TV distance tends to one. On a typical total
$s=2h+o(h)$ the conditional support has at most $2^s$ points.
To justify the comparison with a possibly nonuniform coarse
law, restrict to real $Z_h\le h^4$, at cost $O(h^{-2})$ by
the half moment. At fixed $s$ each word has probability $2^{-s}$
and the integers $2^s Z_h$ are distinct. The resulting sublaw
after averaging lifts has mass at most
$3^{-m}(2^{-s}+h^4/3^h)$ per atom. Sum over the support and
the $O(h)$ typical totals. This also gives a lower limit of
$1/2$ at $m=2\theta h+o(\sqrt h)$ by retaining totals at least
$h^{1/4}$ below $\gamma(h+m)$ and using the central limit theorem.

The transition window itself is unresolved. The estimate is
for a distribution of words and cannot exclude an individual
failure of the positive conjecture.

[sharp]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/last/SHARP.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
