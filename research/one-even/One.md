# One extra even move reaches any fixed unit from almost every start

**Exploratory manuscript · PROPOSED, SOURCE-QUALIFIED · 29 December 2026.**
This result would strengthen the move budget in a density version of the
[relaxed problem][relaxed]. It allows exceptional starting integers.
Universal convergence for ordinary Collatz remains open.

Use raw $U(x)=3x+1$ on odd inputs and $D(2w)=w$. The ordinary shortcut
is $T(2w)=w$, $T(2w+1)=3w+2$. A unit means a positive integer prime to 3.
Count a violation whenever $U$ is applied to an even input.
All densities below are ordinary natural densities.

## 1. Statement

For every fixed unit $y$, the set of starting integers admitting a path
to $y$ with **exactly one violation** has density one, under the inputs
in §2. The violation may be required to be at a state $s$ above any fixed
bound and satisfying the following thin divisibility restriction. Define
$$
      L(s)=\log_2(4+s),\qquad
      B(s)=\left\lceil\log_2\big(\sqrt{L(s)}\log_2 L(s)\big)\right\rceil .
$$
Require $2^{B(s)}\mid s$. In particular the permitted sites have density
zero. Any fixed positive constant factor may be put inside the outer
logarithm. For every fixed $K$ almost all launches admit at least $K$
**distinct** such sites on their ordinary path, each of which works by
itself. The conclusion holds simultaneously for any fixed finite list of
unit targets, with separate path choices.

For example, a starting integer that reaches 5 ordinarily cannot also
reach 85 ordinarily, since the futures of both are known and neither
contains the other. The theorem gives both targets as alternatives from
almost every start. The positive densities for visits to 5 and 85 imply
that zero violations cannot give the same result even for the one target 5.
For the particular target 1, zero violations at density one would imply
ordinary Collatz by the positive first-landing input below.

The general assertion proved here is about arbitrary eventually invariant
Boolean labels $f$ of **positive** mean $p$. We find a raw even site $s=2w$
on the ordinary path with $f(9w+2)=1$. Replace the division there by $UUD$.
The resulting state is $9w+2$, and the second multiplication was mandatory.
For the theorem use $f(z)=1_{\{\exists j\ge0:T^j z=y\}}$.
If $y$ is even, $y=2^r a$ with $a$ odd. The odd unit $a$ has an odd
unit parent $u=(2^e a-1)/3$ with $e>r$, by choosing the exponent modulo 6
to make $2^e a\equiv4\bmod9$. Its ordinary shortcut path visits $y$.
Thus $f$ has positive mean for even targets too.

## 2. Exactly what is imported

In addition to the [elementary prefix lemma](Timing.md), use the following
inputs. The links record arguments to review. None is certified here.

1. [Reading](Reading.md) uses the scalar pair bounds (2) and (P) of
   [PR 248][pair]. They concern fair binary digits.
2. Every eventually invariant Boolean label $u$ has a natural mean $p_u$.
   One written source is [PR 248, Renewal (2)][renewal].
   For $u_m(v)=u(\lfloor2^{m+v}\rfloor)$ and
   $Rv=\{v+\gamma\},\ \gamma=\log_2 3$, we use
   $$
      \lim_{D\to\infty}\limsup_{m\to\infty}
       \left\|\frac1{\lfloor D\sqrt m\rfloor}
       \sum_{d=1}^{\lfloor D\sqrt m\rfloor} u_m(R^d v)-p_u\right\|_2=0. \tag{1}
   $$
   The norm is for Lebesgue probability on the circle. This follows from
   [PR 248, Angular (1)][angular]. Indeed the constant coefficient tends to
   $p_u$ by partial summation. At nonzero frequencies with
   $\|\ell\gamma\|_{\mathbb R/\mathbb Z}\le1/(\sqrt D\sqrt m)$ that input
   gives limiting upper energy $O(1/\sqrt D)$. Elsewhere the averaging
   multiplier is $O(1/\sqrt D)$. The proof below needs (1) **only for
   the original success label $f$**.
