# A balanced parity word with one prescribed record date

**Proposed written theorem, with stated inputs.** Read a single
balanced binary word of length $2g$. Ask for the first maximum of
one integer score at **exactly** date $2g-b$. The harmonic mass
of this event at ordinary starts recovers the density of all
failures, even if b grows arbitrarily slowly. One extra test of
the last b bits separates escapes from extra cycles. No terminal
integer, future iterations, or visit to a known state is tested.

We give two normalizations. One counts in a short multiplicative
range around $(4/3)^g$. The second uses one complete binary period
and subtracts an explicit multiple of its ordinary count. The
same result holds for the **entire distribution of the last b
bits in total variation**. An upper bound that would imply
Collatz remains open.

## The test

Let $T$ be the shortcut, $Q_i$ the number of odd departures
in its first i steps, and put
$$
 n=2g,\quad R=(4/3)^g,\quad P_g=4^{-g}\binom{2g}g,\quad
 \nu=\log2-\tfrac12\log3,\quad D_i=22i-35Q_i .
$$
Take integers $b\to\infty$, $b=o(\sqrt g)$, and $t=n-b$.
Write $\mathcal H$ for the event
$$
       Q_n=g,\qquad
       \min\operatorname{argmax}_{0\le i\le n}D_i=t .              \tag{1}
$$
For a test f of the last b bits w define
$$
 \begin{split}
 L_g(f)&=\frac1{P_g}
       \sum_{\substack{R2^{-b}\le x\le R2^b\\\mathcal H}}
                  \frac{f(w)}x,\\
 C_g(f)&=\frac1{P_g}
       \sum_{\substack{1\le x\le4^g\\\mathcal H}}
                  f(w)\left(\frac1x-\frac{g\log3}{4^g}\right).
 \end{split}                                                       \tag{2}
$$
All logarithms without subscripts are natural. Use these tests
$$
 \begin{split}
 f_{\rm all}(w)&=1,\\
 f_{\rm esc}(w)&={\bf1}\left\{\max_{1\le i\le b}
          3^{Q_{t+i}-Q_t}2^{-i}>\sqrt b\right\},\\
 f_{\rm cyc}(w)&=1-f_{\rm esc}(w).
 \end{split}
$$
Then for each of these three tests
$$
                 L_g(f),\ C_g(f)\ \longrightarrow\ \nu d_f ,       \tag{3}
$$
where $d_f$ is respectively the natural density of starts missing 1,
escaping to infinity, or entering a cycle other than the standard
pair. Each density is positive if its set is nonempty. In
particular a zero lower limit in (2) for $f=1$ suffices for full
convergence. If $b/\log g\to\infty$ the subtraction in $C_g$ can
be omitted. One may for example take $b=\lfloor g^{1/4}\rfloor$.

For comparisons, [PEAKS](../coordinator/PEAKS.md) uses the same
balanced count at a heaviest endpoint, and
[PR 237, SHARP](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/records/SHARP.md)
uses the state at a score maximum and an interval test. Here the
record date itself is prescribed and the grade is central at the
**later** date. The subtracted term in (2) uses $g\log3$ even
though the log length of the full binary period is $g\log4$.

## The stronger statement and inputs

Say that a b-bit word is admissible if $D_i\le0$ at all its
prefixes. Write $w_b(u)$ for the first b shortcut bits at u and
$$
              E=\{u\ge3:\ w_b(u)\text{ admissible for all b}\}.
$$
For $|f|\le1$ **arbitrary**, both expressions in (2) equal
$$
                 \sum_{u\in E}\frac{\lambda_u}u f(w_b(u))+o(1)     \tag{4}
