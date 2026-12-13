# Exactly which triples can keep three distinct trajectories?

**PROPOSED.** The elementary exceptional example answers a question
left open in [PR 233, VANDERMONDE](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md).
The classification of the leading coefficient below is a written
argument conditional on that paper's asymptotic and its quantitative
coupling input. No assumption on convergence of ordinary orbits is used.

Let $X$ be binary Haar. Use three starts $3^{e_i}X+b_i$ with
nonnegative integer grades $e_i$ and signed integer offsets $b_i$.
At each shortcut step $T(z)=(3^a z+a)/2$ with $a=z\bmod2$, add
a to that arm's grade. A **counted merger** means equality of
both grade and state, which persists thereafter. Write $\tau$
for the first counted merger of any pair, $\sigma$ for the first
grade equality, and $G$ for the initial grade range. Let d denote
the smaller adjacent gap in sorted grade order, counting ties.

Use the normalization of VANDERMONDE (1)–(2), with
$V(g)=\prod_{i<j}|g_j-g_i|$ and $s$ the starting configuration:
$$
 H(s)=\lim_n \mathbb E_s[1_{\tau>n}V(g(n))],\qquad
        \lim_n n^{3/2}\Pr_s(\tau>n)=c_3 H(s),\qquad c_3>0 .
$$

**Classification.** Up to reordering and common grade shift, the
following are exactly the cases with $H(s)=0$.

* A pair of arms is already identical.
* The grades are consecutive and the states have the form
  $(Y,3Y+1,9Y+4)$. A merger occurs at the very next step.
* The grades are consecutive and the states have the form
  $(Y,3Y+2,9Y+8)$. Here
  $$
               \Pr_s(\tau>n)=2^{1-n}\qquad(n\ge1).                 \tag{1}
  $$

The forms mean identities of the affine starts, with Y the
lowest-grade arm. The third case has **no deterministic finite
deadline** even on ordinary positive inputs. In every other case
there is an absolute constant c giving
$$
                  H(s)\ge c(1+G)^2(1+d).                           \tag{2}
$$
In particular the positive coefficients are uniformly bounded
away from zero independently of the offsets. The use of the
arithmetic first-merger theorem for the full process is essential
to our interpretation as a limiting coefficient.

## 1. Branches and the exceptional examples

