# A positive moment at zero drift

**Explore · PROPOSED.** This uses the uniform estimates of
[Restart §§1–3][restart] and the elementary fiber identities of
[Zero drift][zero]. The argument moves through several cuts at
**unequal grades**. At each cut we can use either one of two good
siblings as the driver. Picking the orientation separately at
each step avoids paying for the current grade difference in the
probability estimate.

## 1. The result

Fix an odd integer $a\ge3$, write $\gamma=\log_2 a$,
$\alpha=1/\gamma$, and let $T$ halve evens and send odd $x$ to
$(ax+1)/2$. Sample chronological parities independently with
probability $p$ of odd. For the length-$n$ prefix $w$, denote by
$r_w\in[0,2^n)$ the unique input representative with those parities.
Its grade is $Q_n(w)$, the number of ones, and its map is
$$
      u\longmapsto T^n(2^n u+r_w)=a^{Q_n(w)}u+z_w .
$$
Let $M_n$ be the number of words with the same map as $w$.
Set $M_0=1$. We use natural logs unless the base is shown.

There are $\beta,c_0>0$ and a compact neighborhood $I$ of $\alpha$
in $(0,1)$ such that
$$
 \boxed{\displaystyle
       \sup_{\substack{n\ge2,\ p\in I\\
                (\alpha-p)_+\,\log^2 n\le c_0}}
            \mathbb E_p M_n^\beta <\infty .}                    \tag{1}
$$
In particular at $p=\alpha$ the increasing sequence of
multiplicities has a finite limit with
$$
               \mathbb E_\alpha M_\infty^\beta<\infty .
$$
At this bias, for some $c>0$,
$$
 \boxed{\displaystyle
  \Pr_\alpha(M_\infty>M_n)
        \ll\exp\!\left(-c n^{1/3}(\log n)^{2/3}\right).}           \tag{2}
$$
This is the same exponent as for the expected **relative**
change in [Restart (5)][restart]. More generally a bound
$\mathbb E_\alpha(1-M_n/M_\infty)\ll e^{-f(n)}$ gives a
bound $O(\exp(-\beta f(n)/(1+\beta)))$ in (2).
Indeed on a change with $M_\infty\le e^{f(n)/(1+\beta)}$ the
relative change is at least $e^{-f(n)/(1+\beta)}$. Apply Markov's
inequality there and to the complementary large multiplicities.
Summing [Restart (5)][restart] for $j>n$ suffices, by the product
inequality for relative changes.

The proof of (1) will also give the finite-length estimate
$$
       \Pr_p(\log M_n>Ct)\ll e^{-ct}
             \quad\text{if }\ t\ge\log^2(en)                    \tag{3}
$$
in the stated range, **without** using the critical relative
change estimate. The motivation is that a sparse pattern of
mismatches on one short block can recover a whole suffix of a
sibling. The number of possible suffixes of good siblings admits
a bound under which the description costs sum to $O(t)$ over
dyadic lengths. The number of prefixes in a suffix class is
exactly a shorter multiplicity, letting us sum these costs with
a constant loss of probability at each scale.

## 2. A uniform two-sided comparison

Take $I$ small enough to exclude $1/2$, possible since
$a\ne4$. All constants below are uniform on $I$. Let $m$ be
a current length, take $t\ge\log^2(em)$, and write
$$
 \delta=(\alpha-p)_+,\qquad
 R=K\sqrt{mt}+\gamma\delta m .
$$
We will work at $m\ge C_0 t$, with $C_0$ sufficiently large.
Use the interval loss from [Zero drift §2][zero],
$$
   \max_{0\le i\le j\le m}
        \{j-i-\gamma(Q_j-Q_i)\}.
$$
Except with probability $O(e^{-ct})$ this loss is at most $R$.
Indeed the mean loss on each interval is at most
$\gamma\delta m$, and the maximum absolute deviation of the
centered prefix walk exceeds $K\sqrt{mt}/2$ with probability
$O(e^{-c K^2 t})$ by the bounded-increment maximal inequality.
Fix $K\ge1$.

