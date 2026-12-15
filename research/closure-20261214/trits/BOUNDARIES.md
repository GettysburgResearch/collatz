# The limiting law of an ordinary color boundary is purely atomic

**PROPOSED written theorem, source-qualified.** This is a statement
about actual opposite labels on neighboring positive integers,
sampled uniformly in a large octave and conditioned on the labels
differing. The limiting address distribution is supported on
dyadic rationals and dyadic multiples of thirds. More generally,
in the limiting coloring of the whole subdivided interval, the
sites of one color have countable closure and grow at most
polynomially in the subdivision depth.

An individual ordinary boundary need not be distributed as this
limit. In particular we do **not** infer eventual periodicity at a
fixed integer, or rule out nonconstant invariant colorings.

## 1. Statement

Let $T(x)=(3^e x+e)/2$ with $e=x\bmod2$, and let
$F:\mathbb N_{>0}\to\{0,1\}$ satisfy $F(Tx)=F(x)$. Suppose F has
natural mean $p\in(0,1)$. A nonconstant success indicator qualifies
by the inputs of [POTENTIAL §1][P]. Sample an integer
$2^n\le x<2^{n+1}$ uniformly, **conditional on** $F(x)\ne F(x+1)$.
Bisect this bracket repeatedly, choosing the unique child that
keeps opposite colors. In detail, write $P_0=0$, $x_j=2^j x+P_j$,
$$
       w_j=\mathbf1_{F(2x_j+1)=F(x)},\qquad
       P_{j+1}=2P_j+w_j,\qquad
       \theta(x)=\sum_{j\ge0}2^{-j-1}w_j .
$$
The endpoints $x_j,x_j+1$ have the same respective colors as
$x,x+1$ by invariance under doubling.

As n tends to infinity the distribution of the entire sequence
$w$ converges weakly to a universal probability law independent
of F and p. Its support in the **measure-one sense** is
$$
   \boxed{\quad
       0^\infty,\qquad
       \text{eventually alternating digits},\qquad
       \text{eventually all ones} .
          \quad}                                                  \tag{1}
$$
The combined limiting mass of the first two possibilities is
$1/2$ and that of the third is $1/2$. Thus $\theta(x)$ has a purely
atomic weak limit. This does not claim that every word in (1) gets
positive mass.

Consider simultaneously the colors of $2^j x+c$ for
$0\le c\le2^j$, all $j\ge0$. Encode them by equality to the
left or right endpoint color. There is a joint weak limit.
In it one of the original endpoint colors, called the lower
one below, has the following properties almost surely.

* A finite random K exists such that every site $2^j x+c$ of
  this color satisfies $Q_j(c)\le K$, where $Q_j$ counts odd
  departures and $T(0)=0$. One can take
  $\Pr(K>L)\ll (1+\log L)^2/L$ for $L\ge2$.
* Its number of occurrences at depth j is at most
  $1+\sum_{i=0}^K\binom ji$. All corresponding dyadic positions
  $c/2^j$, over **all** j, have countable closure.

The earlier [zero entropy theorem][Z] constrains the full
deterministic language. [Rational persistent boundaries][R]
identifies special rational addresses and a tripling obstruction
if they occur at an ordinary start. Here the additional
restriction comes from sampling conditioned on a disagreement.
We use [CUTS][C] and [POTENTIAL][P] including their inputs.

## 2. The conditional measure on affine probes

Write an arm as $3^k x+c$, $k\ge0$ integral and c integral. On a
common fair binary input x put its initial grade at k and add one
to its grade on every odd departure. At date t, on writing
$x=r+2^t v$ with $0\le r<2^t$, the current state is
$3^{G(t)}v+b$ with grade $G(t)$ and integer b. Equal affine
functions are called joined. They remain equal. For fixed finite
lists of arms the following procedure gives a finite measure
on nontrivial oriented splits.

