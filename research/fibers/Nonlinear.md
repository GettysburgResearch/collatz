# Polynomial images and algebraic curves in the trit plane

**Explore · PROPOSED.** Assume [Moving](Moving.md) including its
Rényi rate input. Keep its geometric-gap law $\mu$ on $\mathbb Z_3$
with $\tau<p<1$, $\tau=0.6090897679\ldots$, and write $\nu=\nu_3$.
All coefficients and offsets below are in $\mathbb Z_3$.
All depths may run through arbitrary sequences tending to infinity.

## 1. Two results

**Moving polynomials.** Let $P_h$ be arbitrary polynomials of
bounded degree, and let $\mu_h$ denote reduction modulo $3^h$.
Then
$$
 \max_b \operatorname{ov}\big(\mu_h,(P_h+b)_*\mu_h\big)
                         = e^{-o(h)}                             \tag{1}
$$
if and only if there exist $r_h\ge0$, $d_h\in\mathbb Z$ with
$r_h+|d_h|=o(h)$ such that **coefficientwise**
$$
 P_h(X)-P_h(0)\equiv 3^{r_h}2^{d_h}X\bmod 3^{h-o(h)} .             \tag{2}
$$
As with Moving (1), this gives uniform exponential loss outside
any fixed relative tolerances in (2), including under arbitrary
changes to the linear part of a genuinely curved polynomial.

**Fixed curves.** Suppose $F(X,Y)$ is fixed, nonconstant and
irreducible over $\mathbb Q_3$. Allow arbitrary translations
$a_h,b_h$. Consider any positive measure on pairs $(X,Y)$ with
each marginal bounded by $\mu$, supported on
$$
                 F(X+a_h,Y+b_h)\equiv0\pmod{3^h}.                \tag{3}
$$
Its mass is at most $e^{-ch}$ for some $c=c(p,F)>0$ at all
sufficiently large depths unless $F$ is linear. This bound
applies to *any dependence* between the coordinates under the
marginal constraints. It immediately extends to a fixed product
of nonlinear irreducibles by taking one factor to a fixed fraction
of the precision, allowing for coefficient normalization.

A line with rational nonzero slope other than $3^r2^d$,
$r,d\in\mathbb Z$, has the same exponential obstruction by
(1)–(2) and clearing denominators, exchanging the coordinates
when necessary. For a fixed irrational slope one must keep
the approximation condition at the depths tested.

## 2. Facts about large mass

Call a sequence of laws **admissible** here if it is supported
on pairs of infinite gap tapes and each marginal is dominated
by $e^{o(h)}$ times the product law. The two address projections
are denoted by $X,Y$. Overlap (1) is equivalent to having
admissible laws with $Y=P_h(X)+b_h\bmod3^h$ for some offsets.
One can lift the normalized common mass on the output by sampling
each tape conditionally on that output. In reverse, rescale
by the domination bound and project. The same lifting works for
(3). We may condition these laws further on any event of probability
$e^{-o(h)}$.

Here are two observations for later use.

* The original mass of any ball of depth $t$ is at most
  $(2-p)^{-t}$. Given the preceding gaps, a prescribed next
  trit forces at most one parity for the next gap. Thus under
  any admissible law and at any fixed $\delta>0$, the maximum
  mass in a ball of depth $\lfloor\delta h\rfloor$ tends to zero.
  If a polynomial $R_h$ of bounded degree has
  $\nu R_h(X)\ge m_h$ on a set of probability $e^{-o(h)}$,
  **each coefficient** has valuation at least $m_h-o(h)$.
  Condition on that set, take degree plus one points distinct
  modulo $3^{o(h)}$ by letting $\delta$ go to zero slowly, and
  interpolate. All denominator valuations are $o(h)$.
  Translations by integral constants preserve this conclusion.