For a pair $w,w'$ of siblings, the prefix grade difference is
$g_i=Q_i(w')-Q_i(w)$. Let $X_i=T^i(r_w)$,
$Y_i=T^i(r_{w'})$. The same arguments work with any common
quotient added at the start. For a suffix $v$ of length $\ell$
write
$$
         S(v)=\sum_{b<\ell:\ v_b=1}
                         2^b a^{-Q_{b+1}(v)} .
$$
The common endpoint at time $m$, expressed using the two grade
counts of the suffixes $v,v'$ starting at $i$, gives
$$
 Y_i=a^{g_i}X_i+D_i,\qquad
 D_i=a^{g_i}S(v)-S(v'),\qquad
           a^{(-g_i)_+}D_i\in\mathbb Z.                          \tag{4}
$$
Integrality follows from the first equality. If both losses
are at most $R$, then $S(v),S(v')\le m2^R$ and hence
$$
       |a^{(-g_i)_+} D_i|\le 2m\,2^{R+\gamma|g_i|}.              \tag{5}
$$

There is a set of **good words** of probability
$1-O(e^{-ct})$ with the following properties for every pair
of good words in one fiber.

* Both losses are at most $R$. The number of mismatches is at
  most $A_0 R$.
* Take $B=\lceil C_1 R\rceil$ with sufficiently large fixed
  $C_1$. At **any** start $i\le m-B$ with $s$ mismatches in
  the next $B$ letters, the number of mismatches after the block
  is at most
  $$
                A_1\big(t+s\log(eB/s)\big).                     \tag{6}
  $$
  Use $0\log(eB/0)=0$.
* Given $w$, $i$, $g_i$ and just the positions of those $s$
  mismatches, the entire suffix $w'_{[i,m)}$ is determined.

Here and below a statement on blocks is needed only when $B\le m$.
For the first item, (4) at $i=0$ gives $Y_0=X_0+d$ with $d$
an integer of absolute value at most $2m2^R$. For each fixed
$d$, reveal the driver letters in order, predicting mismatches
as in [Zero drift §3][zero]. Conditional on the revealed letters
the current driver state ranges as an odd slope times a free
integer plus a fixed intercept. The rival state has the same
property, so the next mismatch is known before the next bit.
At every mismatch multiply a martingale by $1/(2p)$ on a driver
one and $1/(2(1-p))$ on a zero. At other dates leave it unchanged.
It has mean one, and when the grades realign after $b$ mismatches
its value is $\rho^{-b}$ with $\rho=2\sqrt{p(1-p)}$ bounded
strictly below one. Union over $d$ with $A_0$ large enough
excludes the offending drivers at cost $O(e^{-cR})$.

For the third item $|g_i|\le A_0R$. Read the block in $w$.
With the mismatch pattern, both state residues modulo $2^B$
are known by parity bijectivity. Thus (4) gives
$a^{(-g_i)_+}D_i\bmod 2^B$. By (5) this specifies the integer
uniquely if it exists, since $C_1$ can be taken large in terms
of $A_0$ and $a$. Reading the remaining driver letters now
gives the rival suffix, by (4) and invertibility of $a$ at 2.
In particular no side information about the earlier parities
of either arm is needed.

For (6), enumerate the start $i$, starting grade difference
$|g_i|\le m$ also satisfying $|g_i|\le A_0R$, and the subset of
$s$ mismatch positions. For each such choice observe the $B$
driver letters. Recover the proposed affine relation (4) as just
described, ignoring impossible data. Conditional on the block,
use fresh independent driver letters to its right. The mismatch
indicators there are predictable for the proposed relation. To
see this also for $g_i<0$, use states modulo powers of 2, where
the initial slope $a^{g_i}$ is an odd unit. After any common
number of revealed letters, varying the driver input by $2^b$
for $b$ revealed letters changes both current states by odd
units, since each step divides the difference by two and may
multiply it by $a$. This proves predictability without
conditioning on the pair being siblings.

At the block end take $g=g_{i+B}$, known from $g_i$ and the
two blocks. If the final grades agree then among $b$ subsequent
mismatches there are $(b+g)/2$ driver ones and $(b-g)/2$ driver
zeros. The continuation martingale at the end equals
$$
            \rho^{-b}((1-p)/p)^{g/2}.
$$
For this driver exclude only the failure of (6) when
$g\log((1-p)/p)\ge0$. This costs $O(e^{-ct})$ after summing
over $i,g_i,s$ and the at most $\exp(s\log(eB/s))$ subsets
at each size, for $A_1$ large. The polynomial factors are
absorbed by the lower bound on $t$. For any two remaining
good words one orientation has the required sign. This gives
(6) in every case, since the mismatch counts do not change on
interchanging the two words.

## 3. The cost for a suffix of half the word

Write $Y=\log(em/t)$ and $r=R/m$. We will take $C_0$ sufficiently
large and $c_0$ in (1) sufficiently small that
$$
                    rY^2\le c_2                                 \tag{7}
$$
for an arbitrarily small fixed $c_2$ chosen below, whenever
$m\ge C_0 t$ and $\delta\log^2 m\le c_0$. Indeed
$(t/m)^{1/2}\log^2(em/t)$ tends to zero as $m/t\to\infty$,
and $Y\le2\log m$ at large $m$.

Put $J=\lceil 3Y\rceil$, $H=\lfloor m/(4J)\rfloor$.
Take $J$ consecutive disjoint segments of length $H$ from the
start of the word. By (7), $H\ge 2B$.
For a pair as in §2 let $b_j$ count mismatches after the $j$th
segment, $b_0$ counting all of them. Within that segment there
is a block of length $B$ with
$$
                       s\le2B b_{j-1}/H
$$
mismatches, by averaging over all possible block starts.
For every $s$ we have
$$
 s\log(eB/s)\le sY+C t.
$$
Indeed $B\le m$, and $s\log(t/s)\le t/e$.
Choose $c_2$ in (7) small enough that $2A_1 B Y/H\le1/2$.
This works since $B\le(C_1+1)R$ and $J\ll Y$. By (6),
$$
                 b_j\le b_{j-1}/2+C t .
$$
Since $2^J\ge m/t$ and $b_0\le m$, we have $b_J\ll t$.

Take one more block in the interval
$[\lceil m/4\rceil,\lfloor m/2\rfloor)$, now with
$s\le C B t/m\le C r t$. For a fixed good word $w$, the
possible suffixes of all good siblings after
$\ell=\lfloor m/2\rfloor$ letters thus number at most
$\exp(\Delta(m,t))$, where
$$
              \Delta(m,t)=C\big(\log m+t r Y\big).               \tag{8}
$$
Indeed by the last item of §2 we specify one block start and
$g_i$ with $O(\log m)$ nats, then its mismatch pattern. This
works with $w$ in the given orientation, irrespective of the
sign used for (6). The pattern cost is $O(\log m+r t Y)$.
For example, take $u=C B t/m\le B$, increasing $C_0$ if
needed. If $u<1$ the subset is empty. Otherwise the bound
follows from $\sum_{j\le u}\binom{B}{j}
\le(B+1)\exp(u\log(eB/u))$.

## 4. The counting step

In a length-$m$ fiber every word has the same probability.
Fibers with less than half their words good have total probability
$O(e^{-ct})$. In any other fiber fix **one** good driver.
All good words in the fiber belong to at most $\exp(\Delta(m,t))$
groups defined by their identical suffix after $\ell$.
Each such group's full size, including bad members, is
$M_\ell$ of any one of its prefixes. This is the cancellation
and extension property from [Zero drift §2][zero].

Groups with fewer than $M_m e^{-\Delta(m,t)}/4$ members
altogether contain at most a quarter of the fiber's words
among the groups meeting the good set. Thus at least a quarter
of this fiber satisfies
$$
               \log M_\ell\ge\log M_m-\Delta(m,t)-\log 4 .
$$
For any threshold $z$ we obtain
$$
 \Pr_p(\log M_m>z)
  \le 4\Pr_p(\log M_\ell>z-\Delta(m,t)-\log 4)+O(e^{-ct}).       \tag{9}
$$
The shorter prefix on the right is unconditioned. This avoids
a union bound over the many possible shorter fibers.

Iterate from $m=n$ with fixed $t\ge\log^2(en)$ until $m<C_0t$,
where $\log M_m\le C_0t\log2$. All comparison estimates apply
since $\delta\log^2 m\le c_0$. The error costs at most a
polynomial factor in $n$, absorbed into $O(e^{-c't})$.
The sum of (8) and the additive constants is
$$
 \ll \log^2(en)+t\sum_m
       \big(\sqrt{t/m}+\delta\big)\log(em/t)\ll t .
$$
In the first part of the sum the values $m/t$ increase at
least geometrically when read back from the last comparison,
and the second part costs $O(\delta\log^2 n)$. This proves (3).

## 5. Removing the lower bound on the tail parameter

At the biases allowed for length $n$, [Restart (2)][restart]
implies uniformly at every $2\le m\le n$ that
$$
                  \mathbb E_p(1-M_{m-1}/M_m)
                          \ll e^{-c\log^2 m}.                   \tag{10}
$$
Here are details on uniformity. Take the loss allowance
$R'=c_3m/\log^2 m$ of that estimate with $c_3>0$ small.
In its proof the constants for a biased tape use
$\rho<1$ uniformly and bounds on
$|\log(p/(1-p))|$ and $\max(p,1-p)$, all uniform on $I$
with the latter bounded below one. Thus $c_3$ and the
exponential constant may be fixed throughout $I$.
Shrink $c_0$ so $\gamma\delta m\le R'/2$ for every $m\le n$,
$m\ge2$. The chance of exceeding $R'$ on the driver is then
$O(\exp(-c m/\log^4 m))$ by the same maximal estimate as in §2.
Pair the driver with a uniformly sampled word in its fiber.
Both marginals are the original tape law. Their probability
of a final disagreement is the expectation on the left of
(10). Either one exceeds the loss allowance, or the driver
admits a fresh collision with both losses allowed, giving (10).

For large $t$ take $N=\min(n,\lfloor\exp(\sqrt t/2)\rfloor)$.
By (3), $\Pr_p(\log M_N>Ct)\ll e^{-ct}$. If $N<n$, sum (10)
over $N<m\le n$ to get
$$
    \mathbb E_p(1-M_N/M_n)\ll\sum_{m>N}e^{-c\log^2 m}
                                      \ll e^{-c't}.
$$
The same expectation is zero for $N=n$. A ratio $M_n/M_N>2$
therefore costs probability $O(e^{-c't})$. This proves a
uniform exponential tail for $\log M_n$ without the lower
bound on $t$ and gives (1) by integration.

**Scope.** The result supplies some positive moment. It does
not identify the supremum of the allowed moment orders and
does not apply at any fixed $p<\alpha$. The driver is sampled
under a product law. In particular these estimates do not
rule out any one deterministic cycle.

[restart]: ../fibers/Restart.md
[zero]: ../fibers/ZeroDrift.md