$$
with uniform error. The $\lambda_u$ are the masses in
[PR 231, RECORD_CONES, (1)–(7)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
We use its proposed estimates and dependencies, specifically
the following facts. For a strict record prefix of length t
and grade k ending at $u\ge3$, write $\beta$ for the affine
intercept and $S=2^t3^{-k}$. Then
$$
 x=S(u-\beta),\quad 0\le\beta\le C_0,\quad x\ge c_0 S u .
$$
With $K(t,k)=2^{-t}\binom tk$, summing over just this cell gives
$$
 V_u(t,k)=\sum u/x=\lambda_u K(t,k)+O(1/t),\qquad
                 \lambda_u\asymp {\bf1}_{3\nmid u}.               \tag{5}
$$
Here $C_0,c_0>0$ are absolute. The density of the failures, or of
any union of their components, times $\nu$ is the corresponding
sum of $\lambda_u/u$ on E. This sum is absolutely convergent.
The extra input for the centered full-grid formula is specified
below.

To pass from (4) to (3), for a fixed bounded orbit the multipliers
$3^{Q_i(u)}2^{-i}$ are bounded by $T^i u/u$. For a fixed escaping
u, simple-path packing gives
$$
            T^i u\le C u\,3^{Q_i(u)}2^{-i}
$$
by bounding the sum of log losses. Among the first b iterates
on this escaping ray there are b distinct positive integers.
Thus the maximum multiplier is at least $b/(C u)$, eventually
larger than $\sqrt b$. Dominated convergence in (4) gives (3).

## The short range

The record condition in (1) means exactly a strict record at t
followed by an admissible word. The state $u=T^t x$ is at least
three for $b\ge2$, since 2 starts even and $D_2(1)=9$.
Put $q=Q_b(u)$ and $A=3^q2^{-b}$. The required prefix grade is
$k=g-q$, and
$$
          S=R A,\qquad
          \frac{K(t,g-q)}{P_g}=1+o(1)                              \tag{6}
$$
uniformly in q by $b=o(\sqrt g)$ and the central binomial
estimate. From (5), after division by $P_g$ the whole cell has
reciprocal sum $O(1/u)$. Its uncut mass is
$(\lambda_u+o(1))/u$.

For a fixed u, all members of this cell are within the short
range for large g if $w_b(u)$ is admissible. Indeed
$A\ge 3^{22b/35}2^{-b}$ and $A\le(3/2)^b$, so this follows
from the two bounds on x above. Admissibility at fixed u
eventually agrees with membership in E.

Any u that can occur in the short range satisfies
$u\le c_0^{-1} 2^{2b}$. Uniformly even up to $2^{3b}$ the sum
of $1/u$ on admissible $u>B$ is $O(B^{-\delta})$ for some
absolute $\delta>0$. Indeed in $[2^l,2^{l+1})$ test the first
$r=\min(l,b)$ bits, whose odd count must reach $22r/35$.
By the binary parity bijection and the fair binomial tail
this costs $O(e^{-cr})$ in reciprocal mass. Here $r\ge l/3$,
and summing the geometric tail proves the assertion. Truncating
to finitely many u proves (4) for $L_g$. The same proof works
on the full period with the additional cutoff $u\le2^{3b}$.
## Why the centering on the whole period is $g\log3$

For a trit a define the strict legal mass
$$
       U_a(t,k)=
       \sum_{\substack{\text{strict records of length }t,\ \text{grade }k\\
                           \text{legal at }a}}
                  3^k2^{-t}.
$$
Legality means $\beta\equiv a\bmod3^k$. At a positive integer
target every such word decodes to an actual start. We will use
this consequence of
[PR 231, TERNARY_TRACE, §1, (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md)
and its signed trit input. For all k and $t=2g-b$, uniformly,
$$
 \frac{U_a(t,k)}{P_g}\ll1,\qquad
 \sup_{a\equiv a'\bmod3^d}
      \frac{|U_a(t,k)-U_{a'}(t,k)|}{P_g}
                         \ll_M(1+d)^{-M}                            \tag{7}
$$
for every fixed M. Indeed that note gives $U=K*J$ after taking
total masses, with $\sum_{s,l}(1+s)^N|J_a(s,l)|$ uniformly bounded
for each N. The terms with $s\le d$ agree at the two targets.
For $s\le t/2$ the factor $K(t-s,k-l)/P_g$ is bounded, and
for $s>t/2$ it is $O(\sqrt{1+s})$. This proves (7).

Write $\overline U$ for the trit Haar mean. Each word in the
cell has legality probability $3^{-k}$, so $\overline U(t,k)$
is precisely the fair probability of a strict record of
length t and grade k. Let
$$
 p=\frac1{4^g P_g}\sum_{\substack{1\le x\le4^g\\\mathcal H}} f(w).
$$
The bijection on a full period gives
$$
 p= 2^{-b}\sum_{w\ {\rm admissible}} f(w)
                     \frac{\overline U(t,g-\#1(w))}{P_g} .         \tag{8}
$$
In particular $|p|\ll e^{-cb}$ by (7) and the binomial tail.

For $u>2^{3b}$ the prefix mass $V_u(t,k)/P_g$ differs from
$U_u(t,k)/P_g$ by $O(1/u)$, using $u/x=S^{-1}u/(u-\beta)$,
the bounded mark and (7). With the further factor $1/u$ the
total cost is $o(1)$. The source cutoff $x\le4^g$ is
$u-\beta\le3^g/A$. Replace it by $u\le3^g$.
Any change lies between $3^g2^{-b}$ and $3^g2^b+C_0$, hence on
$O(1+b)$ octaves. There the absolute cost is $O((1+b)e^{-cb})$
by the same admissibility test, since each whole octave contains
complete b-bit periods.

We are left with the harmonic sum on $2^{3b}<u\le3^g$ of
$$
    J(u)={\bf1}_{w_b(u)\ {\rm admissible}} f(w_b(u))
                           \frac{U_u(t,g-Q_b(u))}{P_g}.
$$
On an octave of index $l\ge3b$ replace the trit function by
its averages at depth $d=\lfloor l/5\rfloor$. The resulting
bounded function has period $2^b3^d\le2^{0.66l}$, and mean
exactly p by coprimality and (8). By (7) and summation by parts
the error from using p in the harmonic sum on any portion of
this octave is $O((1+l)^{-3}+2^{-0.34l})$. Summing gives
$$
   \sum_{2^{3b}<u\le3^g}\frac{J(u)}u
        =p(g\log3-3b\log2)+o(1)=pg\log3+o(1).
$$
This cancels exactly the principal term subtracted in (2),
proving (4) for $C_g$. It also proves the assertion about
$b/\log g\to\infty$.

## An unweighted version forcing a proportional mark

This version uses a variable final duration and **only the
parities** to test a first crossing. Keep $b,R,n,P_g$ as
above, now take $t=\min\operatorname{argmax}_{0\le i\le n}D_i$
from the word, and put
$$
      A_i=3^{Q_i-Q_t}2^{t-i}\quad(t\le i\le n).
$$
For fixed $K>0$ let $N_g(K)$ count
$$
        1\le x\le K R b,\qquad Q_n=g,\qquad
                 A_i<b\ (t\le i<n),\qquad A_n\ge b .              \tag{9}
$$
There are no restrictions on visits, no unbounded searches
and no future bits. Then:

* If every trajectory is bounded, for every fixed K we have
  $N_g(K)=0$ eventually.
* If one escapes, then $N_g(K)\asymp_K R b P_g$ for every
  sufficiently large fixed K, and
  $$
        \lim_{K\to\infty}\liminf_{g\to\infty}
                    \frac{N_g(K)}{R b P_g}=\infty .
  $$
* For every fixed K, at sufficiently large g **all** counted
  arrivals have $y=T^n x\asymp_K b$, are escaping and have
  $$
      c_K\le\frac{\beta}{y}=1-\frac{x}{Ry}\le 1-c
  $$
  for positive $c_K$ and absolute $c$. Here $\beta$ is the
  intercept of the entire path through n. This places the
  test in the proportional range beyond
  [SATURATION](SATURATION.md).

To prove this set $u=T^t x$ as before. The suffix length
$j=n-t$ is at least $\log_{3/2} b$. Thus $u\ge3$, and
$x\ge c_0 R A_n u$ gives $u\le K/c_0$. For each of these
**finitely many** integers u, j has to be the first time its
own forward multiplier reaches b. A bounded orbit has bounded
multipliers. A u outside E admits only bounded suffix lengths.
These observations together prove the zero assertion and the
escape requirement.

For any fixed escaping u in E the crossing exists with
$j=O_u(b)$ by the same packing and distinctness argument used
for (3). At the crossing $b\le A_n<3b/2$, and
$A_n u\le y\le C A_n u$ by packing. The first departure from
u is odd by admissibility, so the full product
$x/(Ry)$ is at most $3u/(3u+1)$ and at least c by simplicity.
This gives the mark bounds.

For this fixed u and j take the prefix cell of length $n-j$
and grade $g-Q_j(u)$ ending at u. Its entire source interval
is eligible in (9) whenever $K\ge2u$, since $x\le R A_n u$.
The suffix is admissible, so the first maximum is exactly at
the indicated cut. Since $j=o(\sqrt g)$, (5)–(6) give the
cell reciprocal sum $(\lambda_u+o(1))P_g/u$. On the cell
$c_0 R b u\le x\le 3Rbu/2$. Thus each fixed unit root supplies
$\gg R b P_g$ starts with **absolute** implied constant. Each
fixed u contributes $O(RbP_g)$ even if its cell is truncated.
Different roots are disjoint by the first maximum rule.

There are arbitrarily many different unit roots in E on a
single escaping path. The score tends to minus infinity there
by PR 231, RECORD_CONES §1. Start at any late date and take a
future maximum including that date. The resulting state lies
in E, is odd by the next step, and is a trit unit since the
path has already had an odd step. These dates go arbitrarily
far and the states are distinct. Taking any finite number
before increasing K proves the divergence assertion.

## Checks

Run `python -B check_cut.py` to compare direct enumeration with
the factorization by record cells and to verify the separate
fair count used for the centering. The finite checks are
independent of the asymptotic estimates.