On fixing the low t bits, each arm is affine in the unread
binary input with slope 3 to its grade and integral offset.
Hence either parity of any chosen arm is available with probability
one half. All other parities are fixed relative to this choice.
With two arms $Y,3^gY+c$ in increasing grade order, and parities
$e,f$, their new gap and intercept before any reordering are
$$
          g'=g+f-e,\qquad 2c'=3^f c+f-3^{g'}e.                     \tag{3}
$$
A new counted merger is possible only across gap one, with
$e=1,f=0,c=1$. Indeed tied arms with the same next parity
update injectively on that branch, and a larger gap cannot
close in one step. A tie between different states persists with
matched parities for exactly $v_2(c)$ dates, followed by a split,
since each match divides the difference by two up to an odd factor.

In the second listed case the middle parity is opposite to both
others and the two dangerous edges block opposite choices. In
the third case all parities agree. A common odd step preserves
the third form by (3). A common even step gives the second form.
The lower arm's parities are fair independent bits, proving (1)
and the vanishing of H by the deterministic cubic growth bound
on V. For $Y=X=2^m-1$ all three arms follow the common odd branch
for m dates and $\tau=m+2$. At $X=-1$ all three states remain
$-1$ with distinct grades indefinitely.

## 2. Climbing to a large range with no merger

We give deterministic rules for picking branches. The cost refers
to the number of *prescribed* bits. Unrestricted waits at an initial
tie of all three grades cost no probability.

**Ties.** With all three grades equal and distinct states, wait until
the first unequal parities. This takes finitely many dates independent
of the choices, by the difference rule. Both branches give range one
with a tie, without any merger.

Suppose the range is positive and two grades are tied. As long as
that pair has matched parities, any mismatch between extreme grades
can be oriented to grow the range, by choosing the lower parity
even and upper odd. If the pair splits first, choose the singleton
odd when on top and even when at the bottom. This gives distinct
grades of range $G+1$. The choice is safe even for $G=1$.

For bounded range, reaching growth or splitting in this rule has
bounded cost independent of the intercepts. For representatives of
the two extremes let $v=v_2(3^G-1)$ while the range stays fixed.
If they match at the current date and the tie has not split,
choose the first bit of the lower state so that these two representatives
cannot match for $v+1$ consecutive letters. Matching that long
requires $(3^G-1)Y+c=0\bmod 2^{v+1}$, which rules out at least
one choice by the parity bijection. If the tie splits earlier
we can stop waiting at that date.

There is one detail at range one. When a split there produces
consecutive grades, it could in principle create one of the exceptional
triples. Both possible tied groups admit a remedy.

* For a bottom tie write the arms as $Y,Y+A,3Y+c$, with A odd.
  Name the lower arm Y that is even when the top is odd, so c
  is odd. After that choice the two consecutive offsets are
  $(3A+1)/2,(3c-9A-2)/2$. They cannot both be one, and they are
  both two only when $A=1,c=5$. In this last case take the other
  branch. In increasing order the new arms are $U,3U-1,3U+1$
  with $U=(Y+1)/2$. The upper tie has matched parity opposite
  the lower arm. Grow the range to two keeping the tie.
* For a top tie write the arms as $Y,3Y+c,3Y+b$ with c even
  and b odd. Taking Y even gives consecutive offsets
  $c/2,(3b+1-3c)/2$. They cannot both be one, and they are
  both two only when $c=4,b=5$. The other branch then gives
  $U,U+2,3U+5$ in grade order with $U=(3Y+1)/2$.
  Again grow to range two keeping the tie.

**Distinct grades of range two.** Write the consecutive offsets
as c and b, so the second arm is $3Y+c$ and the third is three
times the second plus b. Opposite extremes can always be oriented
to grow both the range and at least one gap without decreasing the
other. If only the middle parity differs, there is a choice producing
a tie without merger unless $c=b=1$, already excluded. Now use the
tie rule to reach three. If all match, c and b are even. On a
common even step they become $c/2,b/2$, and on a common odd step
$(3c-2)/2,(3b-2)/2$. Take the even step if either half is odd,
and the odd step otherwise. This produces at least one odd offset.
It cannot produce the pair $(1,1)$ since $(2,2)$ was excluded.
The preceding alternatives now apply.

**Distinct grades of range three.** When all parities agree
the two extremes can be forced to mismatch on the next date,
since $v_2(3^3-1)=1$. When only the middle parity differs, one
choice produces a tie across the gap of size one. Use that
choice if it is safe, then apply the tie rule. If it would
produce a merger, the offset across this gap is one. The other
choice increases this gap to two and reduces the other gap
to one, and gives offset two across the widened gap by (3).
Thus two parities agree across that gap at the next date.
Either the extremes differ or all agree. Both cases give growth.

**Distinct grades with $G\ge4$.** When the extreme parities
differ, orient to grow. While they agree the gaps remain fixed
or change by $(1,-1)$ or $(-1,1)$ as chosen, the latter two
available together precisely when the middle parity differs.
At a gap of size one, if necessary, force the change inward.
Then both gaps are at least two. In every other situation with
matching extremes, either choice of the next bit is safe.
At the first such free date choose the bit excluding $v+1$
matches of the extremes as above. Keep the gaps positive until
the mismatch and orient it to grow. Thus a unit increase of
range takes at most $v+2$ steps without a grade tie.

In particular, from distinct grades of bounded range at least
four, one can reach any larger prescribed range with distinct
grades and probability bounded below in terms of the two ranges.
We defer persistent ties to §5. There is no uniform bound on
how long a tie between distinct arms can last.

## 3. A comparison that ignores ties followed by separation

To get a lower bound uniform even for huge offsets, first kill on
**any grade equality**. For triples starting with distinct grades
write
$$
            H^0(s)=\lim_{n\to\infty}
                           \mathbb E_s[1_{\sigma>n}V(g(n))].
$$
We claim this limit exists and for some absolute $\beta>0$,
$$
                H(s)\ge H^0(s)=V(g(0))+O((1+G)^{3-2\beta}).
                                                                     \tag{4}
$$
There is no restriction on the initial integer intercepts. Here
we give the needed adaptation of VANDERMONDE §2–3, since its
estimate for actual mergers requires control of the offset.

Use [PR 233, RATES (3)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md)
with all its inputs. Up to the first grade equality it couples
the centered counts over m dates with three independent Brownian
motions of variance rate $1/4$, with sup error $m^{1/2-\gamma}$
except on probability $O(m^{-\gamma})$ for an absolute $\gamma>0$
when $G\le m^4$. Use the extension by independent increments
after grade equality from that statement. On the good coupling
event, disagreement of the grade-survival and Brownian survival
tests requires some initial pair's Brownian gap to have minimum
within $2m^{1/2-\gamma}$ of zero. This costs $O(m^{-\gamma})$
by one-dimensional reflection, since the extended discrete
process cannot cross without a tie. Start killed if any grade
already agrees.

Let $p=3/2$, $B_0=(1+G)^2$ and $W_m=1+(G/\sqrt m)^{20}$.
The Brownian Vandermonde killed on collision has expectation
equal to its initial value by the harmonic polynomial identity
in VANDERMONDE (3). On joint survival compare the two scaled
products of three gaps by telescoping. On the exceptional event
use Cauchy–Schwarz and the bounded sixth moment of the scaled
terminal spread, of order $O(1+(G/\sqrt m)^6)$ by the marginals.
Thus, reducing $\beta>0$ if necessary,
$$
     |\mathbb E_s[1_{\sigma>m} V(g(m))]-V(g(0))|
                         \ll m^{p-\beta} W_m(s).                    \tag{5}
$$
For $G>m^4$ this follows directly from those moments.

For completeness, for any $0<\lambda<p$,
$$
       \mathbb E_s[1_{\sigma>n} W_n(s_n)]
                        \ll_\lambda (B_0/n)^\lambda,\qquad n\ge B_0,
                                                                    \tag{6}
$$
where $s_n$ is the restarted configuration.
Take a sufficiently large fixed integer M. For a block of
$(M-1)n$ dates started at any configuration s we have
$$
    \mathbb E_s[1_{\sigma>(M-1)n}W_{Mn}(s_{(M-1)n})]
                              \le M^{-\lambda} W_n(s)
$$
for all sufficiently large n. Indeed the unrestricted estimate
from the binomial marginals is $C(1+M^{-10}W_n(s))$, enough for
$W_n(s)\ge4CM^\lambda$. Otherwise put $g=G/\sqrt n$ and
apply the coupling above. The limiting upper bound for this
weighted Brownian integral is $C'(M-1)^{-p}g^3$, by
[PR 233, SURVIVE (5)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/SURVIVE.md)
with the terminal polynomial weight. Here $g\le\sqrt{M-1}$
for M large. The comparison error is $o_M(1)$ uniformly, by
the same moment argument with higher moments, since M is fixed.
This gives the inequality with room as $g^3\ll1+g^{20}$ and
$\lambda<p$. Iterate starting at the larger of $B_0$ and the
fixed onset. The unrestricted moment bound starts the iteration
and bounds intervening dates by conditioning at the earlier
geometric deadline. This proves (6).

Take $\lambda=p-\beta/2$. For $n\ge B_0$ and $n\le l\le 3n$
the difference between the expectations defining $H^0$ at
$n+l$ and at n is
$O(n^{p-\beta}(B_0/n)^\lambda)$ by (5)–(6). These bounds
are summable on doublings and compare intervening dates by
starting one doubling earlier. The total change from $B_0$
is $O(B_0^{p-\beta})$. Apply (5) once at $B_0$ to get (4).
The inequality there follows by inclusion of survival events.
In particular for every fixed $\theta>0$ all sufficiently large
ranges with $d\ge\theta G$ give $H\gg_\theta G^3$.

## 4. A small gap next to a large gap

Suppose all grades are distinct. We show that for large G even
when $1\le d\ll G$,
$$
                          H(s)\gg dG^2 .                            \tag{7}
$$
Fix a sufficiently small absolute constant $a>0$ and
put $R=\lfloor aG\rfloor$. If $d\ge R$ use (4) directly.
Otherwise run the gap of the closest pair to its first exit
from $(0,R)$, at date L. The probability of exiting at R
is $d/R$ and $\mathbb E L\ll dR$ by the two-barrier calculation
in [Reflection §3](REFLECTION.md). Both are uniform in the offsets.

The other gap, still measured in its original orientation, is a
martingale with steps of size at most one. Before or at L it
moves by $G/4$ or more with probability $O(dR/G^2)$ by the
maximal second moment bound at the stopped time. One may first
truncate the stopping time and then take the limit. This cost
is at most $d/(2R)$ if a is sufficiently small. On the remaining
successful paths there has been no grade equality, and both gaps
at L are between $aG/2$ and $2G$, since the other gap started
at least at $G/2$. Their restarted H is $\gg G^3$ by (4).
Nonnegative harmonicity of H from VANDERMONDE (1) gives (7),
using bounded stopping times and Fatou. For distinct grades of
range at least four up to the fixed large onset, use the bounded
steering in §2 and then (7). This proves (2) on that range.

## 5. Two equal grades

For a positive initial range G with a nonmerged tie, let a
be the number of matching steps of the tied pair before their
mandatory split. This date is deterministic. Track the gap of
one such arm to the singleton in the original order, stopped
at zero, calling it $D_j$. Then $\mathbb E D_a=G$ and
$\mathbb E D_a^2\ge G^2$. On $D_a>0$ no merger has occurred.
On $D_a\ge2$ the outward choice at the split gives distinct
grades with gaps one and $D_a$.

Apply these facts in the following order to avoid an assumption
about the state reached at the split.

1. For $G\ge3$, keep only $D_a\ge3$, so the resulting range is at
   least four. The retained second moment is at least $G^2-4$.
   The choice costs one bit. By §4 this gives (2) on these ties.
2. Distinct grades of range three reach either distinct grades of
   range four or a nonmerged range-three tie with a bounded number
   of choices by §2. Both cases have now been handled.
3. For a tie at $G=2$, keep $D_a\ge2$. Its second moment is at
   least three. Distinct grades of range at least three suffice.
   For distinct nonexceptional grades of range two use §2 to
   reach range three or a nonmerged range-two tie.
4. For a tie at $G=1$, retain all $D_a>0$. For $D_a=1$ the
   two remedies of §2 ensure a nonexceptional range-two state
   at a cost of at most two bits, allowing a tie. For larger
   $D_a$ use the direct outward choice.

These estimates give the asserted lower bound by averaging over
the prefixes through date a and using harmonicity at the indicated
choices. Finally an initial triple tie of distinct arms passes with
probability one to range one with a nonmerged tie, as in §2.
This completes the classification.

The inferences about $H$ concern averages over the common
input. Even positive H does not imply survival on any fixed
positive ordinary input for all time.
