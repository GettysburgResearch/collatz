# Separating the tilted law from affine copies

**PROPOSED written theorem.** We use the elementary dyadic
comparison of [PR 230, SPLIT §1][S]. Here the two terminal
values have a prescribed nonzero integer displacement.
The comparison must work without assuming eventual fusion.
This is the arithmetic input to [SHAPE](SHAPE.md).

## 1. Statement

Take $\theta=3/4$. Let $\mu$ be the law on $\mathbb Z_3$
coded by iid positive gaps with probabilities
$\theta(1-\theta)^{g-1}$. For a gap use
$F_g(x)=(3x+1)2^{-g}$, and take maps outermost first
when generating the address.

**Theorem.** For every integer $d\ge0$ and every **nonzero
ordinary integer** h,
$$
           \boxed{\displaystyle
            \mu\perp (x\mapsto 2^d x+h)_*\mu .}                   \tag{1}
$$
The requirement that h be integral matters. For example
$F_1 F_2$ and $F_2 F_1$ differ by a translation of $1/4$
up to sign, so the two-letter laws give a common component
after this translation. Nonzero powers of two without a
translation can also give overlap.

For a word w of k gaps write T for its total bit length,
$F_w x=B_w+3^k 2^{-T}x$, $D_w=2^T B_w$ and
$V_w=3^{-k}D_w$. The chronological bits consist of the
gaps in reverse order, each beginning with a one and then
zeros. They realize the map $F_w$ by successive affine
maps $x\mapsto (3^b x+b)/2$. For probabilities of such words
use
$$
                   \pi(w)=\theta^k u^{T-k},\qquad u=1-\theta .
$$
This is also the Bernoulli probability of that finite bit
string. The cylinder of the trit address is
$B_w+3^k\mathbb Z_3$.

## 2. Typical words and their real marks

For chronological bits write
$$
 W_j=2^j3^{-q_j},\qquad
 R_j=\sum_{i=0}^{j-1} b_i2^i3^{-q_{i+1}},\qquad
 q_j=\sum_{i<j} b_i ,
$$
so a segment applies $(x+R_j)/W_j$, and $R_T=V_w$.
The real limit R for infinite iid bits is finite and
nonatomic. Indeed $W_j\to0$ exponentially by the strong
law and $\mathbb E W_1^s<1$ for $0<s<1$ by strict
concavity and $\mathbb E W_1=1$. Hence $\mathbb E R^s<\infty$.
A finite set of largest atoms would be closed under both
inverse maps $y\mapsto y/2,(3y-1)/2$ by the stationarity
of R, which is impossible.

Use the following facts from [SPLIT §1][S].

* For any stride L and any initial position, the probability
  that more than $m/32$ among m sampled full future marks
  exceed a sufficiently large fixed K is $O(e^{-cm})$,
  uniformly in L. This is the backward fractional moment
  estimate there. Truncating marks can only decrease them.
* Compare two binary integers related by $x'=2^\ell x+c$
  for an integer $c$ and $\ell\ge0$. Align dates $i,i+\ell$.
  At every alignment, ordering by cumulative counts, the
  two states satisfy $z'=3^b z+C$ where b is the count
  difference and C integral. Their next parities must
  either agree or disagree as determined by the past.
  This is the direct paired update in that proof.
  Put $U=|C|/3^b$. Fusion means equal states and counts.
  On an agreeing L-bit block where the pair is still
  separate at the beginning and $U\le K_1$ at both ends,
  the conditional probability under fresh source bits
  is at most $1/16$ for sufficiently large fixed L,
  for any fixed $K_1$.

For the last assertion, at equal counts a nonzero C
of bounded magnitude cannot be divisible by $2^L$.
Otherwise the agreeing block has terminal normalized
offset $|C/3^b-(1-3^{-b})R_L|/W_L$. Its being at most
$K_1$ costs at most
$\Pr(W_L>\xi)+\sup_y\Pr(|R_L-y|\le2K_1\xi)$.
Take $\xi$ small and then L large. This uses the fresh
source bits even when the source is the arm of larger
count, since agreement is required throughout.

Fix $K_1=2K+1$ and such an L. Put
$m=\lfloor k/(4L)\rfloor$. We can require the following
of a k-gap word with probability tending to one.

1. $|T-k/\theta|\le k^{3/4}$ and $V_w\le e^{k^{3/4}}$.
2. For every starting position $0\le i_0\le 4k^{3/4}$,
   among the dates $i_0+iL,\ 1\le i\le m$, at most
   $m/32$ remaining real marks through date T exceed K.
3. Every remaining segment from a date through $k/3$
   to date T has $W_{\rm rem}\le e^{-c_1 k}$ with fixed
   $c_1>0$. Here the segment starts at any one date
   between 0 and $k/3$.

