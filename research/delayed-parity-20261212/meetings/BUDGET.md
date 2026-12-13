# A universal half-unit bound on the log correction before repetition

**PROPOSED written theorem with elementary integer certificate.**
For $T(2u)=u$, $T(2u+1)=3u+2$ and $q_t(x)$ counting the
odd departures before t, write
$$
        R_t(x)=\frac{2^t T^t x}{3^{q_t(x)}x}
          =\prod_{\substack{0\le j<t\\ T^j x\ \mathrm{odd}}}
                            (1+1/(3 T^j x)).
$$
These are ordinary positive integers as inputs, and logs
without subscripts are natural. Then
$$
      \boxed{\quad x,Tx,\ldots,T^t x\ \text{distinct}
              \quad\Longrightarrow\quad
                          \log R_t(x)<0.498 .\quad}               \tag{1}
$$
There is no assumption on convergence of trajectories or
on a published verification. Also, on any segment of
distinct **departures** all at least X, or on the union
of all cycles lying at or above X counting each state once,
the sum over the odd departures v of $\log(1+1/(3v))$
satisfies the following bounds.

| X | Strict upper bound |
| --- | --- |
| $2^{26}$ | $0.2711$ |
| $4374\cdot2^{53}$ | $0.0460$ |
| $2^{71}$ | $0.0359$ |

This adapts [CEILING](../poles/CEILING.md), in particular
its disjoint calendars, harmonic superlevel bound and suffix
algorithm. The change is to transfer a variable amount of
reciprocal weight through **one** odd step and optimize
its net cost on the ternary classes. The second line improves
the elementary $0.058$ there. For (1) we work down to the
first line, with the remaining small states handled by a
binary tree. CEILING's stronger full bound $0.284$ before
first arrival at one uses an external maximum delay input.
We do not use it or obtain a bound below $\log(4/3)$ on
the entire first-arrival path.

## 1. Meetings and cycles

For every $x,t$,
$$
 \boxed{T^t x=T^t(5x)\ge3\quad\Longrightarrow\quad
            \text{the common integer lies on an extra cycle}.}   \tag{2}
$$
If both paths were simple, the ratio 5 would equal
$3^k$ times a quotient of corrections, hence lie in
$(3^k e^{-1/2},3^k e^{1/2})$ for an integer k.
This is impossible since $e^{1/2}<5/3<9/5$.
If either path has repeated, its final state is periodic.
The same proof applies to any two starts whose ratio belongs
to $[5/3,9/5]\,3^\mathbb Z$. In particular there are no
such synchronous meetings anywhere in escaping components.

Conversely, using the **analytic inputs** of
[AFFINE](AFFINE.md), every extra cycle gives a positive
lower density of x exhibiting (2)'s premise. In fact take
$x\le X$ at the single date $\lceil5\log_2 X\rceil$.
The two arms have, asymptotically, probability
$d_C^2/p_C>0$ of lying at the same state of any specified
cycle in component C with period $p_C$ by the joint phase
law there. The slopes 1 and 5 are in distinct classes.
Thus the finite witness is an exact test for existence
of an extra cycle under those inputs.

There is an independent elementary way to read (1).
A single observation $R_t(x)\ge5/3$ certifies that
$T^t x$ is periodic. On any trajectory that is eventually
periodic the product diverges by taking whole laps, each
containing an odd departure. Consequently an escape is
equivalent to never crossing this fixed threshold. At
the **first** crossing the observed state distinguishes
the standard and any extra cycle. We have no proof that
every input crosses, or that every crossing is on the
standard cycle.

## 2. A variable ternary weight

Take a finite segment of distinct departures at least X
or a finite union of high cycles. Write H and E for the
sums of $1/v$ on odd and even departures, respectively.
Comparing with the sum one date forward as in CEILING (2),
$$
                   H+E\le(4/3+1/X)H+2/X.                         \tag{3}
$$
Indeed the shifted sum is at most $H+E+2/X$ and at least
$2E+(2/3-1/X)H$.

