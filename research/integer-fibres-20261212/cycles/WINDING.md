# Short polynomial measurements of the winding of a cycle

**PROPOSED, source-qualified written theorem.** Take a primitive
cycle of positive odd integers, and write
$$
 2^{a_i} x_{i+1}=3x_i+1,\quad a_i\ge1,\quad
 p=\#\{x_i\},\quad s=\min x_i,\quad R=\max x_i/s,\quad
 A=\sum_{0\le i<p} a_i .
$$
Use binary logs, $\gamma=\log 3$, and
$h=H_2(1/\gamma)=0.94995552\ldots$, using binary entropy.
Fix an integer $d\ge2$ and $\omega\ge0$ satisfying
$$
                     h(1+\omega+2/d)<1.                         \tag{1}
$$
Assume $R\le p^\omega$. For a nonzero shift $l$ modulo p put
$$
 \begin{split}
 K_l&=\#\{i\bmod p:a_{i+l}\ne a_i\},\qquad r=p/\gcd(l,p),\\
 \beta&=\{lA/p\},\qquad q=p/\gcd(lA,p),\qquad
 \sigma=\min_{1\le j<d}\|j\beta\|_{\mathbb R/\mathbb Z}.
 \end{split}
$$
Whenever $q\ge d$, so $\sigma>0$, let
$$
             M=\min\{r,(1+\log R)/\sigma\}.
$$
For sufficiently large s we claim
$$
 \boxed{\qquad K_l\gg_{d,\omega}
       \frac{p}{\min\{\log p,\ M\log(2+M)\}} .\qquad}              \tag{2}
$$
In particular for every **fixed** shift order r, temporal shifts
of that order with winding of order at least 38 have a positive
fraction of disagreements even at $R\le p^{1/100000}$.
For $d=800$ one may take $R\le p^{1/20}$. When the winding is
bounded away from fractions with denominator below d, the
second cost in (2) is at most a constant times
$(1+\log R)\log(2+\log R)$, even at growing shift orders.