* For $k\asymp h$ known outer gap count let $U$ be the first
  $k$ gaps of one tape, $S$ their sum. Write $U$'s address as
  $x_0$ and the remaining tail as $\xi$, so
  $X=x_0+3^k2^{-S}\xi$. Under admissibility,
  $S=k/p+o(h)$ in probability by exponential concentration.
  We can fix $S$ at a typical value at inverse polynomial cost.
  Then
  $$
               H(U\mid X\bmod 3^k)=o(h).                         \tag{4}
  $$
  Indeed each allowed word in the reverse chronological gap
  representation has probability at most
  $e^{o(h)}p^k(1-p)^{S-k}$, so [Moving §2](Moving.md)
  applies. The same holds for two outer words with their two
  sums fixed jointly.

## 3. Comparing tails

Suppose we fix two such counts $k,l\asymp h$ with $k-l=o(h)$,
and typical sums $S,T$ on an admissible law. Denote the two
outer words by $U,V$ and write
$$
          X=x_0+3^k2^{-S}\xi,\qquad Y=y_0+3^l2^{-T}\eta .
$$
Suppose the two residues $X\bmod3^k,Y\bmod3^l$ determine one
another up to $o(h)$ conditional entropy in either direction.
Then $H(U\mid V)+H(V\mid U)=o(h)$ by (4). Suppose also that
given both words we have a relation
$$
             \eta\equiv A(U,V)\xi+B(U,V)\pmod {3^m},
               \qquad m\asymp h,\quad \nu A=0.                   \tag{5}
$$

On a set of word pairs of probability tending to one,
$$
         A(U,V)\equiv2^d\bmod 3^{m-o(h)},\qquad |d|=o(h).        \tag{6}
$$
In fact the expected relative entropy of the first tail given
$U$ from the original independent tape is $o(h)$ by the chain
rule and admissibility. Conditioning also on $V$ costs at most
$H(V\mid U)=o(h)$. Similarly for the other tail. Therefore for
most pairs each conditional marginal divergence is $o(h)$.
Each tail then has likelihood ratio $\le e^{o(h)}$ against its
original law outside a set of vanishing conditional probability.
This follows by Markov on the positive log likelihood, since
the integral of the negative part is bounded by $1/e$. Retain
the part satisfying both bounds. This witnesses overlap at
least $e^{-o(h)}$ for (5), and the uniform form of Moving (1)
proves (6). All little-oh tolerances here can be chosen
deterministically by a diagonal argument.

## 4. Moving polynomial proof

Suppose (1) holds and use the admissible laws in §2. Let
$P=P_h$. The minimum valuation of the nonconstant coefficients
is $o(h)$, since otherwise $Y$ would be confined to a single
ball of linear depth along a subsequence. Thus the minimum
valuation in $P'$ is $o(h)$, with a difference of at most
$\log_3\deg P$. By §2 interpolation, $\nu P'(X)=o(h)$ in
probability. Fix a typical value $r=o(h)$ and the ball of
$X\bmod 3^{r+1}$, retaining admissibility. Within that ball
$$
             \nu\big(P(u)-P(v)\big)=r+\nu(u-v)
$$
by Taylor expansion.

Let $J$ be the least valuation of coefficients of degree at
least two, capped at $h$. Suppose $h-J\gg h$ on some subsequence.
Take
$$
    k=\lceil(h-J)/2\rceil,\qquad l=k+r,\qquad m=h-k-r.
$$
The residues at the two cuts determine one another exactly,
and $m\asymp h$. Fix the two sums as in §2.
Since $J+2k\ge h$, Taylor expansion about $x_0$ gives (5)
with
$$
                 A=2^{T-S}P'(x_0)/3^r.
$$
Indeed the constant $P(x_0)+b_h-y_0$ is zero modulo $3^l$
on each occurring chart. Also $P'(x_0)\equiv P'(X)$ modulo
$3^{h-k}$ by $J+k\ge h-k$. By (6), after choosing a frequent
$d$ at a cost of at most $O(\log h)$ in log probability,
$$
                  P'(X)\equiv3^r2^{S-T+d}\bmod3^{h-k-o(h)} .
$$
Interpolation forces $J\ge h-k-o(h)$, impossible for our $k$.
Consequently $J=h-o(h)$.

