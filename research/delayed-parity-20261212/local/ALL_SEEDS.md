# A threshold for the union over exponentially many seeds

**PROPOSED written theorem.** Use the unrestricted affine
maps $F_0(x)=x/2$, $F_1(x)=(3x+1)/2$. Write
$F_w(x)=2^{-n}(3^q x+C_w)$ on a length-n word with
q ones, using the usual chronological composition.
For a positive integer A let
$$
   \mathcal U_n(A)=
       \{F_w(a): |w|=n,\quad a\in\mathbb Z,\quad 0\le a\le A\}
                        \ \cap\ \{u/2^n:u\text{ odd}\}.
$$
We count **distinct** outputs of exact denominator
$2^n$ from all these seeds. Write
$H(p)=-p\log p-(1-p)\log(1-p)$ with natural logs, and
$$
 \begin{split}
        H(p_*)&=p_*\log3,\qquad p_*\in(1/2,1),\\
        c_*&=\log2-p_*\log3,\qquad
        \theta=\frac{\log(p_* /(1-p_*))}{\log3}.
 \end{split}
$$
Here $p_*=0.609089\ldots$ and $c_*>0$. Indeed
$p_*<\log_3 2$ since entropy has its strict maximum
at $1/2$. Let $R$ be the limit of independent fair
affine bits applied to zero with first bit outermost.

Take $\log A_n/n\to c\ge0$ finite. For $0\le c<c_*$
and any fixed real interval I including the whole line,
$$
 \boxed{\displaystyle
  \frac{\sqrt n}{2^n}\#(\mathcal U_n(A_n)\cap I)
           \ \longrightarrow\
      \frac{\Pr(R\in I)}{\sqrt{\pi(1-c/c_*)}} .}                  \tag{1}
