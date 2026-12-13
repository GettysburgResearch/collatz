# Two independent walks for a pair with one common summation variable

**PROPOSED written theorem.** This is a transfer in total variation.
The labels can include both clocks, the complete future path from
a threshold, and a separate symbol for nonarrival. It keeps the
two arms' common real variable. Discarding that variable in this
statement would in general be wrong.

Use the shortcut $T(x)=(3^e x+e)/2,\ e=x\bmod2$ and all notation
of [FOUR](FOUR.md), including $\mu=1-\tfrac12\log_2 3$.
On arm i let $H^i_{t,q}(x)$ be any deterministic countable-valued
label, for integers $x\ge1,\ t\ge0,\ 0\le q\le t$, satisfying
$$
 H^i_{t,q}(x)=H^i_{t+1,q+e}(Tx)\qquad (x>Y).                       \tag{1}
$$
Use an arbitrary common dummy convention for exceptional
nonpositive floors. Write $L_1=\log_2 A,\ L_2=\log_2 B$,
$L=\min L_i$, with $|L_1-L_2|\le L^{3/5}$.
Choose $M$ sufficiently large with $L\ge2M$ and $1\le Y\le2^{M/3}$.

Independently on the two arms run the walks
$$
     W^i_t=L_i-t+\gamma S^i_t,\qquad
     S^i_t=\sum_{j\le t}\epsilon^i_j,\qquad
     \gamma=\log_2 3
$$
with independent fair bits. Stop them at the first times
$\tau_i$ with $W^i_{\tau_i}\le M$. Write $V_1=V,\ V_2=1-V$ for
one independent real uniform $V\in[0,1]$. For an absolute $c>0$,
$$
 \boxed{\displaystyle
  d_{\rm TV}\left(
    {\cal L}\left(\left(H^i_{0,0}(\lfloor 2^{L_i}V_i\rfloor)\right)_i\right),
    {\cal L}\left(\left(H^i_{\tau_i,S^i_{\tau_i}}
                 (\lfloor 2^{W^i_{\tau_i}}V_i\rfloor)\right)_i\right)
                   \right)\ll M^{-c}.}                             \tag{2}
$$
Total variation is the supremum on events in the full joint label
space. The error has no dependence on the alphabet, on how large
the two initial heights are above M or on the labels below Y.
For example take the first integer at most Y and the exact pair
of clocks there, using a cemetery state on a miss. For this
example (2) does not alone give independence. The clocks can
retain information on the sizes of $V_i$.