The only external arithmetic input used below is
$s\le p^{3+o(1)}$, from the irrationality exponent at most three
for $\gamma$ in
[Chudnovsky, Corollary 1.2](https://arxiv.org/html/2611.30820v1).
Its reported formal check has not been replayed here. Indeed
$0<A-p\gamma\ll p/s$. This also forces $p\to\infty$ as $s\to\infty$
by irrationality. With another upper bound $s\le p^{\nu+o(1)}$,
$\nu\ge1$, the same proof works with $2/d$ in (1) replaced by
$(\nu-1)/d$.

[Many tracks](ManyTracks.md) and
[PR 233, DENSITY](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/DENSITY.md)
treat comparisons in a fixed ratio of heights. The new observation
is that **one** short polynomial in a shift of the lifted columns,
sampled at several starting columns, supplies all the projections
needed. If a common grade cannot be read, a minimum valuation forces
a descent along the column indices. A small denominator in the
winding is the precise exception to this step.

## 1. Preparation

A run of n equal letters at distance l implies
$2^{\sum a_i}\mid x_i-x_{i+l}$ at its start by multiplying the
recurrences and using coprimality with three. Thus runs have
length $O(\log p)$ by primitivity and the size bound. In particular
$K_l\gg p/\log p$. Suppose (2) fails along a sequence. We may take
$$
       M\log(2+M)=o(\log p),\qquad
       M\log(2+M)\,K_l/p=o(1).                                   \tag{3}
$$

We use the elementary word count
$$
 \#\{(a_1,\ldots,a_n)\in\mathbb N_{>0}^n:\ \sum a_i\le vn\}
       \ \le\ 2^{n v H_2(1/v)},\qquad v>1 .                       \tag{4}
$$
Weight words by $(1-1/v)^{\sum a_i}$ and sum the geometric
series. Choose constants
$$
  1+\omega+2/d<\rho<1/h,\qquad
  v>\gamma,\qquad (\rho/\gamma)\,v H_2(1/v)<1.
$$
Let $n_0=\lceil\rho\log_3 p\rceil$. A positive fraction of starts
have $\sum_{j<n_0}a_{i+j}\le vn_0$ by averaging, since
$A/p\to\gamma$.

Put $B_i=\lfloor iA/p\rfloor$, $b_i=B_{i+1}-B_i$,
$u_i=\{iA/p\}$. In general, for any window of n dates the
number of possible calendars $(b_i)$ is at most $n+1$ by the
translated floor cuts. We handle small s separately.

### Short state count

If $\max x\le p^{\rho'}$ for a fixed $\rho'<\rho$, take
$J=\lceil\rho\log p\rceil$ **shortcut** steps starting at each
odd state and let $Q_i$ be their odd count. The parity words
are all different by divisibility. To see the required high
average for $Q_i$, let $F(t)$ be the fraction of odd starts
whose first J steps have fewer than $tJ$ odd departures.
For such a start, the next $\lceil tJ\rceil$ native valuations
have sum at least J. By averaging
$F(t)\le\lceil tJ\rceil A/(pJ)$. Choose $t<1/\gamma$ so close
that $t>1/2$ and $\rho H_2(t)<1$. A positive fraction thus have
at least $tJ$ odd departures. The number of such binary words is
at most $2^{J H_2(t)}=o(p)$ by the binomial bound, a contradiction.
We may henceforth take $s>p^{1+\zeta}$, choosing
$0<\zeta<\rho-1-\omega$.

## 2. A polynomial whose values stay small

For $0\le i\le p$ let
$$
 E_i=\sum_{j<i}\log(1+1/(3x_j))-i(A/p-\gamma).
$$
Extend periodically. Then $|E_i|\ll p/s=o(1)$. Choose an
integer c with $2\max x\le 2^c x_0<4\max x$. Put
$$
 G_i=c+\sum_{j<i}a_j-B_i,\qquad
 Y_i=2^{G_i}x_i=2^c x_0\,2^{u_i+E_i},
$$
initially over a lap, then periodically. Thus $0\le G_i\le\log R+4$.
For every $j\ge0$ put
$$
 g_{i,j}=\lfloor u_i+j\beta\rfloor+G_{i+jl},\qquad
 Z_{i,j}=2^{g_{i,j}}x_{i+jl}
      =2^c x_0\,2^{u_i+j\beta+E_{i+jl}} .
$$
The floor identities give
$$
 \begin{split}
 g_{i+1,j}-g_{i,j}&=a_{i+jl}-b_i,\\
 2^{b_i} Z_{i+1,j}&=3Z_{i,j}+2^{g_{i,j}} .                       \tag{5}
 \end{split}
$$
In particular $g_{i,j}-j\beta$ lies in an interval of length
$W=\log R+6$ and is periodic in j of period r.

Set $\lambda=2^\beta$, $B=\lceil (s/p)^{1/d}\rceil$.
There is a nonzero integer polynomial $P=\sum_{k<d}P_k X^k$ with
$|P_k|\le B$ and $|P(\lambda)|\ll_d B^{1-d}$. Indeed order the
$(B+1)^d$ values for coefficients in $[0,B]$ in an interval of
length $O_d(B)$ and subtract two adjacent ones. The following
integer measurements therefore satisfy, uniformly in $i,t\ge0$,
$$
 D_{i,t}=2^{-\lfloor t\beta\rfloor}
                  \sum_{k<d}P_k Z_{i,t+k},\qquad
 |D_{i,t}|\ll_d Rs (B^{1-d}+Bp/s)\ll_d R p B.                     \tag{6}
$$
Integrality follows from the floors. The size bound follows by
replacing $2^{E_{i+(t+k)l}}$ by $1+O(p/s)$ before summation.
Hence $|D_{i,t}|\le p^{1+\omega+2/d+o(1)}$. Equation (5) gives
the same recurrence for D with forcing determined just by
the grades.

## 3. A finite valuation test

For fixed i write $g_j=g_{i,j}$. Let $k_*$ be the index
minimizing
$$
                      v_2(P_k)+k\beta
$$
among nonzero coefficients. This minimizer is unique and every
other value is at least $\sigma$ higher by the definition of q.
We claim there is some $t$ with $0\le t<J_*$ for which
$$
                      v_2(P_k)+g_{t+k}                              \tag{7}
$$
has a unique minimizer, where one can take
$$
 J_*=\min\{r,\ 2d(\lfloor W/\sigma\rfloor+2)+1\}=O_d(M).
$$
If using all r shifts, choose t so $t+k_*$ minimizes
$g_j-j\beta$ over j modulo r. Otherwise, start with t in
the middle of the allowed interval. If $k_*$ does not uniquely
minimize (7), some $k\ne k_*$ attains a value at most its value.
The residual $g_j-j\beta$ then drops by at least $\sigma$
on moving from $j=t+k_*$ to $t+k$. Replace t by $t+k-k_*$,
moving less than d places. More than $W/\sigma$ such drops
are impossible, and there is sufficient room on both sides.
This proves the claim in both cases.

Given the relative grades $g_{i,j}-g_{i,0}$ through $j=J_*+d-2$,
one can recognize such a t from (7). Every odd part $x_{i+jl}$
is odd. Therefore the valuation of $D_{i,t}$ equals the minimum
in (7) minus $\lfloor t\beta\rfloor$, since the minimum is
unique. In particular $D_{i,t}$ is nonzero and its valuation
recovers the missing common grade. This argument does not
require irreducibility of a polynomial depending on p.

## 4. Counting windows

Choose $n=\lceil C\log p\rceil>n_0$ with C large enough that
$2^n>2\max x$. Describe a window by

* the n calendar letters,
* the initial relative grades of the $J_*+d-1=O_d(M)$ columns
  and all changes of the relative grades during the window,
* the first $n_0$ native valuations of the base column and
  its initial grade.

The last item determines the first $n_0$ base grades by (5).
Thus all the corresponding forcings for (6) are known.
Two candidates for any initial measurement given these data
differ by a multiple of $2^{\sum_{j<n_0} b_{i+j}}\gg 3^{n_0}$,
using (5) and $A/p>\gamma$. The size bound (6) and the choice
of $\rho$ force equality. Advance the measurements with their
known forcings. At every later date, §3 recovers all the grades,
so the recurrence can continue through the full window.
The initial base state $Z_{i,0}$ is now unique by the same
divisibility argument with $n$ steps, increasing C if necessary
to dominate the fixed factor between $Y_i$ and $\max x$.
Its odd part identifies the start by primitivity.

It remains to bound the cost of the relative grades. Use adjacent
column differences. Each changes at most $K_l$ times per lap
by (5), and its total variation over the lap is at most $2A$.
On a random window the expected number of nonzero changes over
all adjacent pairs is $O_d(n M K_l/p)$, and the expected sum
of their absolute sizes is $O_d(nM)$. By Markov's inequality
we can retain a fixed positive fraction of starts satisfying
the word bound of §1 with **both** of these costs bounded by
a fixed multiple of their estimates. If $b$ changes occur,
encode their locations among $O_d(nM)$ possibilities and their
signed magnitudes with total $O_d(nM)$. By the binomial and
composition bounds this costs
$O_d(b\log(2+nM/b))$ bits for a given positive b, and no such
bits if $b=0$. The maximum is $o(n)$ by (3), since
$b/n=o(1)$ and $(b/n)\log(2+M)=o(1)$. Encoding b itself costs
$O_d(\log(nM+2))$. Initial adjacent differences have magnitude
at most $O(1+\log R)$ and cost $O_d(M\log(2+n))=o(n)$ bits,
by considering $M\le\sqrt n$ and $M>\sqrt n$ separately in (3).
Calendar and initial base grade have polynomially many choices.

By (4) the total number of descriptions for this positive fraction
of starts is at most
$$
      2^{o(\log p)+n_0 v H_2(1/v)}=o(p).
$$
This contradicts injectivity and proves (2).

## Scope

The argument gives no new lower bound on disagreement when the
order q of the winding is below d. It permits words with many
disagreements at every shift. It does not exclude all cycles
in the stated height ranges.

## Finite verification

[Winding.lean](Winding.lean) proves that the tilted weights are
distinct below the denominator, and proves both parts of the
bounded descent argument. Use the jumps $k-k_*$ and multiply
the weights, residuals and gap by q. The final lemma checks
the odd-term readout. For the numerical constants, use (4)
with the geometric weight $369/1000$ at $v=\gamma$ to bound
$$
 h\le \log(1000/369)+\log(369/631)/\gamma
 < 1224/851 - (572/739)/(1539/971)<0.94996.
$$
The integer comparisons behind these inequalities and the two
examples after (2) are checked by the kernel in the same file.
Run Lean 4.36.0 with Mathlib and
`lean -DwarningAsError=true Winding.lean`.
The cycle normalization, polynomial choice, asymptotic arguments
and counting proof remain written.
