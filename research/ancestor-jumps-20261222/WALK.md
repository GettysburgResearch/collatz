# A measure on histories ending at one date

**PROPOSED.** This note builds the measure used in [Matching](MATCH.md) and
[Jump sizes](SIZES.md). The ballot argument follows
[PR 248, Profile §2][profile] and [Critical §5][critical].
The construction below uses no arithmetic equidistribution assumption.

## 1. Notation and the two ballot kernels

Read finite binary words in forward chronological order, including words
cut from the right end of an infinite past. Write
$$
 p=\log_3 2,\quad H=h_2(p),\quad \rho=(1-p)/p<1,\quad
 \kappa=(2\pi p(1-p))^{-1/2},\quad L_n=(1+n)^{-3/2}.
$$
Here $h_2$ is binary entropy. A word $w$ of length $n$ and count $q=q(w)$
has score $\sigma(w)=q-pn$ and Bernoulli mass
$P(w)=p^q(1-p)^{n-q}=2^{-Hn}\rho^{-\sigma(w)}$.
A positive word has strictly positive score on every nonempty prefix.
Define negative words by reversing the inequality. Both classes include
the empty word. No two different dates of one path have equal height.

Let $P_n^\pm(q)$ be the masses at count $q$ of the positive and negative
classes respectively. Put
$$
 U^\pm(h)=\sum_{n,q:\ \pm(q-pn)<h} P_n^\pm(q),\qquad
 \bar U^\pm(h)=U^\pm(h+).
$$
Strict inequalities matter at atoms. The empty word gives
$\bar U^\pm(0)=1$. For a centered score walk or its negative, killed on
leaving the positive half-line after time zero, the probability of going
from $a\ge0$ to $[b,b+1]$, $b\ge0$, in $n$ steps is at most
$$
                    C(1+a)(1+b)L_n.                              \tag{1}
$$
Indeed survival over $m$ steps costs at most $C(1+a)/\sqrt{m+1}$.
For $a<R=\lceil\sqrt m\rceil$ stop on reaching either boundary of
$(0,R)$ after at least one step or at $m$. The martingale bound for
the upper exit is $(a+1)/(R+1)$. The nonnegative stopped quadratic
$(x+1)(R+1-x)$ has drift $-p(1-p)$ before stopping, giving expected
stopped time at most $(a+1)(R+1-a)/(p(1-p))$. Use Markov for the time
cutoff. Apply this survival estimate to the first third and to the
reversed last third with opposite increments from $b+1$. A binomial
atom bound on the independent middle third supplies the last square
root, with at most two counts. This also proves (1) with weak boundaries
by increasing the starting height by one and shifting the target.

Consequently $U^\pm(h)\ll(1+h)^2$ for $h>0$. In fact the mass of any
interval of length $d$ of the renewal measure defining either $U$ is
at most $\bar U^\pm(d)$. Reversing the letters identifies a positive
word with a strict upper record at its last date. After the first record
in the interval, subsequent record increments restart independently,
and the remaining width is at most $d$. The negative case uses lower
records. In particular $U^\pm(h)\ll 1+h$ on the positive half-line.

For $s=q-pn>0$ bounded above, uniformly including arbitrarily small $s$,
$$
            n^{3/2}P_n^+(q)=\kappa U^+(s)+O(n^{-1/2}).            \tag{2}
$$
The negative version uses $-s$ and $U^-$. Here and below constants
in bounded-height estimates can depend on the upper bound. For a proof,
the bivariate power series of $P^-$ and $P^+$ multiply to
$(1-z(1-p+py))^{-1}$, by splitting at the unique minimum and reversing
the part before it. The logarithms have strictly negative and strictly
positive score support respectively. Take the positive part of the log
of the product, apply $z\partial_z$, and multiply by the positive series.
With $B_j(k)$ the binomial mass this gives
$$
 n P_n^+(q)=\sum_{i<n,\ a-pi<s}P_i^+(a) B_{n-i}(q-a).
$$
For $i\le n/2$, Stirling gives
$\sqrt n B_{n-i}(q-a)=\kappa+O((1+i)/n)$ on these bounded deviations.
For the rest use $O(\sqrt{n/(n-i)})$. The claimed error, including
the omitted renewal tail, follows on summing (1).

Write $P_n(h,q)$ for the mass from $h>0$ staying strictly positive
through time $n$ with count $q$. Uniformly for $h,y=h+q-pn$ positive
and bounded above,
$$
        n^{3/2}P_n(h,q)=\kappa U^-(h)U^+(y)+O(n^{-1/2}).           \tag{3}
$$
Split at the minimum. If it occurs by the midpoint, sum over the
reversed negative piece of loss $d<h$ and use (2) on the remaining
piece of gain $y-h+d$. Extending the short piece to all lengths gives
the product measure of losses $d<h$ and gains $e<y-h+d$.
For a later minimum the symmetric expression has $e<y$ and $d<h-y+e$.
Together these two regions partition $d<h,e<y$ except for
$e=y-h+d$. Equality requires the two lengths to sum to $n$ by
irrationality, so costs $O(L_n)$ in the product measure by (1).
The short-piece extensions cost $O(n^{-1/2})$, as does replacing the
long-piece normalization by $n^{3/2}$, using
$\sum_{i\le n/2}i L_i=O(\sqrt n)$. This proves (3).

