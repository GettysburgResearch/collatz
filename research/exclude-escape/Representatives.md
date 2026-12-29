# The incoming trit density on ordinary positive representatives

**Explore · PROPOSED, written proof.** At most a power-sparse
exceptional set needs to be removed in each ordinary interval
$[X,2X)$ to approximate the full incoming density in mean by its
periodic trit density. The error is smaller than any inverse
power of the binary length. The exceptional set depends only on
shortcuts, with no assumption on any positive trajectory. A
separate use of the result is the [constant term](Constant.md)
of a bounded nonlinear test.

## 1. Notation and input

Write $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on positive integers.
For independent positive gaps $G_i$ of probabilities $2^{-g}$ put
$$
 S_i=\sum_{j\le i}G_j,\quad A_i=3^i2^{-S_i},\quad
 Z_i=\sum_{j\le i}A_j/3,\qquad
 h_n(y)=3^n\Pr(Z_n\equiv y\bmod3^n),\quad h_0=1 .
$$
These depend on the ternary address of $y$. For positive ordinary
integers of **either parity** put $h(y)=\lim_n h_n(y)$ and
$p_y=h(y)/y$. We use [PR #246, Diagonal §2][diagonal],
[Transfer (4) and §3][transfer] and [Profile (9)][profile],
including their stated inputs. Specifically let $H_n$ be the same
function as $h_n$ with the additional condition
$S_i\ge \sigma i$ for every prefix, $\sigma=7/4$. We have
$$
 \|H_n-H\|_\infty\ll_B (1+n)^{-B}\quad(B>0),\qquad
 H(y)\asymp1\ (3\nmid y),\quad H(y)=0\ (3\mid y).                \tag{1}
$$
The rate follows by summing the convolution defects in Transfer
over totals, then over orders above $n$. The uniform lower bound
is Profile (9).

For a gap word $w$ of length $d$ use $S_d,A_d,Z_d$ as above.
Take just words with $S_d-\sigma d$ **strictly less** than all
earlier values including zero, and legal at $y$, meaning
$Z_d\equiv y\bmod3^d$. Include the empty word. For these write
$x_w=(y-Z_d)/A_d$. The inputs give
$$
 h_n(y)=\sum_{0\le d\le n}\sum_w A_d H_{n-d}(x_w),\qquad
 h(y)=\sum_{d\ge0}\sum_w A_d H(x_w).                            \tag{2}
$$
The first formula cuts at the first minimum of $S_i-\sigma i$,
and applies also on $\mathbb Z_3$. The second uses Diagonal
(5) in the ordinary case. When $d>0$ the legal word gives a
positive odd integer $x_w$ with $T^{S_d}x_w=y$. Its reversed
list gives the actual numbers of shortcut steps after successive
odd departures, with the last gap possibly truncated. For given
positive $x_w$ and duration $S_d$, the word is unique, and
$A_d\le y/x_w$. In particular $h$ and $h_n$ for all sufficiently
large $n$ have a common positive lower bound on units, and vanish
on nonunits.

## 2. Statement

For some $c>0$ and all sufficiently large $X$ there is
$\mathcal B_X\subset [X,2X)\cap\mathbb Z$ with
$\#\mathcal B_X\ll X^{1-c}$. Write $\mathcal G_X$ for the
remaining positive integers in the interval. For
$1\le n\le L=\lfloor(\log_2 X)/4\rfloor$ and every $B>0$,
$$
 \boxed{\displaystyle
 \sum_{y\in\mathcal G_X}|h(y)-h_n(y)|
                 \ll_B X (1+n)^{-B}.}                            \tag{3}
$$
Consequently bounded Lipschitz tests of $h$ may be taken on
**all** representatives, with error in the mean
$O_B((1+n)^{-B})$ at unit test norms. We do not claim this for
unbounded tests on the full interval.

In fact every trajectory, from any positive integer, can spend
at most $L$ dates at vertices of $\mathcal G_X$ even with repeat
visits counted. In (2) the total contribution on $\mathcal G_X$
from the terms with $d\ge L$ is $O(X^{1-c})$.

## 3. Counting the possible exceptions

Set $\delta=10^{-4}$, $Y=X^{1+\delta}$. Exclude exactly those
vertices $y$ of the interval reachable from **some** $x\le Y$
in at least $L$ shortcut steps. This set has a finite count
bound even though the search time in the definition is
unbounded.

Indeed take a path of length $J\ge L$ witnessing the exclusion.
Let $z$ be its last vertex of value at most $Y$ through date
$J-L$. The next return from $z$ to $[1,Y]$ occurs after some
$r\ge1$, since $y$ itself is in this range. The endpoint $y$
is among the first $L$ states from that return, including the
return. If $r\ge L$ then $T^{L-1}z>Y$. Otherwise $y$ occurs at
distance in $[L,2L]$ from $z$. Thus for some
$L-1\le j\le2L$ we have $T^j z\ge X$. Writing $Q_j$ for the
number of odd departures,
$$
 X\le 3^{Q_j}2^{-j}Y+(3/2)^j,\qquad
 Q_j\ge (j-\delta\log_2 X-1)/\log_2 3\ge .6j .
$$
Here the accumulated affine offset is bounded by the one with
all odd departures. The first $j$ parities permute the binary
residues of length $j$ since toggling the next unread bit
toggles the next parity. Thus, by the binomial tail bound,
the number of such $z$ for each $j$ is
$O(Y2^{-.02j})$, as $2^j\le Y$ and
$1-H_2(.6)>.02$ with $H_2$ binary entropy. For each $z$ the
next return is determined, leaving at most $L$ possible $y$.
Summing bounds $\#\mathcal B_X$ as claimed. Starting at the
first visit of any trajectory to $\mathcal G_X$, a visit at
distance at least $L$ would contradict the definition.

## 4. Long records

For $y\in\mathcal G_X$ and any contribution with $d\ge L$
in (2), we have $S_d\ge L$, hence $x_w>Y$. Also
$S_d\ge\log_2(x_w/(2X))$ by the lower bound obtained by just
halving. Consequently $S_d\ge c_0\log_2 x_w$ with an absolute
$c_0>0$. For any $m\le S_d$ the first $m$ forward bits from
$x_w$ contain at least $\lfloor m/\sigma\rfloor$ odd departures,
by the strict record inequalities read from the end of $w$.

In each octave $[R,2R)$ above $Y$ apply the same parity
argument as in §3 with $m=\lfloor c_1\log_2 R\rfloor$,
$0<c_1<\min(c_0,1)$, using $1/\sigma>1/2$. There are only
$O(R^{1-c_2})$ possible sources there for some absolute
$c_2>0$. Each gives at most $L$ contributions over all the
generic endpoints by §3 and uniqueness at fixed duration.
Their total cost in (2) is at most
$$
              C X L\sum_{R=2^j Y,\ j\ge0}R^{-c_2}
                        \ll X^{1-c}
$$
after decreasing $c$. This step uses actual positive sources
at large depths. Counting arbitrary trit cylinders there would
not justify the estimate.

## 5. Short records and the Haar limit

Let $W_d(y)=\sum_w A_d$ at a given depth in (2). This is
periodic modulo $3^d$, with mean at most $C e^{-c_3 d}$ for
some $c_3>0$. Indeed each word has one legal residue and the
mean is at most $\Pr(S_d\le\sigma d)$, exponentially small by
the exponential Markov inequality since $\mathbb E G_1=2$.
Thus $\sum_{X\le y<2X}W_d(y)\ll Xe^{-c_3d}$ for $d\le L$
by completing periods. Compare (2) through $d\le n/2$ using
(1), pay the exponential tail for $n/2<d<L$ and also for any
$d=L$ term of $h_n$, and use §4 for the remaining ordinary
tail. This proves (3).

On normalized Haar measure $m$ of $\mathbb Z_3$, the second
series in (2) defines the density $h$ almost everywhere. To
check this, the preceding comparison in $L^1(m)$ needs no §4
since the integral of $W_d$ is small for every $d$. In
particular $h_n\to h$ in $L^1(m)$ with error $O_B(n^{-B})$.
Also $W_d\le3^d$, so for some $\eta>0$
$$
        \sup_n \|h_n\|_{L^{1+\eta}(m)}
             +\|h\|_{L^{1+\eta}(m)}<\infty
$$
by interpolation of the bounds on $W_d$ and summation. The
Haar assertion by itself specifies no value at an ordinary
integer. Those values throughout this note are the pointwise
limits from Diagonal.

[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[profile]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/PROFILE.md
