# Rigidity of biased intercepts under every rational affine map

**PROPOSED elementary theorem.** Take $0<p<\log_3 2$ with
$p\ne1/2$. The Bernoulli intercept in the real and trit coordinates
together has an explicit common part with every rational affine
image. After deleting finitely many prescribed prefix matches,
even approximate coincidence in both coordinates has exponentially
small mass in the precision.

This concerns the joint law of the two coordinates, with no fixed
trit root. Compare the more specialized [trits/DYADIC](../trits/DYADIC.md)
and [trits/RATIONAL](../trits/RATIONAL.md) on individual trit fibres
of the strict inverse law. The proof below uses a biased input
bit whenever the parity of two competing paths differs. This step
gives no bound at the fair parameter.

## 1. The common part

Let $\mathcal B_p$ be product probability on infinite bit streams
of bias $p$. For a stream $X$ with counts $Q_i(X)$ through $i$,
put
$$
 B(X)=\sum_{i\ge1} X_i3^{Q_{i-1}(X)}2^{-i}
                  \quad\text{in }\mathbb R\times\mathbb Q_3,
 \qquad \Omega_p=B_*\mathcal B_p .
$$
The series converges almost surely in both coordinates and the
trit coordinate belongs to $\mathbb Z_3$. Use the same rational
maps on the two coordinates. For a prefix $w$ of length $a$ and
grade $q=|w|_1$ put
$$
 D_w=\sum_{i=1}^a w_i3^{Q_{i-1}(w)}2^{a-i},\qquad
 f_w(z)=\frac{D_w+3^q z}{2^a},\qquad
 \pi_w=p^q(1-p)^{a-q}.
$$
Thus $B(wX)=f_w(B(X))$. Empty prefixes are permitted.

Fix $F(z)=Rz+C$ with $R,C\in\mathbb Q$, $R\ne0$. With
$v_2(0)=+\infty$ put
$$
         b=\max(0,-v_2(R),-v_2(C)),\qquad b'=b+v_2(R).