It remains to read the linear coefficient. Work to depth $J$,
where $P$ is affine. Its linear coefficient is $3^r u$ with
$u$ a unit. Reveal the first $r$ gaps of $Y$. Their sum $t$
is $o(h)$ in probability by geometric tails. Fix the entire
word at cost $e^{o(h)}$ in domination, since there are only
$e^{o(h)}$ possibilities in that range. The remaining $Y$
tail and the original $X$ now obey a unit relation of slope
$2^t u$ to depth $J-r$, still with admissible marginals.
Moving (1) gives (2).

Conversely start with one shared independent bit tape.
Prepend to the $Y$ tape a word of length $L=\max(r,-d)$
with $r$ ones and to $X$ a word of $L+d$ zeros, all in
outer-first order. Both prefixes have sublinear length.
This realizes slope $3^r2^d$ at the cost of only subexponential
marginal domination. The translation is free. By (2) the
difference $Y-P_h(X)$ is therefore constant up to depth
$h-o(h)$. Fix its remaining trits by pigeonholing.
This proves (1).

## 5. Curves

Suppose (3) admits mass $e^{-o(h)}$. Lift it to admissible
laws and write $x=X+a_h$, $y=Y+b_h$. If $F$ is univariate,
§2 already gives a contradiction. Otherwise
$$
                     \nu F_X(x,y),\ \nu F_Y(x,y)=o(h)
$$
in probability. Indeed $F$ and either partial derivative are
coprime, so their polynomial ideal contains a fixed nonzero
polynomial of $x$ alone, clearing constant denominators as
necessary. Use (3) and §2.

After exchanging the two axes on a subsequence if necessary,
fix these two valuations $u\ge v$, both $o(h)$, and fix
$x,y$ modulo $3^{u+1}$, retaining admissibility.
Use §3 at
$$
 k=\lceil h/2\rceil,\qquad l=k+u-v,\qquad m=h-k-u .
$$
The residue requirement holds. For instance two points equal
in $x$ mod $3^k$ have $y$ equal mod $3^{k-v}$, since
varying $y$ alone within the chosen ball adds $v$ to the
valuation of the change by Taylor. The reverse argument gives
$x$ equal mod $3^{l-u}$ when $y$ agrees mod $3^l$.

Linearize (3) at $(x_0+a_h,y_0+b_h)$. Terms of order two and
higher vanish mod $3^h$, the constant is divisible by
$3^{k+u}$, and (5) holds with
$$
            A=-2^{T-S}(3^{-u} F_X)/(3^{-v} F_Y)
$$
evaluated at that center. The derivatives there agree with
those at $(x,y)$ mod $3^k$. By (6), again fixing a frequent
$d$, we get for $\lambda_h=3^{u-v}2^{S-T+d}\in\mathbb Z_3$
$$
         F_X(x,y)+\lambda_h F_Y(x,y)\equiv0\bmod3^{h/2-o(h)}
$$
on an admissible law. Apply §2 to the resultant in $Y$ of
$F$ and $F_X+\lambda_h F_Y$ (use formal degree bounds).
All coefficients as a polynomial in $x$ tend to zero
3-adically, by its integral Bézout identity.

Take a converging subsequence $\lambda_h\to\lambda$. At this
limit the resultant vanishes identically. The degree in $Y$
of $F$ stays fixed, so even a degree drop in the second entry
only introduces powers of the nonzero leading coefficient of
$F$, over $\mathbb Q_3(X)$. Irreducibility and total degree
give $F_X+\lambda F_Y=0$ identically. In coordinates
$(X,Y-\lambda X)$ this means $F=G(Y-\lambda X)$.
By compactness and (3) it has a zero in $\mathbb Z_3^2$.
Thus $G$ has a root and irreducibility forces linearity.

**Scope.** These are exponential estimates for tilted masses.
An individual orbit is below their resolution. In particular
the rational affine maps defining ordinary trajectory segments
already have the exceptional slopes. No exclusion of individual
cycles or escapes follows here.
