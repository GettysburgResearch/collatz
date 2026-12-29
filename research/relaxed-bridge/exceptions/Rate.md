# A near-arrival exponent for one edit

**Explore · PROPOSED.** The count statements use [Choices](Choices.md),
[Count](Count.md) and [Persistence (3)](Persistence.md). The destination
consequence additionally uses [Long](Long.md) and is
**SOURCE-QUALIFIED**. All limits in the time fraction here are
taken **after** the large-input limit. In particular, no effective
finite-size rate in the input length is claimed.

## 1. Result

For the limiting number of surviving labels in Choices put
$$
       J_L=N(1-e^{-L})-1,\qquad c_*=\frac{3\sqrt3}{2\pi}.
$$
Subtracting one leaves the number of labels besides the ordinary
one. Here $L$ is the logarithm of the ratio of the total observation
time to the time remaining after edits stop. For every $\epsilon>0$
there are constants $C_\epsilon,c_\epsilon>0$ such that for $L\ge1$,
$$
        \Pr\{|J_L/L-c_*|>\epsilon\}
                          \le C_\epsilon e^{-c_\epsilon L}.         \tag{1}
$$
The following limit exists for every $s\ge0$:
$$
             \psi(s)=\lim_{L\to\infty}
                         -\frac1L\log\mathbb E e^{-sJ_L}.           \tag{2}
$$
It is nondecreasing and concave, and satisfies
$$
 \boxed{\displaystyle
     \psi(0)=0,\quad\psi'(0+)=c_*,\quad
     0<\psi(s)\le\min(c_*s,3/2)\ (s>0),\qquad
     \lim_{s\to\infty}\psi(s)=3/2 .}                               \tag{3}
$$

For a fixed mark of mean $0<p<1$, allow one violation over the
first fraction $1-\delta$ of nominal arrival time. By Long (1),
the limiting conditional probability of resistance starting in
class zero, meaning **no** way to reach class one in that budget,
is
$$
       G_{1-\delta}(1-p)=
          \delta^{\,\psi(-\log(1-p))+o(1)}\quad(\delta\downarrow0).
                                                                    \tag{4}
$$
The reverse resistance exponent is $\psi(-\log p)$. This gives
another route to the density-one conclusion at the nominal
deadline by monotonicity, subject to the transfer in Long.
The exponent for reaching a rare mark is $c_*p+o(p)$ as the
fixed mean $p$ is subsequently taken to zero. We do not obtain
a closed form for the full function $\psi$.

## 2. Block counts and their tails

We use time units with terminal time one. A block $(a,b;c)$ with
$0\le a<b<c\le1$ means: take the base and all choices born in
$(a,b]$, count distinct labels at $c$, then subtract one. The
large-tape limit has law
$$
            J_{\log((c-a)/(c-b))}
$$
by Choices (1), with convergence in mean. Counts on blocks whose
time intervals $[a,c]$ have disjoint interiors are independent.
Indeed on the actual fair tape the base parity letters are
independent fair digits. The block needs only the base parity
letters in those dates, since they determine by the parity
bijection the low bits of the entering base state through the
block. Equality of labels at common grade is independent of
the remaining quotient. Those properties also hold for the local
grade selections and pruning tests used below. All block arguments
can first be made on the finite tape, rounding dates down. At
fixed $L$ we have only finitely many blocks. Joint subsequential
limits retain the indicated marginal laws and independence on
disjoint sublists. No independence between overlapping blocks is
needed.

Here are useful moment bounds:
$$
     \mathbb E J_L=c_*L+O(1),\qquad
     \mathbb E J_L^2\le C e^L,\qquad
     \mathbb E e^{tJ_L}<\infty\quad(0\le t<\infty).                \tag{5}
$$
The first is Count (1). For the others first take a fixed number
of intervals in the selection of Choices §3. At the end of edits
the finite list of selected grades on the diffusive scale is
tight, and its span is bounded by the full span. In a subsequential
limit this last span has distribution $\sqrt b\,D_1$ with
$b=1-e^{-L}$ and Maxwell variable $D_1$ of Persistence §1.
The selected list then follows the coalescing Brownian transition
of Choices §2 for time $\tau=1-b$.

