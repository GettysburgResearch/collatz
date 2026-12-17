# Gaussian grade tails at every strict target

**PROPOSED written theorem.** Fix $1/2<\beta<\log_3 2$.
Write $a=\log2$, $b=\log3$, $\gamma=a-\beta b>0$. For the
shortcut map $T(2x)=x$, $T(2x+1)=3x+2$ let $Q_t(x)$ count odd
departures and $D_t(x)=\beta t-Q_t(x)$. A path from $x$ to $y$
in $t$ steps is strict if $D_t(x)>D_i(x)$ at every $0\le i<t$.
Write
$$
     Y=2^t3^{-q},\qquad
     U_y(t,q)=Y^{-1}\#\{x\ge1:T^t x=y,\ Q_t(x)=q,
                                  \text{path strict}\}.
$$
Use zero extension in the grade. The same formula via legal
words defines the mass at $y\in\mathbb Z_3$. All that matters
is $y\bmod 3^q$, so one may use an ordinary positive representative.
As in [Curvature §3](CURVATURE.md), all the sources lie in
$[(y-C_\beta)Y,yY]$, where $C_\beta=1/(2(1-e^{-\gamma}))$.

For some $c,C>0$ depending on $\beta$,
$$
 \boxed{\displaystyle
     \sup_y U_y(t,q)\ \le\ \frac C{\sqrt{1+t}}
       \exp\left(-c\,\frac{(q-t/2)^2}{1+t}\right).}                \tag{1}
$$
We use [LP][LP] for (1), with its cited dependencies. This
improves the rapid polynomial tails in [Moments (4)][M] to
Gaussian upper bounds. First we give an elementary argument
for exponential decay off every fixed grade window.

## 1. A last-minimum cut and two elementary estimates

