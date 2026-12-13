# A strict information surplus in every polynomial-height path

**Proposed written theorem.** Use $N$ consecutive distinct positive
departure states $x_i\le X$, where $N\le X\le N^C$ for a fixed
$C\ge1$. Use either of the following clocks. In the odd clock all
departures are odd.

| Clock | Dynamics | Letter | Coding length $m$ |
| --- | --- | --- | --- |
| Shortcut | $2x_{i+1}=3^{e_i}x_i+e_i$, $e_i=x_i\bmod 2$ | $e_i$ | least even integer with $2^m>X$ |
| Odd | $2^{h_i}x_{i+1}=3x_i+1$, $h_i\ge1$ | $h_i$ | least even integer with $3^m>X$ |

The last letter can be computed from the last departure. We use
base-two logarithms, and write $L=\log X$, $\gamma=\log 3$.
Let $H_j$ be the Shannon entropy of the $j$ consecutive letters
at a uniform date, using circular indexing in the *list of letters*.
This convention needs no periodicity of the path.

There is a $\kappa(C)>0$ such that for all sufficiently large $N$
and every $1\le j<m$,

$$
 \boxed{\displaystyle
 H_j\ \ge\ \frac{j}{m}\log N +\kappa(C)\min(j,m-j).}              \tag{1}
$$

The same conclusion with a possibly smaller constant holds on using
only complete blocks. The second term improves the bound from coding
a state by its first $m$ letters. It is linear for a half-length
block. No lower bound on the heights, narrow height range, or
bound on the individual valuations is assumed.