Let $M=3^7$. Assign to each residue s modulo $M/3$ a
number $\lambda_s\in[0,64]$, zero at multiples of three.
The specific values used are the integers in
[potential.txt](potential.txt) divided by 1024, indexed by
the units in increasing order starting at one. Their only
role is as test values for the inequalities below. They were
obtained by approximately minimizing the sum of powers $3/2$
of positive parts in the next display, omitting rounding and
small allowances. The choices need not be optimal and
reproducing the optimizer is unnecessary for verification.

At a unit r modulo M let
$$
 \begin{split}
 C(r)&=\max\left(\frac{192}{2^{25}},
          \max_{\substack{1\le g\le24\\ 2^gr\equiv1\ (3)\\
                                      2^gr\not\equiv1\ (9)}}
          \frac3{2^g}\lambda_{(2^gr-1)/3}\right),\\
 A(r)&=\frac1{128}\left\lceil128\left(
       1-\lambda_r+C(r)+2^{-20}\right)_+\right\rceil .
 \end{split}                                                       \tag{4}
$$
Always reduce the subscript of $\lambda$ modulo $M/3$.
Take $A=0$ at nonunits. The table has $A\le16$.

We have
$$
              H\le\sum_{v\ {\rm odd}}\frac{A(v)}v+65/X .         \tag{5}
$$
Indeed split $1/v=(1-\lambda_v)/v+\lambda_v/v$
and send the second term to the next odd vertex.
Only the last term, costing at most $64/X$, could have
no recipient. There is at most one odd multiple of three,
necessarily the first odd state, at cost at most $1/X$.
For an odd predecessor u of v at gap g,
$3u+1=2^g v$, so
$$
               v\frac{\lambda_u}{u}
                     =\frac3{2^g}\lambda_u(1+1/(3u)).
$$
The term is zero at a nonunit u and otherwise at most
$C(v)+2^{-20}$ by (4), since $32/X\le 2^{-20}$.
This proves (5), with no boundary cost on whole cycles.

## 3. Forward charges

Put $K=6M$, $n(v)=\lfloor\log_2(v/K)\rfloor$.
The initial indices for the three cutoffs are 12, 51, 57
in the order of the opening table. At an odd v put
$e(v)=\mathbf1_{v\ge(4/3)K2^{n(v)}}$. Along a path the
calendar $i+n(T^i x)$ advances by zero on an even departure
and by $1+e(v)$ on an odd one. Indeed the doubling threshold
for $Tv=(3v+1)/2$ is determined by the displayed cutoff,
which is integral. Thus for each fixed d the destinations
$i+n(v)-d$, with also the next date if $e(v)=1$, are disjoint
on odd departures. On a cycle the calendar increases by the
period over a lap, giving disjointness also modulo that period.

Use the following weights, with all unlisted entries zero.

| X | $(d,w_d)$ |
| --- | --- |
| $2^{26}$ | $(0,50),(2,20),(5,15),(8,15)$ |
| Both larger cutoffs | $(0,40),(3,13),(6,13),(12,13),(21,11),(36,10)$ |

Write $n=n(v),\ e=e(v),\ \chi_j=2^j3^{-q_j(v)}$ and use
$$
           B(v)=\sum_d\frac{w_d}{100}
                         (\chi_{n-d}+e\chi_{n-d+1}).
$$
Restrict to $n<4096$ and omit the last 4096 dates of a
segment, without terminal omission for cycles. Then
all destinations are in the domain and for $j\le n+1$,
$$
   \frac v{T^j v}\ge(1-2^{-15})\chi_j,\qquad
                        R_j(v)\le 1+2^{-15},
$$
by $\log R_j(v)\le4096/(3X)$.
Put $\rho=26/100$, $r=\rho/(1-2^{-15})$.
Disjointness for each d gives
$\sum_{\rm restricted}\rho B(v)/v\le r(H+E)$.
Use (3) and (5) to conclude
$$
 \big(1-r(4/3+1/X)\big)H
 \le\sum_{\rm restricted}\frac{(A(v)-\rho B(v))_+}{v}
                  +\frac{16\cdot4096+300}X+10^{-7}.               \tag{6}