At each real height h put the arms of grade at most h on the
lower side and the rest on the upper side. Retain only splits
with both sides nonempty. Integrate in h and take expectation
over the binary input. By [CUTS (1)–(2)][C] these measures
converge in total variation as $t\to\infty$. Include the anchors
$x,x+1$ on every list. Retain only the splits separating them,
and divide the limiting measure by $h(0,1)\ge1$ of POTENTIAL.
This is a probability measure, since the retained total at
time t is $\mathbb E|Q_t(x)-Q_t(x+1)|$. The two anchor
orientations have probability $1/2$ by the centered signed
difference. These laws are consistent under deletion of other
arms by construction. They define a probability $\mathbb P_*$ on
the countable system of arms.

For a fixed list, [CUTS (3)][C] shows that the limiting **actual**
colors conditioned on distinct anchor colors are obtained by
sampling this split and assigning opposite colors to its sides
in a fair order. Indeed each ordering has the factor $p(1-p)$.
The normalizing probability is asymptotic to
$4\sqrt{\mu/\pi}\,h(0,1)p(1-p)/\sqrt n$ where
$\mu=1-(\log_2 3)/2$. We need only arms with $c\ge0$.
In particular the descendants are covered, by the exact identity
$$
          T^j(2^j x+c)=3^{Q_j(c)}x+T^j c.                         \tag{2}
$$
Every finite set of descendants and every finite prefix of w
depends on finitely many such labels. Finite-dimensional
convergence gives weak convergence on the product of the finite
alphabets, a compact space. We can carry along the latent choice
of lower side using $\mathbb P_*$. The remaining proofs concern
that measure.

## 3. Simultaneous exclusion at high grades

For large integers L the key assertion is
$$
 \boxed{\displaystyle
 \mathbb P_*\{\text{some }3^k x+c\text{ on the lower side},
     \ L\le k\le2L,\ 0\le c\le2\cdot 3^k\}
               \ll\frac{(\log L)^2}L .}                            \tag{3}
$$
The list is exponentially large. Separate comparisons of a fixed
probe to each anchor do not suffice.

Apply the finite split procedure with all the indicated arms
and the two anchors. Let $\tau$ denote the first joining time
of the anchors. Let $N_t$ count distinct affine labels and let
$R_t$ denote their grade span. For each such label put
$B=b-3^{G(t)}r/2^t$, the residual after subtracting the
contribution of the common input. We use [CUTS §1, (6)][C],
with its size parameter $O(L)$:
$$
  \mathbb E \sum_{\text{distinct labels}}(1+\sqrt{|B|})\ll L+t,
       \qquad \mathbb E(N_t-1)\ll L/\sqrt t
                         \quad(t\ge C_0 L).                       \tag{4}
$$
Increase $C_0$ to cover both estimates. We also use
$\Pr(\tau>t)\ll1/\sqrt t$ from POTENTIAL.

Choose
$$
          m=\left\lfloor L^2/(A\log L)\right\rfloor,\qquad
          r_0=\lfloor m/2\rfloor
$$
with large fixed absolute A. All exceptional probabilities below
in the fair binary experiment can be made $O(L^{-20})$ by this
choice. The estimates involving $\mathbb P_*$ will be obtained
by integrating over split heights afterwards.

### No high arm can normally pass below an anchor by m

For a high arm follow $G(t)-t/2$ until its first value at most
$L/8$. At this first time t we have $t\ge2(k-L/8)\ge7L/4$.
All suffixes ending at t have at most half odd departures,
by the first passage. The residual is bounded absolutely:
the initial shift contributes at most
$$
             2\cdot3^{G(t)}2^{-t}
              \le 2\cdot 3^{t/2+L/8}2^{-t}\ll1 ,
$$
using $\log_2 3<7/4$, and each affine addition contributes
at most one half times $(\sqrt3/2)$ raised to the length of
its remaining suffix. In the displayed exponent one may use
$\log_2 3<1.59$ directly. The sum is bounded.
At fixed t the grade at first passage is fixed by the grid
of steps of size $1/2$. Since b is integral, only $O(1)$
distinct labels can make a first passage on that date on
each fixed input prefix.