In particular, for $A\to\infty$, $A=o(\log N)$, the shortcut state
modulo $2^A$ has entropy at least $(1/C+\kappa')A$ in bits. The
number of different residues modulo $2^A$ among **odd** states of
an odd path is at least

$$
                          2^{(1/C+\kappa')A}.                      \tag{2}
$$

To see this, expand the odd path into its shortcut steps ending at
its last odd departure. They are distinct, since a repeated even
state would repeat the next odd state. The height is at most $2X$,
and their number is $\gamma N+O(\log N)$ by the affine identity
and the harmonic series. A shortcut word of length $A$ is equivalent
to the initial residue modulo $2^A$. Indeed each additional lift
flips the parity after the previous steps, since the affine numerator
has odd slope. Every complete word is either all zeros or a zero
prefix followed by the beginning of a word starting at an odd date.
Thus the $A$-bit residues of the odd states give at most $A$ times
as many shortcut words, plus one. Apply (1), for example with height
exponent $C+o(1)$ and constant for $C+1$, and decrease $\kappa'$.

## Outline

Suppose the coding bound is sharp. At a suitable date the next four
half-length words all have about $\tfrac12\log N$ bits of individual
information. This holds at $N^{1-o(1)}$ dates. Normalize all heights
into one fixed interval by multiplying by powers of 3 in the shortcut
clock, or powers of 2 in the odd clock. Terms from deep falls in these
normalized equations can be large. We show that *all* such terms can
be fixed at subexponential cost, using uniqueness of shorter codes
among small states.

The Chinese remainder theorem then gives two additive equations
among three successive half-length records. One projection in
these equations could have large fibres by a direct cardinality
estimate. The $p$-adic Subspace Theorem controls exactly this
projection. Two applications of the Balog–Szemerédi–Gowers argument
would now put $N^{1-o(1)}$ actual normalized states in a set whose
every fixed sumset has size $N^{1+o(1)}$. A rotation estimate
slightly beyond frequency $N$ forbids that conclusion.

## 1. The balanced records

Put $r=m/2$. The entropies $H_j$ are concave in the integer argument
$j$ because the circular word distribution is stationary and
conditioning reduces entropy. We have $H_m=\log N-o(1)$. In the
shortcut clock each ordinary word of length $m$ fixes the starting
state modulo $2^m$. In the odd clock, a word of cost $T=\sum h_i$
fixes the start modulo $2^T$ and the start is less than $2^T$,
since $2^T x_{i+m}\ge 3^m x_i$ and $x_{i+m}\le X<3^m$.
Here and below a word is ordinary if its two endpoints are in the
given path. At most $O(m)$ starts use the circular completion, so
their effect on entropy is $O(m\log N/N)$. The same bound follows
for every $j\le m$ by coupling the complete and circular samples.

By concavity it suffices to rule out a sequence with

$$
                  H_r=\tfrac12\log N+o(L).
$$

For then the concave function $H_j-(j/m)\log N$ is $o(L)$
uniformly over $0\le j\le m$. This follows by interpolating at
$r$ from $j$ and the opposite endpoint, with coefficient at least
$1/2$ on $j$.

For a word beginning at $i$ let $I_j(i)$ be minus the logarithm
of its circular frequency. For any split at $j$, set

$$
        D_j(i)=I_j(i)+I_{m-j}(i+j)-\log N .
$$

For an ordinary length $m$ block, at most $N2^{-s}$ indices have
$D_j(i)<-s$. Indeed the product frequencies of these distinct
ordered pairs of words exceed $2^s/N$ each and sum to at most one.
This bounds the mean negative part by $O(1)+o(1)$, including
exceptional starts. The mean of $D_j$ is $o(L)$, uniformly, so
$D_j=o(L)$ in probability for each choice of $j$.

We detail a uniform version needed for moving the observation date.
For any two nested intervals within $O(m)$ dates of a launch,
whose lengths differ by at most $a\le m$, the number of possible
extensions is at most

$$
                       2^{O(a\log(2m/a))}\quad(a\ge1).
$$

In the odd clock, total cost of $O(m)$ letters is $O(L)$ by
telescoping the affine logarithm with the elementary upper bound
$\log(1+1/(3x))\le1$ and $1\le x\le X$. The very last $h_i$
is $O(L)$ as well. This gives the extension bound by counting
compositions. It is immediate in the shortcut clock. Except on a
set of probability $2^{-\sqrt L}$ for a given extension, the
increase of individual information is at most the logarithm of
that count plus $\sqrt L$, by summing small conditional
probabilities. The increase is always nonnegative. A union bound
allows all $O(m^4)$ choices of interval endpoints at once.

Consequently, moving endpoints by at most $\delta m$ changes the
information by at most $O(\delta\log(2/\delta))L+o(L)$ in these
windows. Approximate all shifts and splits by a fixed mesh of spacing
at most $\delta m$ and then let $\delta$ decrease to zero. For all
but $o(N)$ launches $i$ we thus have

$$
      \max_{|v|\le 4m,\ 0\le j\le m}|D_j(i+v)|=o(L).              \tag{3}
$$

As usual, a bound tending to zero in probability is made uniform
off $o(N)$ dates by taking its tolerance to zero sufficiently
slowly. All windows used hereafter can be taken ordinary, by
discarding $O(m)$ boundary dates.

For each such launch the values $I_r(i)$ and $I_r(i+r)$ sum to
$\log N+o(L)$. Moving the starting point by one changes $I_r$
by $o(L)$ by the extension estimate. Thus some shift in $[0,r]$
has $I_r=\tfrac12\log N+o(L)$. By (3) the same is true for
each of the next three consecutive $r$-blocks. This produces
$N^{1-o(1)}$ distinct starting dates, since the shift has at most
$r+1$ preimages. In each of the four positions the number of
possible words is at most $N^{1/2+o(1)}$, by their frequencies.

## 2. Fixing the large terms

A fact about individual information allows us to treat the entire
range of heights. Fix $0<\delta<1/4$ and put
$l=\lceil(1-\delta/2)m\rceil$. Call a state low here if
$x_i\le X^{1-\delta}$. Among such states the following words
identify the date uniquely.

* In the shortcut clock use the length $l$ word starting there.
  Its residue determines $x_i<2^l$.
* In the odd clock use the length $l$ word **ending** there.
  The previous coding argument with $x_i<3^l$ determines the start
  of that word.

In particular, except at $\le N2^{-\sqrt L}$ ordinary low dates,
the corresponding word has individual information at least
$\log N-\sqrt L$. There can be at most that many words of larger
frequency, each used at most once at the indicated low dates.
Remove launches within $4m$ of these exceptions before the
selection in §1. By (3) the complementary interval of $m-l$
letters has $o(L)$ information. In the shortcut case this is the
interval immediately **preceding** the low state, and in the odd
case the interval **following** it. In the shortcut case include
the letter at the low date too, using the one-letter extension
estimate.

In each of the four blocks cover all low departures by
$O(1/\delta)$ such intervals clipped to the block. For the shortcut
clock take the last uncovered low date successively, and for the
odd clock take the first. Clipping cannot increase information.
All the covered words together have $2^{o(L)}$ possibilities at
fixed $\delta$, since a word of information at most $s$ has at
most $2^s$ alternatives in the same distribution. Interval
boundaries and the total costs or odd counts before the intervals
have only polynomially many choices for fixed $\delta$.

For a departure define $Y_i=b^{g_i}x_i$ by the unique integer
$g_i\ge0$ giving $X\le Y_i<bX$, where $b=3$ for shortcut time
and $b=2$ for odd time. At the five block boundaries fix the
$g_i$ and also fix the total costs or odd counts of the four
blocks. For a block $[s,s+r]$ the resulting equation has the form

$$
                         M Y_{s+r}=R Y_s+F.                       \tag{4}
$$

In each row below $T_j$ denotes the sum of the letters on the
first $j$ steps of the block.

| Clock | $M$ | $R$ | $F$ |
| --- | --- | --- | --- |
| Shortcut | $2^r$ | $3^{T_r+g_{s+r}-g_s}$ | $3^{g_{s+r}}\sum_{j<r}e_{s+j}3^{T_r-T_{j+1}}2^j$ |
| Odd | $2^{T_r+g_s-g_{s+r}}$ | $3^r$ | $2^{g_s}\sum_{j<r}3^{r-1-j}2^{T_j}$ |

Write $B=2^{L/2}=\sqrt X$. We can discard all launches with any
state smaller than $N^{1/2}$ in the windows, since distinctness
makes this cost $O(mN^{1/2})$ dates before selection. Hence all
block products of $1+1/(3x_i)$ are $1+o(1)$. The endpoint
normalization gives $M,R\asymp B$, so the adjusted exponents in
the table are positive for large $N$. Each summand of $F$ at
date $i$ is at most $M Y_{s+r}/(3x_i)$ by propagating that
single additive term and comparing with the propagated state.

Now fix the interval data above. All summands from the covered
intervals are fixed by the table, even if large. Every remaining
summand is $O(BX^\delta)$. Taking $\delta\downarrow0$ sufficiently
slowly and pigeonholing all the fixed data at a loss $2^{o(L)}$,
we retain $N^{1-o(1)}$ launches for which, at each of the four
positions,

$$
   \#\{F\}\le N^{1/2+o(1)},\qquad
             \operatorname{diam}\{F\}\le B2^{o(L)}.               \tag{5}
$$

The first bound uses §1 and the table. The second concerns
**differences**, so a common contribution of order $X B$ is
harmless. The diagonal choice is legitimate by first fixing
$\delta$, obtaining the stated subexponential losses and the
diameter $O(m B X^\delta)$, then taking a sequence of smaller
fixed values with sufficiently late thresholds.

## 3. The congruences and the projection with small fibres

In the next two sections index the four blocks by $j=0,1,2,3$,
and the five boundary values by $Y_j$. Use $[u]_M$ for the
integer representative in $[0,M)$ and take inverses inside
brackets modulo the subscript. Define

$$
 a_j=[Y_j]_{M_j}=[-R_j^{-1}F_j]_{M_j},\qquad
 f_j=(R_j a_j+F_j)/M_j,\qquad
 u_j=(Y_j-a_j)/M_j.
$$

Thus $Y_{j+1}=f_j+R_j u_j$. From the two representations of
$Y_{j+1}$ we obtain

$$
 \begin{split}
 A_j&=[M_{j+1}^{-1}f_j]_{R_j},\qquad
 D_{j+1}=[M_{j+1}^{-1}a_{j+1}]_{R_j},\\
 u_{j+1}&=A_j-D_{j+1}+R_j k_j,\qquad |k_j|=O(1).
 \end{split}                                                     \tag{6}
$$

The bound on $k_j$ follows from $Y_{j+1}<bX$ and
$M_{j+1},R_j\asymp B$. Write
$W_{j+1}=f_{j+1}-R_{j+1}D_{j+1}$. Then for $j=0,1$,

$$
 a_{j+2}\equiv R_{j+1} A_j + W_{j+1}+R_{j+1} R_j k_j
                                        \pmod{M_{j+2}}.          \tag{7}
$$

Fix $k_0,k_1$ by pigeonholing. We claim each of the following
observations determines the indicated record up to $2^{o(L)}$
possibilities.

| Observation | Record |
| --- | --- |
| $a_j$ | $F_j$ |
| $R_{j+1} A_j\bmod M_{j+2}$ | $F_j$ |
| $W_{j+1}\bmod M_{j+2}$ | $F_{j+1}$ |

For the first row use (5) and $F_j\equiv-R_j a_j\bmod M_j$.
For the second, remove the odd multiplier. Since $0\le A_j<R_j$
this leaves $O(1)$ possibilities for $A_j$. We get $f_j\bmod R_j$
and then $F_j\bmod R_j$, which gives the claim by (5).

For the third, write $M=M_{j+1}, M'=M_{j+2}$ and put

$$
    z=(M D_{j+1}-a_{j+1})/R_j,\qquad
    M W_{j+1}=F_{j+1}-R_j R_{j+1}z.                               \tag{8}
$$

Here $z=O(B)$ is integral and determines $a_{j+1}$ by reduction
modulo $M$. If a fibre contained $2^{\zeta L}$ different records
for a fixed $\zeta>0$, divide each of the ranges of $z$ and
$F_{j+1}$ into $\lfloor 2^{\zeta L/3}\rfloor$ equal intervals.
Two records in the same pair of intervals give integers $p,q$ with

$$
  |q|\le B2^{-cL},\qquad
  0<|M M' p + R_j R_{j+1} q|\le B2^{-cL},                         \tag{9}
$$

where $q$ is the difference in $z$, and $p$ the difference
in $W_{j+1}$ divided by $M'$. Here $c>0$ can be taken smaller
than $\zeta/3$. Both $p,q$ are nonzero for large $N$.

To exclude (9), put $U=M M'p$, $V=R_jR_{j+1}q$. These are
integers of size $2^{O(L)}$. Use the forms $U+V,V$ at infinity
and $U,V$ at both 2 and 3. Their product of absolute values is
at most

$$
            \frac{|U+V|\,|V|}{M M' R_j R_{j+1}}
                         \ll 2^{-2cL}.
$$

Dividing out the gcd can only decrease this product.
[Schlickewei's Subspace Theorem, Evertse's notes,
Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)
puts these pairs on finitely many rational lines. This is impossible
since $(U+V)/V\ne0$ tends to zero. This proves the third row,
uniformly over the records and moduli.

## 4. Two additive selections give small sumsets of actual states

Use the elementary Balog–Szemerédi–Gowers argument in
[Sumsets §1](../independent/SUMSETS.md#1-many-triples-and-small-sumsets).
We need the following version. If two vertex sets and the set of
edge sums in a finite abelian group all have size $\le P2^{o(L)}$
and there are $\ge P^2 2^{-o(L)}$ edges, one can restrict the
first vertices to a set with $h$-fold sumset of size $\le P2^{o(L)}$
for every fixed $h$, while retaining $\ge P^2 2^{-o(L)}$ edges.
Indeed first delete vertices on the first side of degree below
half the edge count divided by the first vertex count. At least
half the edges remain. The cited argument gives $P2^{-o(L)}$
first vertices, each still having the required degree.

Here $P=\sqrt N$. Two consecutive records $F_1,F_2$ occur together
at most $O(1)$ times. In (4) they fix $Y_1$ modulo $M_1 M_2$
by composition and oddness of $R_1 R_2$. This modulus is comparable
to $X$, and the fixed grade $g$ at the boundary makes the $Y_1$
values distinct.

First use (7) at $j=1$ modulo $M_3$. Take vertices
$R_2 A_1$ and $W_2$, and edge sums $a_3-R_2 R_1 k_1$.
All three sizes are $\le P2^{o(L)}$ by (5). Each pair of vertices
arises from at most $2^{o(L)}$ dates by §3 applied to $F_1,F_2$.
Hence there are at least $P^2 2^{-o(L)}$ different edges. Make
the first additive selection and retain all corresponding dates.
The resulting integer values of $A_1$ have each fixed sumset of
size $\le P2^{o(L)}$, by removing the invertible multiplier and
lifting from the modulus. Each sum lies in an interval of length
$O_h(M_3)$.

Next use (7) at $j=0$ modulo $M_2$ on these same dates. Take
vertices $a_2$ and $-W_1$, and edge sums $R_1 A_0+R_1 R_0 k_0$.
The two vertices again control $F_2,F_1$ respectively, to within
$2^{o(L)}$ possibilities. The same argument now gives small
integer sumsets of $a_2$ as well, retaining $N^{1-o(1)}$ dates.

By (6) the actual central boundary is

$$
         Y_2=(a_2-M_2 D_2)+M_2 A_1+M_2 R_1 k_1.                   \tag{10}
$$

For a fixed sum of $h$ values of $a_2$, the corresponding sum of
the $D_2$ is fixed modulo $R_1$ and has at most $h$ lifts.
Thus if $S$ is the set of retained $Y_2$, then

$$
                |S|=N^{1-o(1)},\qquad |h S|\le N^{1+o(1)}
                           \quad(h\ge1\text{ fixed}).             \tag{11}
$$

Here $h S$ denotes the $h$-fold sumset with repetitions allowed.

## 5. A frequency range beyond the sample size

We give a direct proof excluding (11), using only a power range
of frequencies. Related rotation estimates include
[Endpoint](../tensor/ENDPOINT.md) and
[PR 232, Restriction](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md).
We need to allow rare small states, independently of the harmonic
mean.

There are absolute $a,\tau>0$ for which at most $N^{1-\tau}$
departures satisfy $x_i\le N^{1+4a}$. To see this let
$k=\lceil(1+4a)\log N\rceil+1$. Discard the last $k$ dates
and all dates having a state below $N^{1-4a}$ in the next $k$
steps including the starting date. This costs $O(kN^{1-4a})$
by distinctness. For each remaining low start consider its first
$k$ **shortcut** steps, also in the odd-clock case. All intermediate
states and the endpoint are at least $N^{1-4a}$, since any even
intermediate state is no smaller than its next odd state. Therefore
the fraction of odd steps is at least

$$
             \frac{1-8a/(1+4a)}{\gamma}-o(1).
$$

This follows by comparing the two endpoint logarithms in the
shortcut equation. For $a$ small enough the displayed limit
$p$ is greater than $1/2$ and $(1+4a)h_2(p)<1$, where $h_2$
is binary entropy in bits. The number of these words is at most
$2^{k(h_2(p)+o(1))}$. Each identifies the start because it lies
below $2^k$. This proves the asserted power saving.

Write $y_i=Y_i/X=b^{v_i}$, $v_i=\{\log_b(x_i/X)\}$. Then

$$
 v_{i+1}=v_i+\alpha+O(1/x_i)\pmod1,\qquad
   \alpha=\begin{cases}
     -\log_3 2 & \text{shortcut},\\
     \log_2 3 & \text{odd}.
   \end{cases}
$$

As a consequence of the Baker–Wüstholz theorem, see
[Beukers, Theorem 5.2.3](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf#page=2),
$\|t\alpha\|_{\mathbb R/\mathbb Z}\gg t^{-D}$ for some $D\ge1$.
Apply the theorem to the nonzero linear form in $\log 2,\log 3$
with coefficients $O(t)$, using the nearest integer to $t\alpha$.

With $e(u)=\exp(2\pi\mathrm i u)$, we claim that for some $c>0$,

$$
 \left|N^{-1}\sum_{i<N} e(w y_i)\right|\ll N^{-c}
                    \qquad (N^a\le |w|\le N^{1+2a}).             \tag{12}
$$

Here are details of the cancellation estimate. First the angles
$v_i$ have interval discrepancy $O(N^{-d})$ for some $d>0$.
Average along translations $0\le h<H=\lfloor N^\sigma\rfloor$
with $0<\sigma<\min(a,\tau)/3$. The endpoints and all windows
meeting the exceptional small states cost $O(H/N+H N^{-\tau})$.
Else the translated angles differ from $v_i+h\alpha$ by
$O(H N^{-1-4a})$ modulo one. Such unperturbed rotations have
uniform discrepancy $O(H^{-c_0})$ by finite type. For example
approximate $\alpha$ by a reduced $p/q$ with $q\le\sqrt H$ and
$|q\alpha-p|\ll1/\sqrt H$. Then $q\gg H^{1/(2D)}$ and each
complete run of $q$ points has discrepancy $O(1/q+1/\sqrt H)$.
This proves the angle estimate.

For $N^{d/4}\le |w|\le N^{d/2}$ the desired power saving follows
by integrating $e(w b^v)$ over $0\le v\le1$ and using the discrepancy
times its variation. The integral is $O(1/|w|)$ by one integration
by parts. Decrease $d$ so $d<a$. Choose
$0<\xi<\min(\sigma/3,d/(8D))$. Take
$1\le q\le N^\xi$ with $q\alpha$ congruent to a signed $\omega$
of absolute value $\ll N^{-\xi}$, necessarily $\gg N^{-D\xi}$.
Average translations by the $J=\lfloor N^{\xi/2}\rfloor$ multiples
$jq$, $0\le j<J$, and apply Cauchy. For each nonzero difference
$h=jq$, $1\le j<J$, the correlation of phase $w$ differs from
the mean at

$$
                        w'=w(b^{j\omega}-1)
$$

by a power saving. Indeed the angular wrap costs
$O(N^{-\xi/2}+N^{-d})$, the excluded windows cost
$O(N^\sigma/N+N^{\sigma-\tau})$, and the remaining phase error
is $O(N^{1+2a}N^{\sigma-1-4a})$. Consequently the squared mean
at $w$ is at most $1/J$ plus the largest absolute mean at $w'$
plus an error saving a fixed power. Uniformly,

$$
            N^{-2D\xi}\le |w'/w|\le N^{-\xi/3}
$$

for large $N$. Iterating from $|w|>N^{d/2}$ reaches the base range
without jumping below $N^{d/4}$, in boundedly many steps. This gives
(12) with a fixed positive $c$.

## 6. Contradiction by a fixed sumset

Let $\nu$ be the probability measure on the circle from the selected
$y_i=Y_i/X$ in (11), and write $V=\lfloor N^{1+2a}\rfloor$.
Choose $0<\rho<\min(a/4,c/8)$. Among integer frequencies in
$[0,V]$ at which $|\widehat\nu|\ge N^{-\rho}$, take a maximal
$N^a$-separated list. For each list member the unit vector
$(e(w y_i))_{i<N}$ in normalized $\ell^2$ has inner product
of magnitude at least $N^{-\rho-o(1)}$ with the normalized
indicator of the selected dates. By (12) different vectors
have inner products $O(N^{-c})$. Orient and add the vectors.
Cauchy's inequality for a list of size $K$ gives

$$
                K^2 N^{-2\rho-o(1)}
                        \le K+O(K^2 N^{-c}).
$$

Thus there are $\le N^{a+2\rho+o(1)}$ large integer frequencies,
including their neighborhoods and negative frequencies. For fixed
$h$ large enough,

$$
             \sum_{|w|\le V}|\widehat\nu(w)|^{2h}
                \le N^{a+2\rho+o(1)}+O(V N^{-2h\rho}).
$$

On the other hand, apply the Fejér kernel of order $V+1$ to the
difference of two independent $h$-fold sums. It is nonnegative
and takes the value $V+1$ at zero. By (11) the probability of
equal sums is at least $N^{-1-o(1)}$. Hence the displayed sum
is at least $N^{2a-o(1)}$, a contradiction. This proves (1).

The result gives a strict local entropy improvement over the
state-coding bound. It permits positive-entropy families with
the critical odd frequency and gives no exclusion of an arbitrary
cycle or escape.

## Formal scope

[HalfEntropy.lean](HalfEntropy.lean) checks the arithmetic of (6),
(7), (8) for collisions and (10), the two-record congruence in
§4, and the finite sumset bound from (10) to (11). In `sumsets`,
one index represents a whole tuple of $h$ selected dates and the
parameter $c$ represents the inverse of $M_2$ modulo $R_1$.
The file runs with Lean 4.36.0 and Mathlib using
`lean -DwarningAsError=true HalfEntropy.lean`. The entropy argument,
Fourier estimates, additive selection and Subspace Theorem remain
written mathematics.