$$

For the large-n omission here, on each octave
$[2^l,2^{l+1})$ there are at most $4\cdot 2^{.99l}+l$
states by the elementary argument of CEILING §3. Omit the
last l dates of a finite segment. The others are mapped
injectively by $T^l$. With grade at most $.6l$ their
images are at most $2\cdot3^{.6l}+(3/2)^l$ by the affine
formula. The remaining count is at most $3^l2^{-.6l}$
by the parity bijection. Thus sixteen times the reciprocal
tail from $l=4096$ is below $10^{-7}$, as checked by a
geometric sum. All segment boundary costs fit in (6).


## 4. Certificate for the positive sum

The verifier [check_budget.py](check_budget.py) uses Python
integers and fractions. The following gives the details,
including the two cutoffs at which the count becomes coarser.
The only auxiliary data are the 486 freely chosen weights
in (4).

Let $D=\max\{d:w_d>0\}$. For $n<216$ write
$v=u+2^{n+1}h$ with $0\le u<2^{n+1}$. A binary parity
word of length $n+1$ starting with one determines u
by the parity bijection. We may overcount v below X
or not in the segment. For $e=0$ the h range is
$[3M,4M)$, for $e=1$ it is $[4M,6M)$.
Throughout use $1/v\le2^{-n-1}/h$.

**Ternary levels.** On any block $[b,b+M)$ of h with
$b=3M,4M$ or $5M$, the h residues supporting
$128A(v)\ge a$ are a translate of
$$
       \{2^{-n-1}r\bmod M:128 A(r)\ge a\}.
$$
If its sorted entries are $h_0<\ldots<h_{p-1}$ the
minimum over translates of their sum as representatives is
$z=\sum_i h_i+\min_i(iM-ph_i)$. A minimizing translate
must contain zero, so shift each entry in turn to zero.
The harmonic weight of this superlevel set is therefore
at most $p/b-z/(b(b+M))$ by the chord of $1/(b+y)$
on $[0,M]$. Sum these bounds over the one or two blocks
at e. Denote the resulting bound at each positive level
a of $128A$ by $U_a$. Assign weight $U_a-U_{a^+}$ to
that level, taking zero for $U_{a^+}$ beyond the top.
These differences, computed in units of $1/(60M^2)$,
are nonnegative. This procedure upper bounds the sum
for $(A-\rho B)_+$ by summation of increments, since
B depends only on the binary word and e.

**Prefix.** On the first $m=n-D$ dates count words by
final grade q, always starting with one. Through the
first sixteen n values at each cutoff impose, on every
prefix of length $j\le m$,
$$
       \chi_j\le(1+2^{-15})(4+2e)M2^{n+1}/X .
$$
Indeed $T^j v\ge X$ and we have the correction bound of
§3 for this length. A right hand side below one may be
enlarged to one. Count via Pascal addition deleting
violations. For later n use $\binom{m-1}{q-1}$.

**Suffix.** On the last $D+1$ bits let $b_i$ count ones
on their first i positions. Then
$$
 B=\frac{2^m}{100\cdot3^q}\,V,\qquad
 V=\sum_d w_d\big(2^{D-d}3^{-b_{D-d}}
                   +e\,2^{D-d+1}3^{-b_{D-d+1}}\big).
$$
Use the reverse Horner algorithm of CEILING §4.
Start at $2^{64} e w_0$, then for $d=0,\ldots,D$
replace each t by both
$$
      2^{64}(w_d+e w_{d+1})+\lfloor 2t/3^b\rfloor,
                        \qquad b=0,1.
