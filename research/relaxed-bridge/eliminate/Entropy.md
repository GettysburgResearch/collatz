# Nearly full entropy after the binary horizon

**Explore · PROPOSED.** Here the starting octave is uniform
subject to a prescribed odd count near half of its bit length.
We obtain sharper bounds than [Postfix](Postfix.md) in this
regime, by using the **same short rational congruence twice**
on disjoint sets of bits. All arguments are elementary. The
conclusions concern entropy and exceptional sets, and need no
independence of successive pieces of a trajectory.

## 1. Result

Fix $b\ge1$ and $j$ with
$$
          p=j/b\in[0.45,0.55],\qquad d=(p-1/2)^2.
$$
Sample $x$ uniformly from the $\binom b j$ starts in
$[2^b,2^{b+1})$ whose first $b$ ordinary shortcut departures
have exactly $j$ odd parities. Let $\nu_m$ denote the law of
the **next** $m$ parities, equivalently the law of
$T^b x\bmod2^m$. Use binary Shannon entropy $\mathcal H$ and
$\gamma=\log_2 3$. Put $a=\min(m,\gamma j)$. Then
$$
         a-O(\log(2+a)+a d)\le \mathcal H(\nu_m)\le a+O(1).  \tag{1}
$$
In particular, for $|j-b/2|=O(\sqrt b)$, the entropy loss is
only logarithmic throughout the entire range, even for $m$
much shorter than $\log b$. The cutoff at $\gamma j$ comes
from the size of the actual integer after $b$ steps.

More precisely, for $1\le m\le\gamma j$, every set $B$ of
$m$-bit words and every $u\ge1$ satisfy
$$
        \nu_m(B)\le C e^{-c u}
          +C(m+1)^2\,2^{C(md+u)-m}|B| .                        \tag{2}
$$
All constants here are absolute. For instance any family of
at most $2^{(1-\delta)m}$ words for fixed $\delta>0$ has
exponentially small probability in $m$ whenever $p$ is close
enough to $1/2$ depending on $\delta$. This includes fixed
proportional deviations from half odd departures on the next
$m$ bits. Neither (1) nor (2) implies that these bits have a
joint law close to the uniform law in total variation.

## 2. Tools for a fixed set of positions

Given a fixed group of $h$ positions among the initial $b$
bits, call an assignment typical if its number $i$ of ones
satisfies $|i-ph|\le\sqrt{u h}$. Failure costs at most
$2e^{-2u}$ by [Postfix (4)](Postfix.md). Given all bits
outside the group, the chance of any single assignment
**and** typicality is at most
$$
               (h+1)2^{-h+C(hd+u)}.                            \tag{3}
$$
Indeed the count in the group is fixed by the outside bits,
and for a typical count,
$$
        \binom h i\ge 2^{h H_2(i/h)}/(h+1),
        \qquad 1-H_2(v)\le C(v-1/2)^2
$$
where $H_2$ is binary entropy. The first bound uses the modal
term for a binomial law of parameter $i/h$, and the second
follows by Taylor expansion near $1/2$ and boundedness
elsewhere. The case $h=0$ is trivial. In (3) we can take a
list of allowed assignments depending arbitrarily on the
outside bits and multiply the bound by its maximum size.

For each suffix of $l\le b$ initial parities use (6) of
[Postfix](Postfix.md), writing the input as
$x=x_0+2^{b-l}w$, $0\le x_0<2^{b-l}$ and
$2^l\le w<2^{l+1}$. Then
$$
            2^l T^b x=3^q z+3^j w+D_v,                         \tag{4}
$$
where $v$ is the suffix, $q$ its count of ones, $z=T^{b-l}x_0$.
Fixing the initial $b-l$ bits fixes $x_0,z,q$.

Except on an event of probability $O(e^{-cu})$ one has
**simultaneously** for every such suffix
$$
                              0\le D_v\le C2^{l+u}.             \tag{5}
$$
Indeed write $q_i$ for the odd count on the final $i$ initial
bits. The sum $\sum_{i<l}3^{q_i}2^{-i}$ dominates $D_v/2^l$.
By the hypergeometric tail bound, for all $i\ge u$ up to $b$
one has $q_i\le0.60i$ except for an exponentially small
probability in $u$. The part of the sum over these $i$ is
bounded since $0.60\gamma<1$, and the earlier terms total
$O((3/2)^u)$.

## 3. Longer words

Assume $b/12\le m\le \gamma j$. Work outside the exceptional
event of (5). Then $T^b x$ lies within $C2^u$ of $3^j x/2^b$
by (4). For a given residue modulo $2^m$ this leaves at most
$C(1+3^j2^{-m}+2^{u-m})$ integer possibilities for $T^b x$,
each admitting at most $C(1+2^{b+u}/3^j)$ inputs. Their product
is $O(2^{b-m+2u})$ since $2^m\le3^j\le2^b$. Divide by
$\binom b j\ge2^{b-Cbd}/(b+1)$, and use $b\le12m$.
This proves (2) in this range.

## 4. Shorter words and two simultaneous restrictions