For a finite ordered list of Brownian starts with consecutive
gaps $g_i$, the final count minus one is the sum of indicators of
survival of the adjacent gaps. For any subset of these indicators
their expected product is at most the product of the individual
means $G_\tau(g_i)=\operatorname{erf}(g_i/\sqrt\tau)$. To see this
let $g_i(u)$ be the evolving gaps. The nonnegative bounded
martingales $G_{\tau-u}(g_i(u))$, $u<\tau$, have nonpositive
pairwise cross variations in the sense of nonincreasing bracket
processes. Indeed distinct live gaps have zero covariation unless
their inner endpoints have coalesced. The common position then
enters the two differences with opposite signs. Absorbed gaps
stay zero, and the error functions are increasing. The product
of any subset is therefore a supermartingale by the product
formula, first stopping short of $\tau$. At $\tau$ use bounded
convergence and absence of a first collision at that fixed time.

If $Z$ is this count minus one and $D$ the entering span, it follows
conditionally that
$$
     \mathbb E Z\le m,\qquad \mathbb E Z(Z-1)\le m^2,\qquad
     \mathbb E e^{t Z}\le\exp((e^t-1)m),\quad
                       m=2D/\sqrt{\pi\tau}.
$$
For the exponential expand the product over indicators.
The Maxwell bound on $D$ has all exponential moments and the
estimates are uniform in the size of the selected list.
Take the outer limit of Choices by truncation to get (5).

## 3. Upper concentration

Fix a large $m>0$, write $r=e^{-m}$, $R_i=r^i$, $t_i=1-R_i$.
Cover the birth interval by $k=\lceil L/m\rceil$ consecutive
blocks $(t_i,t_{i+1}]$ starting at $i=0$. Observe each block at
$t_{i+2}$. Their counts excluding the base sum to at least the
global count excluding the base, since ordinary continuation
cannot split a class. Each count has limiting law $J_{m+\log(1+r)}$
and hence mean $c_*m+O(1)$. The even-indexed blocks are independent,
and likewise the odd-indexed ones. Choose $m$ large compared to
$1/\epsilon$. An upper deviation by $\epsilon L$ in (1), for
large $L$, requires an upper deviation by a positive constant
times the number of blocks in one of these two independent
families. The exponential moment of (5) and the exponential
Markov bound at a sufficiently small fixed parameter give
$C_\epsilon e^{-c_\epsilon L}$.

## 4. Many separated labels from one block

For a lower bound take just $k=\lfloor L/m\rfloor$ whole blocks,
with notation as in §3. First work at fixed $m,L$ on the discrete
tape with size parameter $n$ tending to infinity. Within block $i$
allow births from $t_i$ through $1-2R_{i+1}$ and observe at
$t_{i+1}$. This leaves an ordinary interval of length $R_{i+1}$
in that block. The limiting count excluding the base has law
$J_{m+\log(1-r)}$, of mean $c_*m+O(1)$ for large $m$.

Fix $D=16$, $B=2D$, $A=8D$. We can retain at most
$M=\lceil e^{2m}\rceil$ nonbase labels from this block, with
expected retained number at least
$$
                 c_*m-O(1+\log m)-o_{n\to\infty}(1),               \tag{6}
$$
such that at $t_{i+1}$:

* each retained grade is within $B\sqrt{m R_i n}$ of the base,
* all retained grades, **including** the base in the separation
  test, are mutually separated by at least $A\sqrt{m R_{i+1}n}$.

Use the following local procedure. Discard the block if its count
excluding the base exceeds $M$. In limiting expectation this costs
$O(e^m/M)$ by convergence in mean of the integer count and (5).
Discard it also if the span exceeds $B\sqrt{m R_i n}$.
The span is bounded by the span allowing births up to the block
end, which after division by $\sqrt{(1-r)R_i n}$ has limiting
Maxwell law by Optimal (1). The remaining expected loss is at most
$CM(1+B\sqrt m)e^{-B^2m}$ in the limit.