$$
The exponential rate for all c is
$$
 \boxed{\displaystyle
       \frac1n\log\!\left(\frac{\#\mathcal U_n(A_n)}{2^n}\right)
                      \ \longrightarrow\ (c-c_*)_+ .}           \tag{2}
$$
For $c_*<c<\log2$, on every bounded interval in
the positive real line, the union misses only $o(2^n)$
of the grid points with odd numerator prime to three.
It contains at most $o(2^n)$ further points there.
In particular its limiting fraction of the grid in
an interval of positive length is $2/3$.

At $c=c_*$, the left side of (1) tends to infinity
on the whole line by monotonicity. For a sharper upper
bound let $\lambda<1/(2(1+\theta))$. Then
$$
 A_n\le e^{c_* n} n^\lambda\quad\Longrightarrow\quad
 \limsup_n\frac{\sqrt{\log n}}{2^n}\#\mathcal U_n(A_n)
       \le \frac{1}{\sqrt{\pi(1/(2(1+\theta))-\lambda)/c_*}} .   \tag{3}
$$
We do not give a matching lower bound at the threshold.

**Inputs and comparison.** The subexponential case and a
small positive exponential range for an order bound are in
[PR 232, DYADIC_CORES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md).
Its §3 gives a family of moment bounds on the high
initial part. We optimize that calculation with a
bounded correction at the critical tilt. For the
converse we use [TILTED](../trits/TILTED.md) and
[FUSION](../probe/FUSION.md), as well as
[PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md)
through DYADIC_CORES §1. All stated dependencies of
these inputs are included. Compare [POSTERIOR](../trits/POSTERIOR.md)
on **one random seed**, with its different critical
exponent $\nu=\log2-(\log3)/2$.

[Finite checks](check_seeds.py) cover the tilted identity,
the grid inversion and the translated pair construction.

## 1. An estimate while the real value stays large

Let $x_i$ be the real affine walk from $0\le x_0\le A$.
For every $\epsilon>0$ there is a sufficiently large
fixed integer B such that for all $t\ge1$, $Y\ge B$,
$$
 \Pr_{1/2}\{x_i\ge B\ (0\le i\le t),\ x_t\ge Y\}
       \ll_\epsilon t^{-1/2+\epsilon} e^{-c_*t}
                       (A e^{-c_*t}/Y)^\theta .                  \tag{4}
$$
Subscripts on probabilities indicate the parameter
for independent Bernoulli bits.

Use the law with parameter $p_*$ for the calculation.
For the word of t bits $e_0,\ldots,e_{t-1}$ let
$q=\sum e_i$ and
$$
       D=(q-p_*t)\log3,\qquad
       V=\sum_{i<t} \log(1+e_i/(3x_i)).
$$
We can assume $x_0\ge B$. Then
$$
            x_t=x_0\exp(-c_*t+D+V),\qquad
  \frac{\Pr_{1/2}(w)}{\Pr_{p_*}(w)}=\exp(-c_*t-\theta D),         \tag{5}
$$
the second identity using $\log2-H(p_*)=c_*$.

For any fixed $s>0$, increasing B in terms of s gives
$$
         \mathbb E_{p_*}\!\left[
                 e^{sV}1_{\{x_i\ge B\ (0\le i\le t)\}}\right]
                                                          \le2.  \tag{6}
$$
Indeed use $u(x)=1-C/x$ with C fixed large depending on s.
For a new bit e with parameter $p_*$ and $x\ge B$,
$$
 \mathbb E_{p_*}\left[(1+e/(3x))^s u(F_e x)\right]
    = 1+\left(\frac{s p_*}{3}
                    -C(2-4p_*/3)\right)\frac1x +O_{s,C}(x^{-2})
    \le u(x)
$$
since $2-4p_*/3>1$. Here $u(F_e x)\ge0$ even on
the step leaving the range if B is large.
Kill paths on exit and iterate. The bound $u\ge1/2$
on the range proves (6).

Put $z=D+\log(A e^{-c_*t}/Y)$. At each q the event
in (4) requires $V\ge-z$. When $z\ge0$ use just the
binomial maximum $O(t^{-1/2})$ under the tilted law.
When $z<0$ combine that bound with $2e^{s z}$ by
(6), using a fixed small positive weight at most
$2\epsilon$ on the latter in the geometric mean.
Choose s so the resulting exponential factor is
at most $e^{2\theta z}$. Multiplication by (5)
now gives (4) on summing, since $e^{-\theta|z|}$
has bounded sum on a translate of the lattice of
spacing $\log3$.

## 2. Upper bounds

Use the sets $K_{n,l}(B)$ of DYADIC_CORES.
These are exact-denominator outputs with l steps
left from seeds in $[0,B)$ of exact denominator
$2^{n-l}$. For $l=0$ use the same definition with
the empty word. If the final denominator is $2^n$,
the denominator after i steps must be $2^i$,
since each step increases its exponent by at most
one. For $1\le t<n$ all paths entering $[0,B)$
through time t therefore give points in
$$
                   \bigcup_{n-t\le l\le n} K_{n,l}(B).
$$
By DYADIC_CORES (3), (6), the number in I is at most
$$
            \left(\frac{\Pr(R\in I)}{\sqrt\pi}+o(1)\right)
                           \frac{2^n}{\sqrt{n-t}}                 \tag{7}
$$
as $n-t\to\infty$. The remaining paths give at most
$$
          O_\epsilon\left(
                 2^n t^{-1/2+\epsilon}
                           (A e^{-c_*t})^{1+\theta}\right)         \tag{8}
$$
outputs by (4) at $Y=B$, counting all pairs of a seed
and a word and imposing no denominator restriction on
the count.

For (1) take $t=\lfloor\xi n\rfloor$ with $c/c_*<\xi<1$.
Then (8) is exponentially small relative to $2^n$.
Let $\xi$ decrease to $c/c_*$. For (3) take
$n-t=\lfloor b\log n\rfloor$ for fixed
$$
                   0<b<(1/(2(1+\theta))-\lambda)/c_* .
$$
Then (8) is $o(2^n/\sqrt{\log n})$ for small enough
$\epsilon>0$. Take the supremum over such b in the
denominator of (7).

For the general upper bound in (2) one may take
$t=n$ and count every path visiting $[0,B)$ by the
union with $0\le l\le n$. This costs $O_B(2^n)$.
Indeed after the **last** visit with l bits left,
there are $O_B(2^{n-l})$ possible seeds there, and
the number of words of length l staying above B
after the first step is $O_B(2^l\rho^l)$ for some
$\rho<1$ by the square-root estimate in
DYADIC_CORES §2. For the paths with no such visit
split the final output at $Y\ge B$. Below Y count
the whole grid and above Y use (4) at $t=n$.
This gives
$$
  2^{-n}\#\mathcal U_n(A)
      \ll_\epsilon Y + n^{-1/2+\epsilon}
                   (A e^{-c_*n})^{1+\theta} Y^{-\theta}.
$$
For instance choose $Y=B+A e^{-c_*n}n^{(-1/2+\epsilon)/(1+\theta)}$.
This proves the upper bound in (2).

## 3. A tilted prefix covering the unit trits

Here is the lower bound mechanism. Suppose $t\to\infty$,
$0\le Y_t$ and $A=A(t)$ satisfy
$$
            \liminf_{t\to\infty}\frac{\log(A/(1+Y_t))}{t}
                                                        > c_* .  \tag{9}
$$
At any fixed $\eta>0$, outside a set of trit residues
of Haar measure $o(1)$, every **unit** trit point z
admits a word of length t, grade $q\ge1$, with
$$
     z\equiv C_w/2^t\bmod 3^q,\qquad
     \frac{C_w}{2^t}<\eta,\qquad
     A\,3^q2^{-t}\ge Y_t .                                       \tag{10}
$$
The exceptional set can be taken to be a union of
cylinders of depth $\lfloor p' t\rfloor$ for a fixed
$p'<\log_3 2$.

Choose $1/2<p<p_*<p'<\log_3 2$ with
$\log2-p\log3$ strictly below the lower limit in
(9). For independent bits of parameter p the
stationary trit law has a density $D_p$ by TILTED (1).
Indeed the derivative of
$(1-p)^v+3^{v-1}p^v$ at one is negative. This density
is positive almost everywhere on the units. To see
this the even branch gives $D_p(z)\ge(1-p)D_p(2z)$
almost everywhere. Thus on units the zero set is
invariant modulo null sets under doubling. Doubling
is ergodic there, as it acts transitively on units
modulo every power of three by the order of two.
Equivalently, a doubling-invariant indicator has
the same conditional mean on every unit cylinder
at a given depth, so is constant by differentiation.
The law is supported on the units by the first one
in outer order, ruling out a full zero set.

First allow the intercept to be at most a large
constant L. At length l, the intercept under the
parameter-p law has a uniformly bounded moment of
some positive order $s\le1$. In fact
$(1-p)2^{-s}+p(3/2)^s<1$ for small positive s by
$\log2-p\log3>0$, and one may sum the s-th moments
of the terms in the series. Thus under this law
the chance of exceeding L is $O(L^{-s})$.
Choose a fixed integer $b\ge0$ with $2^{-b}L<\eta$.
Use $l=t-b$ such bits followed by b zeros in
chronological order. Impose $|q-p l|\le\delta l$
for small fixed $\delta>0$. For all large t these
words have $1\le q\le\lfloor p't\rfloor$ and the
required multiplier by (9).

To see their coverage, couple a stationary trit
sample of parameter p to the initial l outer bits
of its infinite expansion. On a good list of these
bits, dividing that trit sample by $2^b$ gives
a point legal for the corresponding word of length t.
The bad probability is at most $O(L^{-s})+o(1)$.
Since $D_p>0$ almost everywhere on the units, sets
of small probability have small Haar measure there,
and multiplication by $2^{-b}$ preserves Haar.
More explicitly the Haar measure of omitted units
is at most
$$
         m\{z\text{ unit}:D_p(z)<r\}
                        +r^{-1}(O(L^{-s})+o(1))\qquad(r>0).
$$
The set admitting **some** word as in (10) with
$q\le\lfloor p't\rfloor$ contains the constructed
legal sets for every fixed L at large t. Let L grow,
then $r\downarrow0$. This proves (10) and the
depth assertion.

Consequently every point of exact denominator $2^t$
in $[\eta,Y_t]$ having unit trit residue outside the
exceptional set belongs to $\mathcal U_t(A)$. Indeed
for such a point x the inverse
$(2^t x-C_w)/3^q$ is an ordinary integer by (10)
and lies in $[0,A]$. On any fixed interval of
positive length, or one with length tending to
infinity, the trit classes of this grid through
depth $\lfloor p't\rfloor$ are equidistributed in
sum norm up to
$$
          O\big(3^{\lfloor p't\rfloor}/
                              (2^t\,\text{length})\big)=o(1).
$$
This follows by counting odd numerators in each
class and inverting $2^t$ at three.

Taking $t=n$ and $Y_n=e^{(c-c_*-\epsilon)n}$
for $c>c_*$ and $0<\epsilon<c-c_*$ gives the
lower bound in (2) on letting $\epsilon$ decrease.
It also gives the unit-grid statement for fixed
positive intervals, letting $\eta$ go to zero.
Words with positive grade give only trit units and
the word of grade zero contributes at most $A+1$
points. This proves the extra assertion when
$c<\log2$.

## 4. The remaining steps of a subcritical walk

Assume $0<c<c_*$ and fix $0<\xi<c/c_*$.
Take $t=\lfloor\xi n\rfloor$ and $l=n-t$.
We show that
$$
                 \#(K_{n,l}(1)\setminus\mathcal U_n(A_n))
                                              =o(2^n/\sqrt l).   \tag{11}
$$
Here $K_{n,l}(1)$ starts the last l steps at the
entire unit interval grid of exact denominator
$2^t$. Condition (9) holds for this t at constant
$Y_t=4$. Choose x uniformly on that unit interval
grid. For all but probability $o(1)$, at least one of
$x+1,x+2$ belongs to $\mathcal U_t(A_n)$. Indeed at
least one is a trit unit. Both translated grids have
the equidistribution just proved, so apply (10)
with $\eta=1/2$ and a union bound on the exceptional
classes. Choose such a translation j as a function
of x alone.

Take independent binary Haar U. The first l shortcut
parities of U give a uniform word w, and those of
$U+j$ give another word v. With probability
$1-O(l^{-1/2})$ these arms have equal grades and
states by l by FUSION (2). Equality of the affine
slopes and of their evaluations at U gives the
identity $F_v(y+j)=F_w(y)$ in y, and hence at x.
Thus with probability $1-o(1)$, $F_w(x)$ belongs
to $\mathcal U_n(A_n)$ by concatenation. It has
exact denominator $2^n$ since x already has
denominator $2^t>1$.

We must convert this probability to the number of
distinct outputs. Let M be the multiplicity of
$F_w(x)$ among all pairs consisting of a unit
interval grid point and an l-letter word.
By DYADIC_CORES §1 and MAXWELL (7),
$$
                         \mathbb E(\sqrt l/M)^2\ll1 .
$$
Indeed the small-class probability there is bounded
by $C_p(u/\sqrt l)^p$ for $M<u\le\sqrt l$ with
any fixed $2<p<3$, uniformly in the seed. Summing
over dyadic u suffices. Weight each pair by $1/M$
to count each distinct output once. There are
$2^{t-1}2^l$ equiprobable pairs. By Cauchy–Schwarz,
the number missing is bounded by
$$
       \frac{2^{n-1}}{\sqrt l}\,
       \|\sqrt l/M\|_2
          \Pr\{F_w(x)\notin\mathcal U_n(A_n)\}^{1/2}
                    =o(2^n/\sqrt l).
$$
This proves (11).

By DYADIC_CORES (3), intersecting with I gives a
lower limit in (1) of at least
$\Pr(R\in I)/\sqrt{\pi(1-\xi)}$. Let $\xi$ increase
to $c/c_*$. For $c=0$ just use the outputs from
seed zero in that same result with $l=n$.
This completes (1), and also (2) for $c\le c_*$
using seed zero.

The set of all unrestricted affine words from an
interval of seeds can therefore grow on a different
scale from the words at any one seed. The theorem
does not classify the seeds along a prescribed
ordinary orbit.