Suppose $1\le m<b/12$. In the integer lattice
$$
           \{(Q,P)\in\mathbb Z^2:Q3^j\equiv P\bmod2^{2m}\}
$$
take a shortest nonzero vector in maximum norm. Its norm
$H$ is at most $2^m$, by comparing the residues
$Q3^j-P$ for $0\le Q,P\le2^m$. Both coordinates are nonzero
since $3^j$ is odd. Put
$$
    g=\gcd(P,Q),\quad t=v_2(g),\quad P'=P/g,\quad Q'=Q/g,
      \qquad M=v_2(Q'3^j-P').
$$
We have
$$
            2m-t\le M\le \log_2(3^j+1)+m < b,\qquad t\le m.
$$
Indeed $3^j>2^m$ excludes equality $Q'3^j=P'$, and the
remaining bounds follow from $0.45b\le j\le0.55b$, $b>12m$
and $\log_2(3^j+1)\le\gamma j+0.01$ since $j\ge6$.
All these choices are independent of the particular residue to
be tested.

Prescribe $T^b x\equiv c_0\bmod2^m$. We work under (5) and
require typicality of just two groups of positions defined below.
Their exceptional probabilities will be paid **once** for all
residues.

**The last $m$ initial bits.** Fix the first $b-m$ parities
and apply (4) with $l=m$. Then
$$
        3^j w+D_v\equiv 2^m c_0-3^q z\pmod{2^{2m}}.
$$
Multiplying by $Q$ shows that $Pw+QD_v$ is fixed modulo
$2^{2m}$. Its allowed interval has length $O(H2^{m+u})$,
so there are $O(2^u)$ possible exact values since $H\le2^m$.
On each line of constant value, two distinct admissible pairs
$(w,D_v)$ have maximum-norm distance at least $H$. Indeed
$(w-w',D_{v'}-D_v)$ lies in the original lattice. The whole
rectangle has diameter $O(2^{m+u})$, so by ordering along each
line the total number of possibilities is
$$
                             O(2^{m+2u}/H).                    \tag{6}
$$
Each $w$ uniquely determines the remaining parities.