$$
Round down at each step retaining the leading twelve
bits and merge equal values with multiplicity. The final
t is at most $2^{64}V$ for that word. For each q and a
the sum of positive parts using this lower value can
be evaluated using the count and sum of all t up to
the positivity cutoff. Multiply by the prefix counts,
the weights above and $2^{-n-1}$, rounding the upper
contribution per $(n,e)$ up to units of $2^{-40}$.

**Coarser ranges.** For $216\le n<600$ positivity at
level a requires
$$
                    a/128 > \rho\cdot0.4\,\chi_n .
$$
For each qualifying grade q count the $\binom{n-1}{q-1}$
initial length-n words with that grade starting with
one, allowing the last bit arbitrarily. At level a
use the full $a/128$ and its multiplicity in the ternary
table. Bound the weight of each residue over the three
blocks by $(1/3+1/4+1/5)/M=47/(60M)$. Include $2^{-n}$
after allowing the last bit, and round up once per n.
For $n\ge600$ positivity implies $\chi_n<2^8$ since
$A\le16$. Hence $q_n>(n-8)/\log_2 3>.62n$.
Over all $K2^n$ starts at this scale the sum of
$2^{q_n}$ is $K3^n$ by the parity bijection. The total
cost for this remaining range is at most
$16\sum_{n\ge600}(3/2^{1.62})^n$, using $0.9761$
as an upper bound on the ratio.

Here are the resulting bounds in billionths rounded up.
The last column uses (6), dividing by three for the
log correction, since $\log(1+1/(3v))\le1/(3v)$.
There is strict margin in the stated table, so infinite
paths or unions can be handled by exhaustion.

| X | Positive sum for $n<600$ | Log correction |
| --- | ---: | ---: |
| $2^{26}$ | 529803883 | 270982917 |
| $4374\cdot2^{53}$ | 89143351 | 45651937 |
| $2^{71}$ | 69109084 | 35430207 |

## 5. Completing the elementary verification

Put $Y=2^{20}$. The verifier first checks
$R_{r_1(x)}(x)\le1.25315$ at every $x<Y$ through
first visit to one. Compute the two clocks by induction,
directly stepping from x until a smaller integer, and
adding its stored pair. Compare using powers of two
and three. The log is below $0.2257$ by a positive
finite Taylor sum.

For $Y\le x<2^{26}$ the verifier proves that within
1026 steps some value is at most $x/2$. A node
$(r,u,a,h)$ with $h=2^t$ describes all $x=r+hj$,
$0\le r<h$, satisfying $T^t x=u+aj$ on that cylinder.
The initial node is $(0,0,1,1)$, allowing $T(0)=0$.
The slope a stays odd. Split by $j\bmod2$, taking
$T(u),T(u+a)$ as the new intercepts and multiplying
the slope by three on the odd branch and one on the
even branch. If $2a<h$ and
$$
               2uh\le Y(h-2a)+2ar ,
$$
then $2T^t x\le x$ for the entire part above Y.
Otherwise continue until $h=2^{26}$ where the only
possible x is r. Here try up to 100 blocks of ten
steps using the exact affine rule on residues modulo
1024. This proves the claimed finite descent.

Starting below $2^{26}$, partition by octaves
of the **running minimum** until first going below Y.
On first entering an octave
$[Z,2Z)$ of the minimum, the first state there halves
within 1026 steps, hence the minimum leaves this octave
within those steps. During its stay every departure
is at least Z. This gives total log correction at most
$$
              \sum_{j\ge0}\frac{1026}{3Y2^j}
                          =\frac{2\cdot1026}{3Y}.
$$
In particular all starts below $2^{26}$ reach one.

On a simple path use the high estimate until first
dropping below $2^{26}$ if this happens. Continue
with the preceding bounds until one, extending for
an upper bound if the observed segment ends sooner.
A path entering one from another integer has already
visited two and cannot continue past one while simple.
A path starting at one itself has at most one simple
step with correction $\log(4/3)$. Thus the bound in
(1) follows from
$$
             0.2711+0.2257+\frac{2\cdot1026}{3Y}
                           <0.498 .
$$
