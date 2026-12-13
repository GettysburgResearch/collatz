# A correction bound below the log period of the standard cycle

**PROPOSED written theorem with a finite arithmetic certificate.**
Use $T(2u)=u$, $T(2u+1)=3u+2$. The log correction of a segment
of departures is the sum over its odd departures of
$a_x=\log(1+1/(3x))$. In particular a segment starting at x and
ending at $T^s x$ with q odd departures has log correction
$\log(2^s T^s x/(3^q x))$. We get the following two bounds.

* On **any segment of distinct states** all at least
  $X=4374\cdot2^{53}=39\,397\,489\,540\,237\,099\,008$, the log
  correction is **less than 0.058**. The same bound holds on
  the union of all cycles lying above that cutoff, counting
  every periodic state once. This uses only the elementary
  argument below and [check_ceiling.py](check_ceiling.py).
* **With the external finite input below**, the log correction
  before first arrival at one, for every start that ever
  reaches it, is **less than 0.284**, strictly below the log
  period $a=\log(4/3)$. Equivalently the residue
  $2^s/(3^q x)$ at first arrival is less than $e^{0.284}<1.329$.
  We do not establish the conjectured optimum at 993.

The external input is that **all** positive integers below X
reach one in at most 2480 steps of the unshortened map.
It would follow from the last confirmed delay record in
[Eric Roosendaal's table][D] and [source list][L], at
$46\,645\,791\,847\,966\,786\,687$, as reported by his
[status page][S]. We use that report as an assumption.
The local checker verifies the holder's delay only, **not**
maximality. The older [residues page][R] contains a conflicting
assertion of maximum delay 2426 below $10^{21}$, contradicted
by this holder alone. We do not use that assertion.

## 1. Why this matters for the trace

Take the external input in this section. Set
$t_k(x)=\sum_{j<k} a_{S^j x}$ for the map S between odd states
of T, and define the fixed open gap $I=(0.284,a)$.
For **every** positive odd x,
$$
 \boxed{\quad
     t_k(x)\in\bigcup_{m\ge0}(ma+I)\ \text{for some k}
       \quad\Longleftrightarrow\quad
     x\text{ eventually enters a nonstandard cycle}.\quad}       \tag{1}
$$
In the forward implication the cycle has already been entered
by date k. A simple path missing one forever stays at least X
and accumulates less than 0.058. A start reaching one has
correction at most 0.284 before that event, then gains only
integer multiples of a. On entering a different cycle, the
subsequence of whole laps has increment
$\sigma=n\log 2-p\log 3$ with shortcut period n and odd count p.
The number $\sigma/a$ is irrational by independence of
$\log 2,\log 3$ and $n/p\ne2$ as in [LATTICES §3](LATTICES.md).
Thus that subsequence visits the gap infinitely often.

In [TRACE](TRACE.md), all first-target log corrections have
closed support in $[0,0.284]$, since one cannot have passed one
before a first visit to a new odd target. This gives
$M=\Lambda$ already on $(0.284,\infty)$, and the standard
contribution on that ray vanishes on every translated gap
$ma+I$. All nonstandard periods together have total log
correction below 0.058. For [INVERSION](INVERSION.md) at
slope 2 this gives a **specified** gap where a test polynomial
can be centered, with no need for the separate closed support
input. The shift-averaged gap masses determine the full density
of starts falling into nonstandard cycles. In fact for weights
$b_y=a_y$, assuming TRACE's other inputs,
$$
   \lim_{J\to\infty}\frac1{J|I|}
           \sum_{m=1}^J M(ma+I)=\nu\sum_{C\ne\{1,2\}}d_C .
$$
Average each continuous periodic interval profile separately
by irrational rotation, then use TRACE's uniform tail bound.
Together these give detection, with the challenge still to
prove vanishing or otherwise control the gap masses.

## 2. A reciprocal budget

For the first bound take any finite segment $(x_i)$ of
distinct states above or at X. Write
$$
      H=\sum_{x_i\ \mathrm{odd}}1/x_i,\qquad
      E=\sum_{x_i\ \mathrm{even}}1/x_i .
$$
The same argument applies to any finite union of high cycles
on their periodic calendars. A single shift of the segment
gives
$$
      H+E\le(4/3+1/X)H+2/X ,                                     \tag{2}
$$
since the shifted mass equals $2E+\sum_{x_i\ \mathrm{odd}}
2/(3x_i+1)$, and the new endpoint is at least $X/2$.

We will majorize H by a first sum on odd states using five
**backward** odd departures. On the ternary grid modulo
$3^{j+1}$ define $A_j(y)=0$ if $3\mid y$. On its units let
$A_0=1$ and
$$
 A_j(y)=\max_{\substack{g\ge1\\2^g y\equiv1\ (3)}}
                 \frac{3}{2^g}A_{j-1}((2^g y-1)/3).
$$
This is well defined by induction. It is the largest ratio
$3^j/2^s$ possible for j past odd steps with gaps summing to s
and all states units, using just the trits. The certificate
checks the maximum by testing $g\le23$ and comparing to the
upper bound $3^j/2^{23+j}$ for larger g. At $j=5$ the ten
nonzero values are $243/2^g$ for $5\le g\le14$. Put
$$
       A(x)=A_5(x)+2^{-24}\mathbf1_{3\nmid x}.
$$
Following all odd states for five odd steps gives
$$
                H\le\sum_{x_i\ \mathrm{odd}}A(x_i)/x_i+6/X.       \tag{3}
$$
Indeed only the first odd state could be divisible by three,
and at most five at the end could lack five future odd steps.
For each remaining start v with fifth odd successor x,
$$
        \frac{1}{v}=\frac{3^5}{2^s x}
                     \exp\Big(\sum_{r=0}^4a_{S^r v}\Big)
              \le\frac{A(x)}{x}.
$$
The added $2^{-24}$ covers $(3/2)^5(e^{5/(3X)}-1)$.

## 3. Several disjoint charges on the same calendar

Put $M_0=3^6=729$, $K=6M_0=4374$, and
$n(x)=\lfloor\log_2(x/K)\rfloor$. At odd x, let $e(x)=1$
for $x\ge(4/3)K2^{n(x)}$ and zero otherwise. For any fixed
integer d the calendar
$$
                     i+n(x_i)-d
$$
is nondecreasing. It advances by zero at even states and by
$1+e(x_i)$ at odd states, exactly, since the threshold is even.
Thus for an odd departure at date i one may use the destination
$i+n(x_i)-d$, and also the next date if $e(x_i)=1$. For **each
fixed d** all these destinations are disjoint. On a cycle the
calendar advances by the period over one lap, so disjointness
holds modulo that period too.

Use the following integer weights of sum 100.

| d | 0 | 3 | 6 | 12 | 21 | 36 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| $w_d$ | 40 | 13 | 13 | 13 | 11 | 10 |

For current x, write $Q_j$ for the number of odd departures
before date j relative to x and put
$$
 \chi_j=2^j/3^{Q_j},\qquad
 B(x)=\sum_d\frac{w_d}{100}\big(\chi_{n-d}+e\chi_{n-d+1}\big)
 \quad(n=n(x),\ e=e(x)).
$$
Restrict to odd sources with $53\le n<10000$ omitting the
last 10000 dates of the segment. There is no terminal omission
on a cycle. For all needed j the true ratio $x/T^j x$ is at
least $(1-2^{-28})\chi_j$ by the correction formula. Thus,
with $\rho=22/100$ and $r=\rho/(1-2^{-28})$, disjointness gives
$$
          \sum_{\mathrm{restricted}}\rho B(x)/x\le r(H+E).
$$
Combining (2) and (3) yields
$$
  (1-r(4/3+1/X))H
       \le \sum_{\mathrm{restricted}}\frac{(A(x)-\rho B(x))_+}{x}
                    +10^{-12}.                                     \tag{4}
$$
Here $A(x)<8$. The terminal error is at most $80000/X$.
For the large-n omission use the elementary count in
[TRACE §3](TRACE.md). On $[2^l,2^{l+1})$ at most
$4\cdot2^{.99l}+l$ distinct states occur. Indeed omit the
last l dates and use injectivity of $T^l$ on what remains.
Images with at most $.6l$ odds are at most
$2\cdot3^{.6l}+(3/2)^l$, and the remaining starts are
at most $3^l2^{-.6l}$ by the binary parity bijection.
Consequently eight times the reciprocal sum for $l\ge10000$
is below $10^{-24}$. These errors and the boundary costs in
(2)–(3) fit inside the displayed allowance.

For $600\le n<10000$ positivity requires
$.22\cdot.4\chi_n<8$, hence $Q_n>(n-7)/1.585>.62n$.
Over the K periods of $2^n$ consecutive starts we have
$\sum_x 2^{Q_n(x)}=K3^n$. The contribution to (4) here is at most
$$
        8\sum_{n\ge600}(3/2^{1.62})^n<0.00017 .                    \tag{5}
$$

## 4. Finite certificate for the other terms

Here are details to reproduce the upper sum for $53\le n<600$
with the standard library script [check_ceiling.py](check_ceiling.py).
The calculation permits all binary parity words of length
$n+1$ beginning with 1, subject to the prefix condition below.
Write $x=u+2^{n+1}h$ with $0\le u<2^{n+1}$. One such word
determines u uniquely by the parity bijection, and for $e=0,1$
respectively, h ranges through
$$
             [3M_0,4M_0),\qquad [4M_0,6M_0).
$$
Use $1/x\le 2^{-n-1}/h$. The value of B is fixed by the word
and e, while $A_5(x)$ depends on the unknown trits of u.

### Ternary threshold weights

For each nonzero level v of $A_5$, the set of h modulo $M_0$
giving $A_5(x)\ge v$ is a translate of
$$
           \{2^{-n-1}y\bmod M_0:A_5(y)\ge v\}.
$$
List this last set as $h_0<\cdots<h_{p-1}$. The smallest
sum of representatives in $[0,M_0)$ over all translates is
$$
       z=\sum_i h_i+\min_i(iM_0-ph_i).
$$
A minimizing translate must contain zero, giving the formula.
For a block $[b,b+M_0)$ the harmonic weight of the translated
set is at most $p/b-z/(b(b+M_0))$ by the chord bound on $1/h$.
Add over the one or two blocks for e, obtaining $U_v$.
These upper bounds are decreasing in v as checked in the
script. For increasing nonnegative
$G(v)=(v+2^{-24}-\rho B)_+$ the weighted positive part over h
is thus bounded by
$$
                  \sum_{v>0} (U_v-U_{v^+}) G(v)
$$
by summing increments, with $U_{v^+}=0$ for the last level.
The value at a nonunit is taken to be zero.

### Binary prefix and suffix

Let $D=36$ and $m=n-D$. Count words on the first m bits by
their final odd count q. For $n<69$, at each prefix length
$j\le m$ impose the necessary bound
$$
          \chi_j\le(1+2^{-28})2^{n-53}
                    \begin{cases}4/3&e=0,\\2&e=1.\end{cases}
$$
This follows from $T^j x\ge X$ and the correction formula.
The prefix counts follow Pascal recursion with deletion of
violations. At $n\ge69$ simply use $\binom{m-1}{q-1}$.

On the remaining $D+1$ bits let $b_j$ count ones among
the first j of those bits, and write
$$
     B=\frac{2^m}{100\cdot 3^q}V,\qquad
     V=\sum_d w_d\left(\frac{2^{D-d}}{3^{b_{D-d}}}
                 +e\frac{2^{D-d+1}}{3^{b_{D-d+1}}}\right).
$$
Compute lower encodings $t\le 2^{64}V$ by starting at
$2^{64}e w_0$ and for $d=0,\ldots,D$ replacing each t by
both possible values
$$
           2^{64}(w_d+e w_{d+1})+\lfloor 2t/3^b\rfloor,
                   \qquad b=0,1,
$$
where absent weights are zero. At each update round down by
retaining the top twelve bits. This is Horner evaluation in
reverse suffix order. Every coefficient is nonnegative, so
the lower encoding suffices. Merge identical states with
their integer multiplicities. To sum $G(v)$ over all suffixes
at fixed q, use the cumulative count and cumulative sum of
encodings t up to the threshold where the positive part
vanishes. All operations, including the final bounds, are
integer or rational.

The output for this entire range, rounded **up**, is
$0.122213374$. With (4)–(5) this gives $H/3<0.058$, including
a strict uniform margin. Apply $a_x\le1/(3x)$, then exhaust
infinite simple paths and the full union of high cycles by
finite pieces. This proves the first assertion.

## 5. Small states

The same script checks the residue bound $1.25315$ through
all starts $x<2^{22}$ by exact powers of two and three.
Its log is below 0.2257. Take now the external delay input.
Before first arrival at one, all departures preceding the
first drop below X form a simple segment, giving less than
0.058. From that drop until the first value below $2^{22}$
the correction is at most $2480/(3\cdot2^{22})$. The small
check covers the rest. The total is below 0.284 as claimed.

[D]: https://www.ericr.nl/wondrous/delrecs.html
[L]: https://www.ericr.nl/wondrous/delays.txt
[S]: https://www.ericr.nl/wondrous/index.html#status
[R]: https://www.ericr.nl/wondrous/residues.html