3. For each odd unit $a\le M$ there are at least $cX/M$ odd launches
   in $(X/4,X]$ first landing at $a$ among odd values $\le M$, for
   $X\ge C M$. Here $c,C>0$ are absolute. This is
   [rStation 12, Theorem 14 (40)][landing] with the written inputs of
   Lemma 13 there. In particular the mean of visiting each odd unit is
   positive. We need only a limiting lower bound as $X\to\infty$ for
   each fixed $M$, with a uniform constant.

The result of the relaxed paper is motivation only. We do not use its
finite covering. The main new step is to amplify **one retained trial**,
as opposed to composing many edits on the same trajectory.

## 3. A uniform improvement with an arbitrary competing label

Let $g$ be any eventually invariant Boolean label of mean at most $1-\beta$
for some fixed $\beta>0$. With constants allowed to depend on $f$ and
$\beta$ but **independent of $g$ and its cutoff**, we show that arbitrarily
high intervals $[N,2N)$ contain at least $c_1 N$ odd units $x$ satisfying
$$
        g(x)=0,\qquad
        f(9T^i x+2)=1\quad\text{for some }i\ge1
        \text{ with }2^{B(2T^i x)}\mid 2T^i x .                    \tag{2}
$$
We can impose any fixed lower bound on $2T^i x$. The onset of this
statement can depend on $g$ and this lower bound.

### Choosing two labels

Set $\alpha=1-\gamma/2$. Let $v$ be uniform on $[0,1)$.
For each large $m$ choose an integer $d$ between $\sqrt m$ and
$D\sqrt m$ and set $k_-=-\lfloor d/2\rfloor,\ k_+=k_-+d$.
We can choose an absolute-in-$g$ finite $D$ so that for all sufficiently
large $m$ at least one such $d$ gives
$$
 \Pr\{g_m(R^{k_-}v)=0,\ f_m(R^{k_+}v)=1\}\ge p\beta/2 .
$$
Indeed translate the integral by $k_-$ and average over the consecutive
$d$. Equation (1) and Cauchy–Schwarz give the result after making the
loss from discarding the first $\sqrt m$ indices small. Only the zero
mode of $g_m$ needs to converge, to $p_g$.

Choose $\xi>0$ small enough in [Reading](Reading.md) to leave a union
of whole good cells of measure at least $\nu=p\beta/4$, using both labels,
with $K=D+1$ and offset allowance $m^5$. On those cells all candidate
states at the two count windows have the desired labels. The centers
are $\alpha k_\pm$.

### Choosing when to deviate

Take $h$ from [Timing](Timing.md) for tolerance $\xi/4$,
$H$ the nearest integer to $\alpha d$, and
$$
 t=8h,\qquad N=2^{m+\alpha t},\qquad x=\lfloor N2^v\rfloor .
$$
The two desired centers differ from $\pm H/2$ by $O(1)$.
Take $b=\lceil\log_2(\sqrt{4m}\log_2(4m))\rceil$.
This satisfies Timing (1). For small fixed $\delta$, every
$s=2T^i x$ with $1\le i\le h$ satisfies $L(s)\le4m$ and tends
uniformly to infinity, since $Tz\ge z/2$ and $Tz\le 2z$.
So $2^b\mid T^i x$ suffices for the stated site test.
A fixed extra factor inside the logarithm only changes $b$ by $O(1)$.

Condition on $x$ being odd and prime to three. On **each** lower cell
from Reading the real input $N2^v$ ranges over an interval of length
comparable to $2^{\alpha t-\lceil m^{2/3}\rceil}$. This exceeds
$3\cdot2^h$ by an exponentially growing factor, since $8\alpha>1$.
The log-uniform density varies by a factor $1+o(1)$ across a cell.
Consequently each cell has conditional weight $1+o(1)$ times its
length, and within each cell the low $h$ bits have the fair law with
first bit odd up to $o(1)$ total variation, by counting periods of
$3\cdot2^h$. Let $A$ be the successful prefix event in Timing,
$p_A$ its probability on that fair law. We have $p_A\ge\eta>0$,
and the probability of $A$ together with good lower cells is at least
$\nu p_A-o(1)$.