## 2. A consistent measure for all ceilings

The renewal function $U^+$ is harmonic for the reversed walk with
increment $-\sigma(e)$, killed at zero. For $h>0$,
$$
                   U^+(h)=\sum_{e=0,1}P(e)U^+(h-\sigma(e)).       \tag{4}
$$
For instance, start (3) at height 1 and choose arbitrarily large $n$
and integral $q$ so that $y=1+q-pn$ tends to $h$ from below. Split
off the last step and use (3) at positive predecessor heights.
Nonpositive ones contribute zero. Left continuity gives (4), including
the case of a predecessor tending to zero from below. Right limits
give the weak-boundary version on $h\ge0$ with $\bar U^+$.

On left-infinite strings, let $u_m$ be the last $m$ letters, $u_0$ empty,
and $S_m=\sigma(u_m)$. Define a finite measure $\nu_h$ by
$$
 \nu_h\{u_m=u\}=P(u)\,\mathbf1_{\{\max_{0\le i\le m} S_i<h\}}\,
                                U^+(h-\sigma(u)).                \tag{5}
$$
It is zero for $h\le0$. Use $\le$ and $\bar U^+$ for $\bar\nu_h$.
Consistency follows from (4) by prepending one bit. For any higher
ceiling, restriction to paths satisfying the lower ceiling forever
gives exactly the lower measure. Indeed impose the lower ceiling to
depth $m$ under the higher measure. On every such cylinder the two
terminal weights differ by at most the renewal mass of a bounded
interval, uniformly in $m$. The sum of the errors is $O_h(m^{-1/2})$
for fixed ceilings by the survival estimate. This works for either
choice of endpoints, also on any fixed earlier cylinder.

Thus taking increasing integer ceilings defines one sigma-finite
measure $\nu$, carried by their union. Put $C=\sup_{m\ge0} S_m$.
We have $S_m\to-\infty$ almost everywhere. In fact for each fixed
ceiling $h\ge0$, (1) and (5) give
$$
 \bar\nu_h\{h-S_m\in[a,a+1]\}
                    \ll(1+h)(2+a)^2 L_m,\qquad a\ge0.            \tag{6}
$$
Sum over $m$ for bounded $a$. Hence $C$ is a maximum,
$\nu_h=\nu|_{\{C<h\}}$ and $\bar\nu_h=\nu|_{\{C\le h\}}$.
There are infinitely many ones almost surely. For example an eventual
all-zero past has zero mass by (5) and the linear growth bound.

Two consequences will be useful.

* Splitting off any fixed last word $u$ costs $P(u)$ times the same
  measure $\nu$ on the older past, before imposing any ceiling. This
  follows by taking the ceiling to infinity in (5). With a ceiling
  imposed, retain the suffix inequalities and subtract $\sigma(u)$
  from the ceiling on the older past.
* At the unique maximizing date $m$ the last word $w=u_m$ is positive,
  and the older past has all nonempty suffix scores negative. Conversely
  these conditions suffice. Thus on this part the measure is
  $P(w)\eta$, where $\eta=\bar\nu_0$ is a probability measure. A
  nonempty suffix cannot have score zero.

## 3. Intercept control

For the shortcut $T(2a)=a,\ T(2a+1)=3a+2$, write the branch map
for a word with ones at $i_1<\dots<i_q$ (zero based) as
$$
 F_u(z)=\frac{3^q z+D(u)}{2^m},\qquad
 D(u)=\sum_{k=1}^q 2^{i_k}3^{q-k},\quad
 R(u)=D(u)/3^q,\quad B(u)=D(u)/2^m .
$$
It acts on ternary integers with the word prescribed. In this use
there is no parity test on a ternary integer. In forward order
$R(u)=\sum_{i:u_i^{\rm bit}=1}3^{-\sigma(\text{prefix before }i)}/3$.
In reverse order $B(u)$ is the sum, over ones, of half the multiplier
of the following suffix. Thus
$$
          B(u_m)\le B_\infty:=\tfrac12\sum_{i\ge0}3^{S_i}.
$$
This majorant is integrable on each $\bar\nu_h$ by (6).
Also on positive words of length $n$ with fixed score $s>0$,
$$
           \sum_w P(w)R(w)\ll (1+s)L_n.                          \tag{7}
$$
At a prefix height in $[a,a+1)$ use (1) on both pieces, obtaining
$O((1+a)^2(1+s)L_i L_{n-i})$. Sum against $3^{-a}$ and use
$\sum_{i=0}^n L_i L_{n-i}\ll L_n$ by splitting at the midpoint.

[profile]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PROFILE.md
[critical]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/CRITICAL.md