To justify these tests generate the chronological string by
iid bits conditioned on the initial one and end immediately
before the next one after k gaps. This realizes $\pi$.
Use the usual clock bound, domination by the full future
mark and a union bound over starts for the stride estimate.
For the segment bound use positive drift of $-\log W$
and an exponential lower deviation estimate over all the
indicated pairs of dates in the clock range, each separated
by a fixed multiple of k.

## 3. A nonzero displacement precludes early fusion

Suppose two such words w and v have lengths $T_w,T_v$
in bits and satisfy
$$
         B_v\equiv 2^d B_w+h\pmod {3^k}.
$$
Set
$$
   \ell=T_v-T_w+d,\qquad
   c=\frac{2^{T_v}(2^d B_w+h-B_v)}{3^k}.
$$
If $\ell\ge0$ the affine relation
$x_v=2^\ell x_w+c$ has integral offset. If $\ell<0$
reverse the arms, obtaining
$x_w=2^{-\ell}x_v-2^{-\ell}c$ with integral offset.
These claims follow on clearing the bit denominators
and using the congruence. Both $|\ell|$ and the log
of one plus the absolute integral offset are $O(k^{3/4})$
for fixed d,h. Indeed
$c=2^\ell V_w-V_v+2^{T_v}h/3^k$, and the last term is
exponentially small by positive real growth.

The relation makes the two formal terminal outputs satisfy
$y_v=2^d y_w+h$ identically. Both prescribed bit strings
are simultaneously realized by binary integers. Start
with any binary integer $y_w$, use this equation and
invert each specified chronological bit from its endpoint.
The inverse for a zero is $z\mapsto2z$, for a one it is
$z\mapsto(2z-1)/3$. These always give the prescribed parity.
This proves compatibility with the paired update, including
when the arms were reversed.

Align the two paths starting at dates
$\max(0,-\ell),\max(0,\ell)$ on w,v respectively.
The last paired dates are $T_w-d,T_v$. There cannot be
fusion by those dates. Indeed the two counts then would
agree, so w would have d final zero bits. The two states
at those dates would agree as well, forcing $h=0$.

At each pair of aligned dates through the first m blocks,
write $z_w,z_v$ for the states and $R_w^*,R_v^*,W_w^*,W_v^*$
for the marks and inverse slopes on the respective remaining
segments through the **actual** terminal dates. We have
$$
   z_v+R_v^*
      = 3^{q_v-q_w}(z_w+R_w^*)+h W_v^* ,
$$
where the q's are cumulative counts at those aligned dates.
Indeed the remaining actual lengths differ by d and both
final counts are k. After reordering by counts this gives
$$
                    U\le R_w^*+R_v^*+|h| W_v^* .
$$
By the good word conditions, at all but $m/16$ sampled
ends of blocks we have $U\le K_1$ for large k. This is
the replacement for the control by eventual fusion in
SPLIT.

## 4. Counting the matches

Fix both lengths and the oriented integral offset. Use
as source the arm at date zero, the other having $|\ell|$
initial bits already determined. Give the source iid bits
of bias $\theta$. At the final paired date the two
cumulative counts differ by at most d, so the numbers
of ones among their paired bits differ by at most
$d+|\ell|$.

The probability of at least $m/8$ paired disagreements
with that final count condition is at most
$$
        (\theta/u)^{(d+|\ell|)/2}
                               (2\sqrt{\theta u})^{m/8}.
$$
In fact use the geometric mean of the two paired
likelihoods along the source tree. The total weight
multiplier is one on forced agreement and
$2\sqrt{\theta u}<1$ on forced disagreement. This gives
the indicated decay, for example by dividing each weight
by the product of these multipliers to obtain a probability.
The count condition bounds the ratio of the actual
likelihood to the geometric mean.

With fewer disagreements at least $m/2$ blocks among
the first m must be agreeing, still separate and low at
both ends for large k, by §3. By the conditional block
estimate their probability is at most $2^m16^{-m/2}$.
Thus the required source prefixes have exponentially
small total probability. If the source is w, we may
sum over its last d untested bits. If the source is v,
its paired prefix determines w through $T_w-d$, leaving
at most $2^d$ possible endings. The word probabilities
of v and w differ by at most $e^{O(k^{3/4})}$ since
their counts are both k. In either case the total
$\pi$-mass of possible w is exponentially small even
after summing over the lengths and $e^{O(k^{3/4})}$
integral offsets.

Let E be the union of the k-trit cylinders for good v.
Then $\mu(E)\to1$, while the mass assigned to E by
$(2^d\cdot+h)_*\mu$ tends to zero by the last bound and
the vanishing bad-word probability. The total variation
distance is therefore one. This proves (1).

[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/SPLIT.md