Crucially, the last $t-h$ bits are **not** claimed fresh given a cell.
On the entire original interval the low $t$ bits are fair subject to
the odd first bit up to $o(1)$ in total variation by the same period
argument, since $t<m$ for our choice of small $\delta$. Under that
fair law, given the first $h$ bits in $A$, both arms separately have
fresh ordinary increments from $h$ to $t$. The retained timing was
chosen on the prefix alone. By Chebyshev the chance that either centered
increment sum exceeds $\xi\sqrt m/2$ in magnitude is
$O(\delta/\xi^2)$. Choose $\delta$ sufficiently small that this is
below $\nu/2$, before using the possibly tiny lower bound $\eta$.
Thus the probability of $A$ and these excessive increments is at
most $\nu p_A/2+o(1)$, with no lower-cell restriction.

At date $t$ the two states differ from their linear predictions by
at most $m^4$ outside probability $o(1)$ by the fixed-date union
bound of Timing §4 with horizon $t$. This is a prefix test, since
the affine intercept depends on the parities. For either adjusted
count $q$ in the retained windows, writing $j=q-t/2$, one has
$$
             3^q2^{-t}N2^v=3^j2^{m+v}.
$$
Rounding the input costs at most $2^{-\alpha t+O_D(\sqrt m)}$ here.
Thus both actual states are among the candidates in Reading. All
intermediate states are above the two fixed cutoffs because $N2^{-t}$
tends to infinity and $E(w)\ge w$. The labels therefore pull back to
$g(x)$ and $f(9T^i x+2)$ respectively. We have proved (2) with positive
conditional probability at least $\nu\eta/2-o(1)$. Each integer has
conditional mass $O(1/N)$, giving the required count.

## 4. From positive improvement to density one

Fix a minimum violation height $B_0$. Call a raw even site $s=2w>B_0$
successful if it passes the divisibility test and $f(9w+2)=1$.
For a cutoff $M$ let $g_M(x)$ mean that the ordinary raw path from $x$
visits at least one successful site at most $M$. This is eventually
invariant for the shortcut since the skipped raw state $3x+1$ exceeds $x$.
The means $p_M$ exist and increase to some $p_*\le1$.

If $\beta=1-p_*>0$, apply (2) to $g_M$ with lower height bound $M$.
Choose $N>M$ sufficiently large and collect those $c_1N$ odd unit
starts, retaining one successful site for each. Let $M'>M$ cover
these finitely many sites. Apply input 3 at the **fixed** threshold
$L=\lceil2N\rceil$. From arbitrarily large $X$ the disjoint first odd
landing classes at the collected starts contain at least
$c c_1 NX/L$ launches. No raw even state at most $M$ occurred before
landing. Such a state would halve down to an odd state at most $M$
before or at the landing, which is impossible. Each of these launches
therefore has $g_M=0$ and $g_{M'}=1$. Taking natural densities gives
$$
                p_{M'}-p_M\ge c c_1/3 .
$$
The right side is independent of $M$, a contradiction as $M$ grows.

It follows that the union has lower density one already from the
finite-cutoff means. For any prescribed number of distinct sites
and any error tolerance, choose that many disjoint finite successive
height intervals, each furnishing a successful site with density
within the tolerance divided by the number of intervals of one.
Take a union bound on misses. This proves §1, including its assertion
about distinct sites, without interchanging a countable union and
natural density.

## 5. The ordinary obstruction

The proof allows the chosen two extra multipliers to change the ordinary
outcome. Erasing them by showing that their continuation always meets
the unedited one is not justified. In particular, for target 5 a positive
fraction of ordinary starts can never succeed, yet almost every one of
these starts has a choice of a successful deviation. The result concerns
the existence of a time on a typical forward path. It gives neither
reachability from every fixed integer with one violation nor a way
to dispense with that violation for the target 1.

[relaxed]: https://github.com/Leeham06972452/relaxed-collatz-conjecture/blob/a6790f95a53b4ff213d022bc57b35788e68a719a/paper.tex
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[renewal]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[angular]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
[landing]: https://rstation.ai/problems/collatz/papers/12