From such a prefix the future parity tape for **each label**
is fair. To end at m with $G(m)-m/2\le L/16$ requires a
downward fluctuation of at least $L/16-1/2$. A binomial tail
and a sum over the $O(m)$ dates bound the probability of even
one such arm by $O(m e^{-cL^2/m})$. Both anchor grades are
below $m/2+L/16$ except with the same order of error. Thus
at date m all the high arms lie above both anchors outside
the required exceptional probability. This argument uses the
first passage **before** taking any union over the arms.

### Controlling how many labels remain when the anchors differ

We claim
$$
          \mathbb E[(N_m-1)\mathbf1_{\tau>m}]
                         \ll \frac{(\log L)^{3/2}}{L}.             \tag{5}
$$
First $R_{r_0}\ll L$ outside probability $O(L^{-20})$.
Indeed at $\lceil C_0 L\rceil$ all grades differ from half
the current time by $O(L)$ deterministically, with only
$O(1+\sqrt L)$ labels in expectation by (4). Condition at
this date and use a marginal fair tail at distance L for
the subsequent centered increments to $r_0$. Therefore
$$
              \mathbb E[R_{r_0}\mathbf1_{\tau>r_0}]
                              \ll L/\sqrt m .
$$

At $r_0$ sort the distinct labels in grade order. For adjacent
labels with gap d, the normalized offset in the comparison
$y'=3^d y+C$ satisfies $|C|/3^d\le |B_1|+|B_2|$.
The lower y has a fresh fair binary tape. By [POTENTIAL §2][P]
the conditional probability they have not joined at m is at most
$$
          \frac{C'}{\sqrt m}
              \left(1+d+\sqrt{\log(2+|B_1|+|B_2|)}\right).
$$
Sum over adjacent pairs. The number of nonjoined edges bounds
$N_m-1$ and the d's sum to the span. Residuals up to $m^{12}$
cost $O(\sqrt{\log m})$ per edge beyond the grade term.
For larger ones add $O(|B|^{1/4})$ per incident edge,
at total expected cost $O((L+m)m^{-3})$ inside the parentheses
by (4). Consequently the left side of (5) is at most
$$
 \frac{C''}{\sqrt m}\left(
       L/\sqrt m+\sqrt{\log m}\,(1+L/\sqrt m)+(L+m)m^{-3}\right).
$$
Here we used the anchor event at $r_0$ for the span and the
unconditional expected count for the other terms. This proves (5).


### Paying for later reversals

Order the distinct labels at m by grade and keep this order
permanently. Consider any terminal date $t\ge m$. When all
high arms were above the two anchors at m, a terminal split
separating the anchors and putting any high arm below the cut
has at least one **downward** crossing of that cut in the
retained order. Thus the length of such heights is bounded
by the sum of the negative parts of the final signed grade gaps
across the retained edges. No charge is needed when $\tau\le m$.

For an edge with initial gap d, the signed terminal gap still
has conditional mean d. By [CUTS §2, (8)][C] its expected
absolute value exceeds d by at most
$O(\sqrt{\log(2+d+|B_1|+|B_2|)})$, uniformly in the terminal
date. Half this excess bounds the negative part in expectation.
As $d\le m+2L$, use (5) for the edges of moderate residual and
the same fourth-root tail estimate using (4) at m for the others.
The expected charge is
$$
            O\left(\sqrt{\log m}\,(\log L)^{3/2}/L
                                  +(L+m)m^{-3}\right).
$$
On the exceptional prefixes at m where the high arms were not
all above both anchors, pay the entire final anchor gap. Its
conditional expected magnitude is $O(m+1)$ by the same edge
estimate applied to the two anchors, since their grades are at
most m and their residuals at most exponential in m. This costs
$O((m+1)L^{-20})$ in expectation. Now take $t\to\infty$ and
divide by $h(0,1)$. This proves (3).

## 4. All dyadic descendants

Summing (3) over doubled bands shows that $\mathbb P_*$-almost
surely the lower side has a largest k among the arms
$3^k x+c$ with $0\le c\le2\cdot3^k$. Call it K. The tail is
as in §1. For $0\le c\le2^j$ let $q=Q_j(c)$, and let
$0\le a_1<\cdots<a_q<j$ be its odd departure positions
numbered from zero. We have
$$
           \frac{c}{2^j}=\frac{T^j c}{3^q}
                       -\sum_{i=1}^q\frac{2^{a_i-j}}{3^i}.       \tag{6}
$$
In particular $0\le T^j c\le 2\cdot 3^q$. Thus every lower
descendant in (2) has $q\le K$. The parity dictionary on
$0\le c<2^j$ gives the claimed polynomial count, with the extra
one for the right endpoint. All the numbers in (6) for lower
descendants lie in a finite union, for $0\le q\le K$ and
$0\le T^j c\le2\cdot3^q$, of continuous images of the compact
countable sets
$$
                       (\{0\}\cup\{2^{-l}:l\ge1\})^q .
$$
This proves the countable closure assertion. In particular every
limit point is a rational with denominator dividing $2^a3^K$
for some integer $a\ge0$.

## 5. The bracket that persists

All finite identities between descendant colors at actual
ordinary starts hold almost surely in the joint limit, by
countability. In particular the two bracket endpoints retain
their respective colors at every depth, so $\theta=\lim_jP_j/2^j$
is a limit of **lower** positions, whether the lower color
is on the left or the right. The preceding section restricts
its denominator to powers of two and three.

We record the short arithmetic exclusions to keep track of
the binary representation at dyadic points. If a bracket
starts at $8v+4$, then both $8v+4,8v+5$ reach $3v+2$ in
three steps. Thus $P_j\not\equiv4\bmod 8$ at every $j\ge3$.
This is the obstruction also used in [R]. If
$\theta=A/(2^a3^b)$ in lowest terms with $b\ge2$, choose
arbitrarily large j with $2^{j-a}A\equiv4\bmod3^b$.
Such j exist since two generates the units, for example by
$v_3(4^{3^l}-1)=1+l$. The nondyadic expansion then gives
$$
            P_j=\lfloor2^j\theta\rfloor
                          =(2^{j-a}A-4)/3^b\equiv4\bmod8 ,
$$
a contradiction. So nondyadic addresses are eventually
alternating. For dyadic addresses a tail of all zeros can
only be the pure zero word, since a last one followed by
two zeros gives the same forbidden residue.

Finally, when the lower side is the right endpoint, (2) forces
$Q_j(P_j+1)\le K$. Neither the pure zero nor the alternating
case is possible. Indeed for $\theta=A/(2^a3^b)$ in either
case, $P_j+1-2^j\theta$ belongs for large j to a finite set
of **positive** rationals of odd denominator. Its first
$j-a$ parities are the same as those of $P_j+1$ by congruence
at two. Each of these positive rationals has infinitely many
odd departures since an eventual infinite sequence of halvings
would require a zero numerator. This contradicts the bound K.
Conversely an eventual all-one word has $P_j=2^j\theta-1$
at large j and its first $j-a$ parities are those of the
fixed point $-1$, hence all odd. This rules it out when the
lower side is left. The fair orientation now proves the two
mass statements in (1).

### What the order of limits leaves open

For instance, given any positive tolerance one can first choose
a finite list of rational addresses carrying all but that tolerance
of the limiting law. Any open neighborhood of that list then
captures at least the same lower limiting fraction of ordinary
disagreements. A sequence of irrational addresses can meet this
requirement. Reversing these limits to claim a rational persistent
bracket at an actual integer would require further control.

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/POTENTIAL.md
[Z]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/BOUNDARY_ENTROPY.md
[R]: https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md