**An earlier disjoint group.** Apply (4) again at $l=M$ and
now fix only the first $b-M$ parities. Put
$w_0=(Q'3^j-P')/2^M$, an odd integer. Then
$$
          w_0 w\equiv Q' c_0-
               \frac{Q'3^q z+P'w+Q'D_v}{2^M}\pmod{2^m}.
$$
The quotient is integral. By (5) it lies in an interval of
length $O((H/g)2^u)$ because $3^q z$ is fixed here. Thus
$w\bmod2^m$ has at most
$$
                            O(H2^{u-t})                        \tag{7}
$$
possibilities. This gives a list of that size for the first
$$
                          h=\min(m,M-m)\ge m-t
$$
bits of this suffix, by binary coding. All these bits belong
to the first $b-m$ parities. The list only uses the bits up to
$b-M$ and the fixed constants.

**Combining the two.** Condition first on all $b-m$ initial
bits. Membership of the earlier group in its list and its
typicality are then known. For the last group, (3) with (6)
bounds the conditional probability of a typical match by
$$
                 C(m+1)2^{-m+C(md+u)} 2^{m+2u}/H.
$$
Averaging, multiply this by the probability of a typical match
on the earlier group. For that event (3) with (7) gives the
bound
$$
                 C(h+1)2^{-h+C(hd+u)} H2^{u-t}.
$$
The product is $O((m+1)^2 2^{-m+C'(md+u)})$ since $h+t\ge m$.
In particular the norm $H$ cancels out. The list events were
necessary under (5), and bounding them requires no further
conditioning on (5). Sum over the prescribed residues, then
include the original exceptions from (5) and (3). This proves
(2).

## 5. Entropy and unconditioned starts

For $1\le m\le\gamma j$, apply (2) to the set of atoms of
mass at least $2^{-m+K(\log(2+m)+md+u)}$. Its size is at
most the reciprocal of this cutoff. Taking $K$ large, the
probability of the set is $O(e^{-c' u})$. Integrating this
tail bounds the expectation of $\log_2(2^m\nu_m(w))$ for
$w\sim\nu_m$ by $O(\log(2+m)+md)$, which proves (1) for
these $m$. The trivial upper bound is $m$.

For $m>\gamma j$, the lower bound follows by projection onto
the first $\lfloor\gamma j\rfloor$ bits. The upper bound
follows since $T^b x\le2\cdot3^j+(3/2)^b=O(3^j)$ by (4)
with $l=b$ and $D_v<3^b$. This proves (1) throughout.

In particular if the original octave is uniform without any
conditioning, then for $J\sim\mathrm{Binomial}(b,1/2)$ the
entropy of the next $m$ bits is
$$
          \mathbb E\min(m,\gamma J)+O(\log(2+b)).
$$
Indeed exposing $J$ costs at most $\log_2(b+1)$ bits. Its tails
outside the prescribed interval are exponentially small, and
the conditional entropy is always at most $b$. In the central
range average (1) using $\mathbb E b(J/b-1/2)^2=1/4$.
When $m\le0.70b$ one can sharpen this to
$m-O(\log(2+m))$ since all central counts have
$\gamma j\ge m$ and the trivial upper bound is $m$.

## 6. Prediction and a finite check

Let $p_i$ be the conditional probability of the next odd bit
given the first $i$ bits of the **future** word, under the
fixed-count law of §1. The initial parity word is hidden, and
$j$ is known. For $m\le\gamma j$ one has
$$
                \sum_{i=0}^{m-1}\mathbb E(p_i-1/2)^2
                                  \ll\log(2+m)+md .
$$
Indeed the chain rule expresses the entropy deficit in (1)
as $\sum_{i<m}\mathbb E(1-H_2(p_i))$. Use
$1-H_2(p)\ge 2(p-1/2)^2/\log 2$ by the second derivative
bound. Consequently even the predictor which always takes
the more likely bit, adapting to all future bits seen so far,
has expected correct count at most
$$
                 m/2+O(\sqrt{m\log(2+m)}+m\sqrt d)
$$
by Cauchy–Schwarz.

More generally choose a uniform index $I$ from $0$ to $m-l$,
independently of the word. Reveal $I$ and all earlier future
bits. For $1\le l\le m/2$ the expected total variation distance
of the conditional law of the next $l$ bits from uniform is
$$
                   O\left(\sqrt{l\,(\log(2+m)/m+d)}\right).
$$
Indeed each bit occurs in at most $l$ of these intervals. Thus
the average conditional entropy deficit is at most $l/(m-l+1)$
times the total deficit. The squared total variation distance
is bounded by the entropy deficit times $(\log 2)/2$, by
grouping the outcomes where probability exceeds uniform and
applying the binary relative entropy bound to that event.
For clarity, grouping decreases relative entropy by Jensen's
inequality, and binary relative entropy in natural units has
second derivative at least four in its first argument and
vanishes with its first derivative at agreement. Apply
Cauchy–Schwarz. This leaves open whether any particular short
initial segment of the future word becomes fair.

Run `python -B check_entropy.py` here. It checks the two cuts
and both list congruences at 612 parameter choices, including
184 for which removing the common factor shortens the earlier
group. It also exhausts four small octaves to measure the
entropy for $j=m=b/2$. For example it gives about $7.98290$
bits at $b=16$. The data are not used in the proof.

## 7. Prescribing an initial residue and its limitation

The same estimates allow a prescribed parity prefix of length
$e$, equivalently an arbitrary prescribed residue modulo $2^e$.
Put $b=e+B$. Fix the prefix, with $j_0$ odd letters, and
require exactly $q$ odd letters in the remaining $B$ bits.
Write $j=j_0+q$. Fix $\sigma>0$ and assume
$$
               p=q/B\in[0.45,0.55],\qquad
               \gamma j\le(1-\sigma) B .                       \tag{8}
$$
Then (1) and (2) hold with $d=(p-1/2)^2$, constants depending
only on $\sigma$, and $\nu_m$ the conditional law of the $m$
parities after date $b$. In particular the prefix can have length
proportional to $b$. The estimates are uniform in its actual
digits.

Here are the changes in the proof. There are now $\binom B q$
initial words, and all estimates on counts or suffix numerators
are used only on these $B$ free positions. In §3 take $l=B$
in (4) and $m\ge\sigma B/2$. The fixed term $3^q z/2^B$
just translates the real interval in the counting argument.
Its length is still at most $3^j+C2^u$ and $3^j\le2^B$.
Use $B\le2m/\sigma$ to divide by $\binom B q$. For smaller
$m$, the precision in §4 satisfies
$$
        M\le\log_2(3^j+1)+m\le(1-\sigma)B+1+m\le B
$$
for $B$ large enough. Both groups are therefore free positions
and the same argument applies. Bounded $B$ costs only a change
of constants. For the upper entropy bound at long lengths note
that $T^b x<3\cdot3^j$ directly from (4) with $l=b$, since
$D_v/2^b\le3^j\sum_{i=1}^b 2^{-i}<3^j$ by the affine formula.

**A counterexample to arbitrary prefix lengths.** Let $B$ be
even and large, $q=B/2$, $j=2^{2B}$, $e=j-q$, and prescribe
the first $e$ letters to be all odd. The entropy of the next
$B$ bits after date $b=e+B$ is then **bounded** as $B$ grows,
despite exact balance of the free bits. To see this, write
$x=2^e-1+2^e w$ with $2^B\le w<2^{B+1}$. Since
$T^e(2^e-1)=3^e-1$, (4) yields
$$
             2^B T^b x=3^j(1+w)-3^q+D_v .
$$
By repeated squaring $3^j\equiv1\pmod{2^{2B}}$. Therefore
$T^b x\bmod2^B$ is the reduction of the positive integer
$$
                    V=(1+w-3^q+D_v)/2^B .
$$
By (5) on the free suffix, $\Pr(V>C2^u)\le C e^{-cu}$
uniformly. Thus $\mathbb E\log_2 V=O(1)$, giving bounded
entropy. For instance the relative entropy against the
probability law proportional to $v^{-2}$ on positive integers
is nonnegative. This example violates (8). It leaves open
how far the allowed prefix lengths can be enlarged.