The inputs are FOUR and
[PR 231, RANGE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
with their stated dependencies. The joining step adapts
[PR 230, INDEPENDENCE §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
We average a short integer translation instead of requiring
a simultaneous joining of every integer between two positions.

## 1. One stage

Start at arbitrary current times and counts and relabel them zero
in (1) by adding them to all subsequent indices. Denote the current
logs by $l_i$ and their minimum by K. Assume
$|l_1-l_2|\le K^{3/5}$ and $K\ge M$. Apply the rule of FOUR §1
to the current scales, choosing $n_i=n+O(K^{2/3})$ within that
lemma's allowed shifts. In (2) replacing the original labels at
this stage by the labels after **exactly** $n_i$ steps of the
independent walks has cost
$$
 \begin{cases}
 O_\eta(K^{-b_0\eta}) & n=\lfloor K/20\rfloor,\\
 O(K^{-b_1})          & n=\lfloor K^{1-\eta}/100\rfloor
 \end{cases}                                                       \tag{3}
$$
for absolute $b_0,b_1>0$. The starting indices may differ.
In particular the cost in the second line can be taken with
exponent independent of small $\eta$.

### Binning the counts

In the actual experiment take $V=U+Z$ as in FOUR. Its law differs
from uniform by $O(w)$ in total variation. Use this same convention
in the independent experiment. Take $\beta=c_0\eta$ or $c_1$ from
FOUR, decreasing these to at most $1/100$. Choose
$\alpha=\beta/10$. On each arm keep counts within
$K^{1/2+\alpha}$ of $n_i/2$, losing negligible probability by
Hoeffding. Divide that range into integer bins of width at most
$D=\lfloor K^{1/2-\alpha}\rfloor$, taking $O(K^{2\alpha})$ bins.
Use j for the **upper** endpoint of the occupied bin on the arm
under discussion. Replace its label by
$$
         H_{n_i,j}\left(
          \left\lfloor 3^j2^{-n_i}2^{l_i} U_i\right\rfloor+R
                         \right),                                  \tag{4}
$$
where $U_1=U,\ U_2=1-U$ and R is an independent integer uniform
on $[0,P)$, $P=2^{\lceil K^{9/10}\rceil}$. Use fresh R on each arm.
For these modified labels the total variation cost of the comparison
is $O(K^{4\alpha-\beta})$ by FOUR (1), summing over the bin
rectangles before integrating over U. The replacement on either
side remains to be justified in total variation.

### Actual positions

Drop the arm index. Let $x=\lfloor 2^l V_i\rfloor$, $t=n_i$,
$i'=Q_t(x)$ and $z=T^t x$. Except with negligible probability the
label equals $H_{t,i'}(z)$ by (1), since $V_i\ge2^{-K/10}$
and $T^s x\ge x/2^s$. Put $h=j-i'\in[0,D]$. By FOUR (3)
and its marginal proof, outside probability $O(K^{-5})$,
$$
 \left|3^h z-\left\lfloor3^j2^{-t}2^l U_i\right\rfloor\right|
                                  \le 2^{2K^{4/5}} .               \tag{5}
$$
Indeed the additive part is at most $3^D K^{20}$, and
$3^j2^{-t}2^l w\le2^{K^{4/5}+O(K^{2/3}+K^{1/2+\alpha})}$.
Translating a uniform interval of length P by the difference in
(5) costs negligible variation. It suffices to compare
$H_{t,i'}(z)$ and $H_{t,j}(3^h z+R)$.

Return to uniform V at cost $O(w)$. Fix R and condition on the
low t bits of x. Apart from a marginal endpoint rounding of
$O(2^{-l})$, the remaining part is uniform on an interval of
length $\asymp 2^{l-t}$, and z has odd slope $3^{i'}$ in that
part. Thus z modulo $2^u$, $u=\lfloor K/4\rfloor$, is uniform
up to exponentially small error. RANGE (4) bounds the probability
of failure to join through u steps in **both** state and absolute
odd count by
$$
        O\left((1+D+\sqrt{\log(2+P)})/\sqrt u\right)
                              =O(K^{-\alpha}).
$$
The event of an exact counted join is determined by these u
bits. On a tie of the absolute counts the coefficient of the
unread input in the difference of the two states vanishes.
Both paths stay above Y during this comparison, off the
already discarded end region, using just the halving bound.
A join therefore gives equality of labels by (1). This proves
the replacement, with no sum over all possible R or over grades.

### Independent positions

On this arm write $i'=S_t$ and $z=\lfloor 3^{i'}2^{-t}2^l V_i\rfloor$.
The argument for (5) works with the additive error replaced by
rounding. With V uniform, conditional on the counts, z is uniform
up to the last partial cell on an interval long enough to apply
the same RANGE estimate. This proves (3) with positive absolute
exponents by the union bound over the two arms. None of these
individual comparisons assumes the other arm independent of
the first.
## 2. Repetition with a moving slope

Choose $\eta$ fixed so small that $2\eta<b_1$. While
$K>M+M^{1-\eta/2}$ choose n by FOUR, except that if
$\mu n>K-M-M^{3/4}$ truncate n to
$\lfloor(K-M-M^{3/4})/\mu\rfloor$. Take
$$
        n_i=n+\operatorname{nint}((l_i-K)/\mu).
$$
This fits the allowed shifts at large K. Truncation can occur
only for $K\asymp M$ on a long step. It costs just one extra
application of (3) with some positive power of $1/K$. Indeed
$n\gg K^{1-\eta/2}$ there. In FOUR §4 the first V dates now
cost $O(K^{-\eta/2})$ in (2) after division by n. In the
deletion estimate use $K^{1/2-3\eta/8}$ in place of
$K^{1/2-\eta/4}$, still smaller by a power than $\sqrt n$.
The other estimates are unchanged. Choose the bin exponents
in §1 for this reduced rate.

With probability $1-O(\exp(-cK^{1/10}))$, both realized new
logs are within $K^{11/20}$ of $K-\mu n$, by the binomial
tails. With this same error both walks stay above M through
the step by the maximal version, since their mean log paths
stay above M by at least a constant times $K^{3/4}$ when
$K\asymp M$, or a constant times K otherwise. Discard the
exceptions. This preserves the difference hypothesis and
ends the procedure after any truncated step. In each dyadic
range of K there are $O(1)$ long steps and $O(K^\eta)$ short
ones since the minimum log decreases by at least $\mu n/2$.
The errors in (3) and all exceptions sum to $O(M^{-c})$
for some absolute $c>0$.

This iteration uses a triangle inequality between probability
measures, replacing each new integral by a mixture of integrals
at the new parameters. Given the synthetic past, V is **fresh
uniform in that integral** and the two walks still have
independent unused bits. The decisions of how far to read each
tape use only the already read portions of the two tapes.
In particular the walks may be pre-sampled independently in
full before all these decisions.

## 3. Last steps

The remaining logs are in $[M,M+2M^{1-\eta/2}]$.
Continue each independent walk to its first crossing of M.
The remaining number t of steps on either arm is at most
$C_\mu M^{1-\eta/2}$ except with exponentially small probability
in a positive power of M. With the same qualification its
count j differs from $t/2$ by at most $M^{1/2-\eta/8}$.
Both statements follow from Hoeffding, allowing a union
over all possible t. These choices are independent of V.
For each such pair $(t,j)$ we may replace
$$
 H_{0,0}(x),\quad x=\lfloor 2^l V_i\rfloor,\qquad\text{by}\qquad
          H_{t,j}(\lfloor3^j 2^{l-t}V_i\rfloor)
$$
at a cost $O(M^{-c})$ in probability of inequality, using
the current indices as origin.

Indeed condition on the fractional part of $2^l V_i$ and
the low t bits of x. Apart from the last partial unit, write
$x=2^t a+b$ with a uniform on an interval of length
$\asymp 2^{l-t}$. The two positions at date t are
$$
            3^{Q_t(b)}a+T^t b,\qquad
            3^j a+\lfloor 3^j (b+\{2^l V_i\})/2^t\rfloor .
$$
Here we allow $T(0)=0$ for this calculation only. Outside
a negligible event $|Q_t(b)-t/2|\le M^{1/2-\eta/8}$.
The lower-grade arm has odd slope and the higher one is
$3^h$ times that arm plus an offset, with
$h\le 2M^{1/2-\eta/8}$ and log of two plus the absolute
offset $O(t+1)$. Apply RANGE (4) for $\lfloor M/4\rfloor$
further dates as in §1. Halving alone keeps everything above
Y off $V_i<2^{-M/10}$. This proves the replacement. Its
union bound over the arms needs no independence of their
real coordinates. Accounting for the discarded events and
using that on all other branches there was no earlier
crossing proves (2).