Sort the labels by grade, with deterministic ties. For every
adjacent gap shorter than $A\sqrt{mR_{i+1}n}$ delete its endpoint
farther from the base **in list order**. This loses at most the
number of such short gaps and ensures the required separation.
To bound that number, imagine continuing all the labels for a
further $A^2mR_{i+1}$ units of fresh time, without edits. This
comparison may extend past time one. Each such short pair merges
with conditional probability bounded below by an absolute positive
constant on polynomial residual prefixes for large $n$. This
uses Persistence (3), since the gap is at most $1+o(1)$ in units
of the square root of the additional number of divisions. The
exceptional residual prefixes cost $o(1)$ after the count cap,
by the moment union over a single birth date. The decrease in
total count is at least the number of adjacent pairs merged:
every merged edge of the list reduces its number of connected
pieces by one. Thus the limiting expected short-gap loss is at most
a constant times the difference in the two **unpruned** limiting
mean counts. The new logarithmic parameter is
$$
       \log\frac{1-r+A^2 m r}{r(1+A^2m)} .
$$
By (5) this costs $O(1+\log m)$. This proves (6). Representatives
and all deletions can be specified from relative grades, equal-grade
offsets and birth dates alone.

## 5. Keeping the blocks distinct

For every retained label compare its ordinary grade to the ordinary
base grade throughout all later blocks. In block $j>i$ their
difference is a martingale with increments bounded by one, conditionally
on the history through $t_j$. Include as block $j=k$ the last
interval from $t_k$ to one. Call a comparison from block $i$ bad
in block $j$ if its grade difference changes by more than
$$
                  D\sqrt{m(j-i)R_j n}
$$
in absolute value from the beginning to the end of block $j$.
Let $B_j$ be the largest lag $j-i$ of a bad comparison in block
$j$, zero if none. Put $B_0=0$. The later block length in divisions
is at most $2R_j n$ for all sufficiently large $n$ at fixed
parameters. The conditional tail bound and the count cap give
$$
  \Pr(B_j\ge a\mid\text{through }t_j)
        \le 2M\sum_{v\ge a}e^{-64mv},\qquad
  \mathbb E(e^{s B_j}\mid\text{through }t_j)
        \le 1+C e^{-56m}\quad(0\le s\le2m),                      \tag{7}
$$
for $a\ge1$ and large $m$. All selections are determined by the
past at this point. The union bound is over old representatives
with no assumption about their correlations.

Lose an entire block's retained count if any of its comparisons
is bad later. At most $\sum_j B_j$ blocks are lost. Otherwise
the total later change in every difference to the base is at most
$$
       D\sqrt{mR_{i+1}n}\sum_{v\ge1}\sqrt v\, r^{(v-1)/2}
                       \le 2D\sqrt{mR_{i+1}n}.
$$
The within-block separation therefore persists, including from
the base. The absolute terminal gaps of block $i$ lie between
$6D\sqrt{mR_{i+1}n}$ and $4D\sqrt{mR_i n}$. These bands for
different blocks are disjoint. Hence the full number of surviving
nonbase labels dominates
$$
             \sum_{i<k} Z_i-M\sum_{j=1}^k B_j,                    \tag{8}
$$
where $Z_i$ are the retained counts at the ends of their blocks.

Take $m$ sufficiently large at fixed $\epsilon$. The $Z_i$ are
independent, bounded by $M$, and for large $n$ have means at least
$(c_*-\epsilon/4)m$ by (6). Hoeffding bounds a downward deviation
of size $\epsilon m k/4$ by $C_{\epsilon,m}e^{-c_{\epsilon,m} k}$.
Iteration of (7) at parameter one bounds the chance that
$M\sum B_j>\epsilon m k/4$ by
$\exp(-\epsilon m k/(4M)+C k e^{-56m})$, exponentially small in
$k$ for this choice of $m$. The incomplete last block costs at
most a fixed $m$ in logarithmic time. Use (8) and pass to the
large-tape limit at fixed $L$, recalling that the counts are
integer-valued. This proves the lower half of (1).

## 6. Existence of the exponent

Write $f_s(L)=-\log\mathbb E e^{-sJ_L}$. By Jensen and (5),
$f_s(L)\le s(c_*L+O(1))$. Also
$$
    \Pr(J_L=0)=1-F(1-e^{-L})\sim \frac4{3\pi}e^{-3L/2}
$$
by Choices (2), giving the other upper bound in (3).

To prove a limit, fix $m>1$ and cover the logarithmic interval
$[0,L]$ by $k=\lceil L/(m+1)\rceil$ intervals of length $m+1$.
Logarithmic coordinate $u$ means time $1-e^{-u}$. In each block:

* allow the births in its first $m$ log units and observe at its
  end, obtaining count $X_i$ excluding the base,
* allow the births in its last log unit and observe one log unit
  beyond its end, obtaining count $Y_i$ excluding the base.

By ordinary continuation and the covering,
$J_L\le\sum_i X_i+\sum_i Y_i$ in a joint limiting coupling.
The $X_i$ are independent copies of $J_{m'}$, where
$$
             m'=m+\log(1-e^{-(m+1)})-\log(1-e^{-1}).
$$
The $Y_i$ are independent copies of $J_{\log(1+e)}$ since their
two-unit intervals do not overlap. These two families can be
dependent. For $0<\theta<1$, Hölder gives
$$
  e^{-k f_s(m')}=\mathbb E e^{-s\sum X_i}
      \le (\mathbb E e^{-sJ_L})^{1-\theta}
         \left(\mathbb E e^{s(1-\theta)J_{\log(1+e)}/\theta}
                                                   \right)^{k\theta}.
$$
Indeed use the covering inequality in the fraction $1-\theta$
of the exponent and discard the remaining nonpositive term.
The last moment is finite by (5). Consequently
$$
     \limsup_{L\to\infty} f_s(L)/L
            \le \frac{f_s(m')+C_{s,\theta}}{(1-\theta)(m+1)}.
$$
The map $m\mapsto m'$ is continuous increasing and covers all
sufficiently large numbers, with $m'=m+O(1)$. Choose $m'$ along
a sequence giving the limit inferior and then send $\theta$
to zero. This proves (2).

The finite-length functions $f_s(L)$ are nondecreasing concave
in $s$ by Hölder, giving the same properties in the limit.
The lower concentration bound of (1) implies
$\psi(s)\ge\min((c_*-\epsilon)s,c_\epsilon)$ for each fixed
$0<\epsilon<c_*$. Together with Jensen this gives positivity
and the derivative at zero in (3).

## 7. Large mark penalty

For the limit as $s\to\infty$ return to the blocks of §3 with
$k=\lfloor L/m\rfloor$, but now keep at most one label from each.
Use births throughout that block, observing at its end. Choose
the larger absolute grade gap to the base if it lies in
$[A\sqrt{mR_{i+1}n},B\sqrt{mR_i n}]$, otherwise keep nothing.
Let $Z_i$ be this zero-one count. The failure probability has
limiting upper bound
$$
                 C m^{3/2} e^{-3m/2}.
$$
Indeed a gap too small requires the whole span below twice the
lower threshold. The Maxwell distribution has cubic mass near
zero and $R_{i+1}/R_i=e^{-m}$. A gap too large is bounded by
the same Maxwell tail as in §4. These estimates hold conditionally
on the block's incoming prefix because the relative trials use
a fresh tape.

Use the bad comparisons of §5. Formula (8) holds with loss
coefficient one now. For $s=2m$, in each block $j<k$,
$$
 \mathbb E(e^{-s Z_j+s B_j}\mid\text{through }t_j)
   \le C m^{3/2}e^{-3m/2}+e^{-s}+C e^{-56m}+o_n(1).
$$
Here use $e^{-sZ_j+s B_j}\le e^{-s Z_j}+e^{s B_j}-1$ and (7).
No independence between the two events is assumed. At $j=k$
use (7) alone. Iterating these conditional bounds and taking
$n\to\infty$ then $L\to\infty$ gives
$\psi(2m)\ge3/2-O(\log m/m)$. The upper bound from the zero
count finishes (3).


## 8. Context for the constants

There is a useful comparison with Cécile Monthus,
[*Exponents appearing in heterogeneous reaction-diffusion models
in one dimension*](https://arxiv.org/abs/cond-mat/9607030),
equations (1.8)–(1.10) and §III. For the moving-source problem
at equal diffusion, putting $q=e^s$ and $\lambda=1$ in (1.9) and
(1.10) gives precisely the constants $3/2$ and $3\sqrt3/(2\pi)$
at the two ends. They are therefore familiar in that context.
The calculation above works directly with the count law and
the uneditable final interval specified in Choices. No general
identification of persistence exponents from different models
was used.