$$
The matching pairs are exactly the finite test
$$
          |w|=b,\quad |w'|=b',\qquad f_w=F\circ f_{w'}.           \tag{1}
$$
Then the greatest common submeasure is
$$
  \boxed{\displaystyle
       \Omega_p\wedge F_*\Omega_p
         =\sum_{(w,w')\ \mathrm{matching}}
                    \min(\pi_w,\pi_{w'})\,(f_w)_*\Omega_p .}       \tag{2}
$$
In particular overlap requires
$R\in 2^{\mathbb Z}3^{\mathbb Z}$ positive and
$C\in\mathbb Z[1/6]$. If $v_2(R)=0$ and $v_2(C)\ge0$ there
is no overlap except for the identity.

Here is the quantitative statement. Allow any joint measure on
$(X,Y)$ with both marginals dominated by $\mathcal B_p$. For
integer $L\ge1$ consider
$$
         E=B(X)-F(B(Y)),\qquad
            |E_\infty|\le 2^{-L},\qquad v_3(E_3)\ge L .            \tag{3}
$$
Uniformly over such joint measures, the mass satisfying (3) with
**unmatched** first $b,b'$ bits is
$$
                           O_{p,F}(e^{-c_{p,F} L}) .          \tag{4}
$$
In the exact equality $E=0$, the two streams also agree after
their matched prefixes, almost surely on the equality event.

In the notation of [PACKETS](PACKETS.md), projecting the intercept
to $(\mathbb R\times\mathbb Z_3)/\mathbb Z$ by diagonal integer
translation therefore gives mutually singular laws under distinct
nonnegative powers of multiplication by three. Indeed any equality
after projection lifts to some integer translation, a countable list
excluded by (2). Equivalently, one can distinguish almost surely
which power of three was applied, with no upper bound on that power.

## 2. Normalizing the comparison

Give the two indicated prefixes. Their tails now have marginals
dominated by $\mathcal B_p$ for the unnormalized restriction to
each pair. Conjugating $F$ to $f_w^{-1}F f_{w'}$ gives an affine
map $A z+D$ with
$$
                            v_2(A)=0,\qquad v_2(D)\ge0 .
$$
In fact the slope is $2^{b-b'}3^{|w'|_1-|w|_1}R$ and the
translation is
$3^{-|w|_1}(2^b C+2^{b-b'}R D_{w'}-D_w)$.
The two precisions change by only a bounded amount. Thus we
work with the normalized map, writing $X,Y$ for the new streams
and using (3) with $E=B(X)-A B(Y)-D$. We will exclude every
nonidentity normalized map.

Write $X^{(i)}$ for the tail after $i$ and $D_i(X)$ for the
integer $D_w$ of the first $i$ bits. Set
$$
 \begin{aligned}
 A_i&=A\,3^{Q_i(Y)-Q_i(X)},&
 d_i&=v_3(A_i)=k+Q_i(Y)-Q_i(X),\qquad k=v_3(A),\\
 D_i^*&=\frac{2^iD+A D_i(Y)-D_i(X)}{3^{Q_i(X)}},&
 E_i&=2^i3^{-Q_i(X)}E .
 \end{aligned}
$$
These give
$$
             B(X^{(i)})=A_i B(Y^{(i)})+D_i^*+E_i .                \tag{5}
$$
Here $A_i$ is a two-adic unit and $D_i^*$ is two-integral.
Let $n=\lfloor L/3\rfloor$. For $0\le i\le n$ we have
$|(E_i)_\infty|\le1$ and $v_3((E_i)_3)\ge L-n$, in particular
at least $\max(0,d_i)$ for large $L$. Even after exchanging
$X,Y$ and using the inverse map, these error bounds hold for
large $L$ by the same expansion with initial error $-E/A$.

Discard outcomes on which any of the first $n+1$ tails has
real intercept larger than $K=\exp(\epsilon n)$ on either
side. This costs $O(e^{-c_\epsilon n})$ for any fixed
$\epsilon>0$. Indeed $B_\infty$ has a finite positive moment
by choosing $0<s<1$ so small that
$\mathbb E(3^{X_1}/2)^s<1$ and summing the moments of the
terms. Such an $s$ exists by $p<\log_3 2$.

## 3. Few affine choices after the tails are given

Exchange the two streams if necessary to take $d=d_n\ge0$,
treating the two cases separately. Let $a=A3^{-k}$, so
$A_n=a3^d$. For a fixed positive integer $M$ depending only
on the map, $M D_n^*$ is an ordinary integer. Indeed denominators
away from three are bounded in the definition of $D_n^*$,
and trit integrality follows from (5) at $n$. Take $3\nmid M$.

We have at most $n+|k|+1$ choices for $d$. For each, the
following gives a list of $O_A(M(K+1))$ possible translations
$D_n^*$ depending on the tail of **only one** stream.

* If $p<1/2$, give the tail of $Y$. By (5) the real value of
  $D_n^*$ lies in an interval of length at most $K+2$ about
  $-a3^d B_\infty(Y^{(n)})$ with a possible one-sided shift.
* If $p>1/2$, give the tail of $X$. The real interval from (5)
  has length at most $|a|3^d K+2$. Now the trit coordinate
  of (5) gives $D_n^*\equiv B_3(X^{(n)})\pmod{3^d}$.
  Thus candidates in this interval are spaced by at least
  $3^d/M$.

Call the stream whose tail was used the source. Its entire
law in the restricted joint measure is bounded by $\mathcal B_p$.
We can therefore estimate events involving just that stream by
first drawing its tail and then using independent bits on its
prefix. This does not assume independence of the two streams.

## 4. Bias controls the number of parity differences

For the prefix of length $i$, let
$$
                 U_i(X)=-3^{-Q_i(X)}D_i(X)\pmod{2^i}.
$$
Its forward shortcut parity word is the **reverse** of that
prefix by the parity bijection. Directly from the definitions,
$$
                   U_i(X)\equiv A_i U_i(Y)+D_i^*\pmod{2^i}.        \tag{6}
$$
If $Y$ is the source, any fixed pair of candidates in §3
therefore forces the entire other prefix from its own prefix.
If $X$ is the source, use the inverse of (6) at $n$.

Expose the source prefix in reverse order. At each step the
remaining target residue is an affine function with odd slope
of the remaining source residue. In fact the update after
source bit $e$ and target bit $e'$ multiplies the slope by
$3^{e'-e}$, and the translation is fixed by the affine data
and the two bits. More precisely, applying one shortcut step
on each side of (6) gives exactly (6) at $i-1$ with the
corresponding updated coefficients, as also follows by
substituting the digit sums. Hence the target bit equals the
source bit or its opposite according to a decision known
**before** seeing that bit. The opposite is taken just when
the translation is odd.

Write $J$ for the number of opposite bits and $Z$ for total
target ones minus source ones. At a switch the increment of
$Z$ is $1-2e$, with conditional mean $1-2p$. But for a genuine
pair, with $\sigma=\operatorname{sign}(1-2p)$, we have
$$
                           \sigma Z=k-d\le |k|.                   \tag{7}
$$
This is the reason for choosing opposite source directions
on the two sides of the fair bias. For small fixed $\lambda>0$
choose $\delta>0$ with
$\mathbb E\exp(-\lambda\sigma(1-2e)+\delta)\le1$ for a fresh
bit. Then $\mathbb E\exp(-\lambda\sigma Z+\delta J)\le1$
for each candidate. Thus for any fixed $\eta>0$,
the mass of genuine pairs with $J\ge\eta n$ is at most
$$
                     O_{A,D}(n(K+1)e^{\lambda|k|-\delta\eta n}).
                                                                    \tag{8}
$$


## 5. Many equal blocks

Assume the normalized map is not the identity. On a genuine pair
the relation at **no** $i$ has both $A_i=1$ and $D_i^*=0$.
Indeed (6) would force identical prefixes, hence $A=1$ and
$D=0$ by the definitions.

Suppose $J<\eta n$. We can give the positions of all differences
and both bits there at a cost of $\exp(o_\eta(1)n)$ choices as
$n\to\infty$, with $o_\eta(1)\to0$ as $\eta\downarrow0$.
This fixes **all slopes** $A_i$ in advance. We will use the
cost in a union bound, without conditioning the bits on the
given data.

Take a large fixed even $h$, put $u=h/2$ and use grid dates
$i=G,2G,\ldots,\lfloor n/G\rfloor G$, with a fixed spacing
$G\ge h$ specified in §6. Write $N=\lfloor n/G\rfloor$.
At most $\eta n$ of these dates have a mismatch in the
preceding $h$ bits through $i$. At all remaining dates, (6)
gives
$$
                 (A_i-1)U_i(Y)+D_i^*\equiv0\pmod{2^h}.             \tag{9}
$$
Indeed these are the initial $h$ parities of the residues
in (6), so equality forces congruence modulo $2^h$.

Suppose at least $N/4$ such dates have $v_2(A_i-1)<u$.
Fix a candidate from §3. In either source direction the current
translation in (6) is known from the source bits already exposed
in reverse order. The inverse slope has the same valuation of
its difference from one. Thus at each of these dates (9) fixes
at least $u$ low bits, hence $u$ source parities. The disjoint
windows give probability at most
$\max(p,1-p)^{u N/4}$ for each candidate and mismatch description.
For this product estimate, the tested dates are fixed by the
description. At a test, require the slope generated by the
already exposed bits to equal the specified one, or declare
failure. This bound is exponentially small in $n$ for fixed
$h,G$, even after summing over candidates and descriptions
if $\eta,\epsilon$ are sufficiently small.

The remaining case has many dates with
$v_2(A_i-1)\ge u$. Here (9) may give no new source bits
in that direction. Instead it requires $v_2(D_i^*)\ge u$.
We use the real coordinate to test this requirement.

## 6. A real test at the same scale on the other stream

We specify the constants and an elementary concentration estimate.
Write $\gamma=\log_2 3$,
$S_X(j)=j-\gamma Q_j(X)$ and $\nu=1-\gamma p>0$.
Choose a fixed small $\beta>0$ with $\beta\gamma<1/16$,
and put $K_0=2^{h/8}$. Say a starting date $i$ is good
for a stream if for every $j\ge\beta h$,
$$
                    S(i+j)-S(i)\ge\nu j/2 .                      \tag{10}
$$
On a good date, for $h$ sufficiently large,
$B_\infty$ of that tail is at most $K_0$. This follows
by bounding the first $\lceil\beta h\rceil$ terms by
$O(h3^{\beta h})$ in total and the rest by a geometric series.

Take an integer $m=\lceil C_1 h\rceil$ with $C_1$ large
enough that $m\ge\beta h$ and $K_0 2^{-\nu m/2}\le2^{-u}$.
Take $G=\lceil C_2 h\rceil$ with $G\ge h$ and
$\nu G/2>m+2$. We can discard, at exponentially small cost
in $n$, the event that either stream has more than $N/100$
bad dates among the first $3n+1$ dates, including date zero.

Here are details of the last assertion. For each starting
date, a failure in (10) at length $j$ has probability
$O(e^{-c j})$ by independence. If there are more than
$N/100$ bad dates, choose a violating interval at the first
bad date, then at the first bad date not covered, and continue.
The intervals are disjoint and their total length $L'$ is at
least $N/100$. They number at most $L'/(\beta h)$. For
$L'\le 10n$ the number of ways to choose them is at most
$\binom{3n+1}{s}\binom{L'-1}{s-1}$ at a given number $s$.
The log of this bound is
$O((L'/h)\log(2+h))$, since $n/L'=O(G)=O(h)$.
After taking $h$ sufficiently large this is absorbed by the
exponential deviation cost for disjoint intervals. For $L'>10n$
the last interval has length at least $L'-3n$ since all starts
are at most $3n$, so a direct union bound suffices. The estimate
applies to each marginal by domination.

### 6.1. A large slope or its inverse

Take $\eta$ small compared with $1/G$. In the remaining case
of §5, after discarding bad grid dates on either stream, there
are at least $N/2$ equal-block dates with $v_2(A_i-1)\ge u$.
By taking at least $N/4$ of them and possibly swapping the
two streams, we can assume $d_i\ge0$ on all selected dates.
This choice of orientation is for the real test alone.
Use the same notation $A_i=a3^{d_i}$ in the chosen direction,
clearing the fixed denominators of $a$ and the translations
with an odd $M$ prime to three, enlarged if needed. Thus
$M D_i^*\in\mathbb Z$ at every selected date by (5).
After inversion, the divisibility of the translation by $2^u$
still holds because the slope is a two-adic unit.

We cannot have $A_i=1$ on such a date. Otherwise
$|M D_i^*|\le M(2K_0+1)<2^u$ for large $h$, forcing
$D_i^*=0$. Consequently
$|M(A_i-1)|\ge2^u$. By (5), writing $\|\,\cdot\,\|$ for
distance to the nearest integer, we have the test
$$
 \begin{split}
  w_i&=M|a|3^{d_i}2^{-u}\ \ge1/2,\\
             \|w_i B_\infty(Y^{(i)})\|
                      &\le M(K_0+1)2^{-u}.                       \tag{11}
 \end{split}
$$
The right side tends to zero with $h$.

### 6.2. Locating disjoint trials

For each such $i$, take $j_i$ to be the first $j\ge i$ with
$$
         w_i\,2^{S_Y(i)-S_Y(j)}\le1 .
$$
The left side at that time, called $\lambda_i$, lies in
$[1/2,1]$ by (11) and the step sizes of $S_Y$.
Since $d_i\le |k|+\eta n$ even in the chosen orientation,
(10) gives $j_i\le2n$ for small $\eta$ and large $n$.
The test has moved to a bounded real scale.

We need separation of these dates. The level that $S_Y$ must
reach is
$$
        S_Y(i)+\log_2 w_i
           = S_X(i)+\log_2(M|a|)+\gamma k-u .                    \tag{12}
$$
Hence for successive selected dates the levels differ by
more than $m+2$ by (10) on the **other** stream $X$.
The overshoot is at most one, even if $j_i=i$ by (11).
Thus the $j_i$ increase with spacings greater than $m$:
a later level cannot first be attained before the earlier
one, and $S_Y$ increases by at most one per step.

We can now remove indices where $j_i$ or $j_i+m$ is a bad
date on $Y$, at the cost of at most $2N/100$ indices.
There remain at least $N/5$ disjoint trials.

### 6.3. Probability cost

Fix the mismatch description and any specified subset of at
least $N/5$ grid dates. This specifies the $w_i$.
The $j_i$ are stopping times using just the initial bits of
$Y$ in the **original** order. On a successful trial, truncate
$B_\infty(Y^{(i)})$ first at $j_i$, then after $m$ further
bits. By (10) at $j_i$ and the bound at $j_i+m$, (11) implies
$$
             \|\theta_i+\lambda_i B_{m,\infty}(Y^{(j_i)})\|
                              \le (M(K_0+1)+1)2^{-u},             \tag{13}
$$
where $B_{m,\infty}$ denotes the real partial sum and
$\theta_i$ and $\lambda_i$ are known at $j_i$.

Under $\mathcal B_p$ the next $m$ bits are fresh. The probability
of (13) tends to zero uniformly in the shift and in
$1/2\le\lambda_i\le1$ as $h\to\infty$. Indeed $B_{m,\infty}$
converges almost surely to a nonatomic real variable. For
nonatomicity, a largest atom would be at some $x>0$ since
the probability of all zero bits is zero. The first-bit
recursion forces an atom of the same mass at $2x$, and then
at all its successive doublings, which is impossible.
Uniformity follows by compactness of shifts modulo one and
of the displayed multiplier range, since for any limit
parameters the equality to an integer is a countable test
of a nonatomic variable.

Take $h$ large enough that the conditional probability is at
most $2^{-20}$, for both orientations. For the specified subset
the probability that the stopping times have the required
spacings and all tests hold is at most $2^{-20N/5}$, by iterating
conditional expectations at those times. In this estimate no
future goodness or actual match is conditioned on. If a time
is too early for the preceding test to be finished we simply
declare failure. Summing over at most $2^N$ subsets and the
two orientations still gives exponential decay, using the
marginal domination of the single stream tested. Finally
choose $\eta$ sufficiently small so that the mismatch
descriptions cost less than this saving and the saving of
§5, and then $\epsilon$ sufficiently small for §5 and (8).

This completes (4).

## 7. The identity and the common mass

For the identity normalized map and exact equality, a coupling
can only use identical streams almost surely. If it used a
first different bit, restrict to the particular pair of prefixes
ending there. Conditioning on these fixed words and removing them
as in §2 gives a new normalized comparison with slope three or
one third. Exact equality there has zero mass by (4). Take the
countable union over the position and prefixes.

Finally, every common submeasure can be coupled back to streams
by conditioning on the common point, using regular conditional
probabilities on standard Borel spaces. By (4) and the preceding
paragraph only matching prefixes followed by equal streams can
contribute. For each matching pair the tail mass is dominated
by both $\pi_w\mathcal B_p$ and $\pi_{w'}\mathcal B_p$. This
gives the upper bound in (2). Conversely each word of the fixed
length $b$ matches at most one word of length $b'$ and vice
versa. Indeed a map $f_w$ specifies the length-$b$ word by its
slope and the dyadic residue of its intercept numerator.
Consequently the sum in (2) is a submeasure on each side,
proving equality.

[check_singular.py](check_singular.py) checks the reversal,
affine updates, and some finite matching decisions.