Read words in outward order from the target, so strictness is
positivity of score $\beta i-q_i$ on every nonempty prefix.
For $1\le m\le t$ cut at the **last minimum** of this score
on $[m,t]$, say at $k$. Then the first $k$ bits form a block
as in [Regeneration (2)](REGEN.md), with strict remainder in
its own coordinates. The condition on this block, in addition
to strictness, says
$$
             Q_i(x')\ge\beta i\qquad (0\le i\le k-m)              \tag{2}
$$
at its source $x'$, in **forward** order. A concatenation of
strict words is strict, and the factors $Y^{-1}$ multiply.

Every strict cell has mass $O_\beta(1)$ just by counting
integers. For a block of length $k$ with $k-m\ge\delta k$,
the mass at any target and grade is $O_{\delta,\beta}(e^{-c_\delta k})$.
Indeed use (2) at $i=\lfloor\epsilon k\rfloor$, with
$0<\epsilon<\delta$ and $a\epsilon<\gamma/2$. In its source
interval the fair parity bijection and the binomial tail
apply on complete periods of length $2^i$. The incomplete
period costs $O(2^i/Y)\ll e^{-\gamma k/2}$.

Here is an elementary proof, for each fixed $\delta>0$, of
$$
         |q-t/2|>\delta t
          \quad\Longrightarrow\quad
           U_y(t,q)\ll_{\delta,\beta} e^{-c_{\delta,\beta}t} .     \tag{3}
$$
Assume $\delta<1/2$. Choose $m=\lfloor\epsilon t\rfloor$
for sufficiently small $\epsilon>0$ in terms of $\delta,\beta$.
Repeat the cut with this fixed $m$ on each remaining word
until fewer than $m$ bits remain. There are a bounded number
of cuts and polynomially many choices for their lengths and
grades. Any block of length at least $2m$ gives exponential
saving by the preceding estimate, bounding the full strict
segments on either side by the uniform mass bound.

Otherwise the blocks starting before outward position
$\delta t/2$ have combined length at most $\delta t/2+2m$.
Discard those and the final incomplete part for the deviation
count. Their possible contribution to the grade deviation
is at most $(\delta t/2+3m)/2$. Thus some remaining block
of length $r$ has grade deviating from $r/2$ by more than
$\delta r/2$. Take the **entire outward prefix through this
block**. It is a strict cell of length $s\ge\delta t/2$,
and its source interval has scale at least $e^{\gamma s}$.
The atypical block is now the first $r$ forward bits, with
$r\le 2m$. Choose $2a\epsilon<\gamma\delta/4$. The same
period count saves an exponential in $t$ on this prefix
since $r\ge m$. The strict remainder has uniformly bounded
mass. Summing the polynomially many possibilities proves (3).

## 2. Controlling any low binary test with its fair probability

We use the consequence of [Moments (4)][M]
$$
    \sup_{y,q}U_y(t,q)\ll(1+t)^{-1/2},
         \qquad \sum_q\sup_y U_y(t,q)\ll1.                        \tag{4}
$$
For arbitrary fixed $\beta$ in our range this follows also by
the proof of [Curvature §3](CURVATURE.md) through its (4),
which needs only $\beta>1/2$ and $\gamma>0$. In fact the
recurrence with rapidly decreasing pointwise error has
summable total input even after multiplying each row by any
fixed power of its length. Take absolute values of inputs
and suprema over targets **before** convolution with the
binomial probabilities. This gives the second bound by summing
over grades, and the first by using the binomial maximum on
inputs up to $t/2$ and rapid decay afterwards.

Fix $\delta_0=(\beta-1/2)/2$. For $\beta t-q\ge\delta_0 t$
there is a small fixed $\eta>0$ such that with
$r=\lfloor\eta t\rfloor$ and **any** $E\subset\{0,\ldots,2^r-1\}$,
$$
         U_y(t,q;\ x\bmod 2^r\in E)
                     \ll \frac{|E|}{2^r\sqrt t} .                \tag{5}
$$
This is the low-bit argument of [Block law §2][B]. For one
residue $u$ and $l=Q_r(u)$, the value $z=T^r x$ is in one
class modulo $3^l$. The remaining path must be a strict
cell of length $t-r$, grade $q-l$ and scale
$Y'=2^{t-r}3^{l-q}$. Ignore infeasible grades. Its score
is at least $\delta_0 t-\beta r\ge\delta_0 t/2$.

Choose $s=\lfloor c_0t\rfloor$ with $c_0$ small enough that
the cell is readable at $(Q_s(z),T^s z)$ and
$2^{4s}\le (Y')^{1/2}$, uniformly for $\eta$ small.
Take $\eta$ so small afterwards that $3^r$ is in the
[LP][LP] range for intervals of $2^{4s}$ integers at
inverse-square accuracy, and $3^r\le2^{2s}$. Cover the
enclosing interval of length $O_\beta(Y')$ by such intervals,
allowing extension on the right and restricting to positive
integers. The number in the cell and prescribed class is
at most
$$
        O\left(\frac{Y'}{3^l}
                 \big(U_y(t-r,q-l)+t^{-2}\big)\right).
$$
Here the ordinary cell counts over the disjoint complete
comparison intervals sum to at most the total cell count.
Divide by $Y$, use $Y'/Y=3^l/2^r$, and sum (4) in the
form of its first bound over the residues to prove (5).

## 3. Induction on the length

We prove $U_y(t,q)\le Kt^{-1/2}\exp(-c v)$ for $t\ge1$,
where $v=(q-t/2)^2/t$. If $\beta t-q<\delta_0 t$, use
(3) with a slightly smaller deviation threshold, taking
$c$ small. Otherwise use $r$ in (5). Choose
$\rho>0$ small with $(1-\rho)^2>1-\eta/2$.
Under fair input residues modulo $2^r$ consider the events
$$
 \begin{split}
 &\max_{0\le j\le r}|Q_j-j/2|>\rho |q-t/2|,\\
 &Q_r-Q_{r-j}\ge\beta j\quad\text{for some }
                           \lceil\eta v\rceil\le j\le r.
 \end{split}
$$
For $v\ge1$ their combined probability is $O(e^{-c_1 v})$
by the maximal binomial inequality (or the exponential
martingale at first passage) and the sum of binomial tails.
Their total contribution to $U_y$ is
$O(t^{-1/2} e^{-c_1v})$ by (5).

For the remaining sources cut in outward order at the last
minimum on $[t-r,t]$. Write $s=t-r+d$ for its location.
Then (2) there, read in forward order from the **prefix**
source $x'$, controls $Q_j(x')$ for $j\le d$.
Since $x'=T^{r-d}x$, this says at $j=d$ that
$Q_r(x)-Q_{r-d}(x)\ge\beta d$. Thus $d<\lceil\eta v\rceil$.
In particular $s\le(1-\eta/2)t$ for large $t$, since
$v\le t/4$ on feasible grades. Writing $l=Q_{r-d}(x)$
for the grade of the strict remainder, we have
$$
       \frac{(q-l-s/2)^2}{s}
         \ge \frac{(1-\rho)^2}{1-\eta/2}\,v=(1+\theta)v
$$
for some $\theta>0$ by exclusion of the first event.

At a fixed $d,l$ the mass is at most
$U_y(s,q-l)\sup_z U_z(r-d,l)$, using concatenation and
dropping the extra cut conditions for an upper bound.
Apply the induction hypothesis to the first factor on
the eligible grades, then sum the second by (4). Over all
eligible $d$ this costs
$$
       C_2(1+v) K t^{-1/2}e^{-c(1+\theta)v}.
$$
Fix $0<c<c_1$ also small enough for (3), then take $V$ large
so $C_2(1+v)e^{-c\theta v}<1/2$ for $v>V$. Choose $K$
large enough for the excluded events, (3), small $t$, and
all $v\le V$ by (4). This closes the induction and proves (1).

[LP]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MOMENTS.md
[B]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/trits/BLOCKLAW.md
