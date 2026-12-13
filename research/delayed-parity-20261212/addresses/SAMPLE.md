# Visiting a large integer and sampling the ternary density

**PROPOSED written theorem.** The pointwise ternary density D in
[VARIATION](../harmonic/VARIATION.md) exists at every ordinary
positive integer. Here we compare those **specific values** to
the law under uniform random trits, including a power range of
large values. The proof isolates a sparse set of integer arguments.
There is no claim that typical behavior on the other arguments
excludes escape.

Let $T(2v)=v,\ T(2v+1)=3v+2$ and
$$
 \nu=\log2-\tfrac12\log3,\qquad
 \delta_y=\lim_{X\to\infty}\frac1X\#\{x\le X:
                        T^i x=y\text{ for some }i\ge0\}.
$$
Integers sampled or counted without qualification are positive.
For $y$ sampled uniformly in $[Y,2Y)$ put
$$
             P(y)=\nu y\,\delta_y .
$$
One may also sample only the odd integers there. On
$\mathbb Z_3$ let m be Haar probability. Write
$$
       C_*=\lim_{t\to\infty} t^2 m\{D>t\}
         =\frac{K}{2((3/4)\log3-\log2)}>0
$$
with K the raw second-moment constant of
[TAIL (13),(14)](../harmonic/TAIL.md). Use that paper, VARIATION,
[FIRST (3)](../harmonic/FIRST.md) and the elementary-exponent
version of [FLOOR §2](../slopes/FLOOR.md), including their
dependencies on [TAO](../harmonic/TAO.md). In particular
$\delta_y$ exists. The constants below are deliberately loose.

## 1. Results

For $0<\epsilon\le10^{-6}$, under either sampling convention,
$$
  (D(y),P(y))\Longrightarrow (D(Z),D(Z)),\qquad Z\sim m .
$$
For either $B(y)=D(y)$ or $P(y)$ and **every** $t\to\infty$
with $t\le Y^\epsilon$ we have
$$
          \boxed{\quad
             \Pr\{B(y)>t\}\sim C_* t^{-2} .
                   \quad}                                        \tag{1}
$$
Thus, for example,
$$
 \mathbb E\min(B(y),Y^\epsilon)\longrightarrow 1,\qquad
 \mathbb E\min(B(y),Y^\epsilon)^2\sim 2\epsilon C_*\log Y.
$$
These expectations are of the capped variable and its square.
The full mean of D on the sampled integers is a different issue.
[PRIMES](PRIMES.md) deals with sampling a prime target, where
the tail constant becomes $3C_*/2$.

More precisely put
$$
   k=\lfloor(\log_3 Y)/20\rfloor,\qquad n=\lfloor k/2\rfloor .
$$
There is a nonnegative function $U_k$ of the first k trits
only. For every A, outside $O(Y^{1-1/25000})$ integers of
the octave, simultaneously
$$
          D(y),\ P(y)
          = U_k(y)\big(1+O_A((\log Y)^{-A})\big).                \tag{2}
$$
The notation means the estimate holds for each quantity.
The same relative estimate for $D(Z)$ holds outside Haar
mass $O(Y^{-1/25000})$. On nonunits these quantities vanish
for large Y, and on units $U_k$ is bounded below by a
positive constant. We also give an unrounded estimate for
the total discarded long-path contribution in §3.

## 2. Two rare events and an interval along any path

Use the score $11t-20Q_t$ on binary words, where $Q_t$
counts odd departures before date t. A **root** has every
prefix score nonpositive. A strict record at t means the
score exceeds all earlier scores. Include time zero as a
record. Set $M=Y^{1/2}$. Call a site y in the octave good
if it reaches $[1,M]$ in at most $C\log Y$ dates, for a
sufficiently large absolute C. We claim that
$$
                   \#\{y\text{ not good}\}\ll Y^{1-1/1000}.     \tag{3}
$$

At a strict record of positive date t, every nonempty
suffix has odd fraction below $\beta=11/20$. Hence the
record state z is at most
$2Y(3^\beta/2)^t+C_\beta$, by the geometric bound on the
additive correction from the suffixes. While $z>M$ we thus
have $t=O(\log Y)$ and $z\le3Y$. From any such z require
that the next record occur within
$r=\lfloor(\log_2 z)/2\rfloor$ steps. Failure implies
$Q_r(z)\ge\beta r$. For $Z\le z<2Z$ there are at most
$O(Z^{1-0.0035})$ such z. Indeed there are boundedly many
possible r, the first r parities permute the binary classes
and the fair upper tail is at most $2^{-0.007r}$ by the
entropy bound $1-H_2(11/20)>0.007$.
By FLOOR (4) at this $\beta$, each z can be a record of
at most $O(Y/z)$ starting integers in the octave. Summing
over $Z\gg M$ proves (3). On the remaining starts a record
at or below M must occur since there cannot be arbitrarily
late records above M. Its date is $O(\log Y)$, using the
last permitted gap. Only the strict cone bound of FLOOR §2
is used, which applies at the present fixed $\beta$ by its
proof or VARIATION (5) with the same binomial strip sum.

Remove also the **good** sites y with some ancestor $x\le M$.
Their number is $O(M\log Y)$. In fact take the last state
$z\le M$ before the visit to y. Each possible z begins only
one excursion before its next low visit. From the first good
site on this excursion at most $C\log Y$ dates remain.
Thus each z can supply at most $1+C\log Y$ such y.

Denote the remaining set by G. Each y in G is nonperiodic
since it descends to $[1,M]$ but has no ancestor there. Along
**any** forward orbit, all visits to G occur within an interval
of at most $1+C\log Y$ dates. Indeed after the first such visit
the orbit soon reaches a low state, after which no such visit
is possible. This avoids a factor counting how many returns
a single unknown orbit might make to the octave.

## 3. The long part of the inverse tree

For a chronological word w of length t with q odd branches
put $a_w=3^q2^{-t}$, and let $I_w z$ be the inverse of its
affine map when legal at z. Legality is one residue class
modulo $3^q$. At a positive integer y a legal inverse
is a positive integer x with exactly that path by parity.
Here $a_w\le y/x$. We claim
$$
 \frac1Y\sum_{y\in G}\,
    \sum_{\substack{w\ \text{legal root at }y\\ |w|\ge n}}
                     a_w\ll Y^{-1/10000}.                         \tag{4}
$$
To see this, charge the terms to the inverse x. We need only
$x>M$ and the multiplicity per x is $O(\log Y)$ by §2.
Each charge after division by Y is at most $2/x$.

For $M<x\le Y^3$ a contributing x must have
$Q_n(x)\ge\beta n$. On each octave count complete binary
periods and one extra. Its harmonic contribution before the
multiplicity factor is $O(2^{-0.007n})$. This works because
$2^n\ll M$. For $x>Y^3$ a trajectory requires at least
$\log_2(x/(2Y))$ steps to get to the octave by halving.
Thus we may instead use $r=\lfloor(\log_2 x)/2\rfloor$
root bits, with harmonic contribution $O(Z^{-0.0035})$ on
$[Z,2Z)$. Both ranges give (4) since
$0.007/(40\log_2 3)>0.00011$, absorbing the two logarithms.
On Haar trits the same long-root expression has expectation at
most $\sum_{t\ge n} 2^{-0.007t}$ since each word contributes
$a_w3^{-q}=2^{-t}$ before the root restriction is summed.
At either type of input we may therefore remove the long
sum at threshold $Y^{-1/20000}$ with probability cost
$O(Y^{-1/20000})$, in addition to the sites deleted in §2.

## 4. The short part is a function of k trits

Use $A_j$ for the normalized strict weight in VARIATION §2,
$A$ for its limiting function. Its (5), summed in the grade,
gives $\|A_j-A\|_\infty\ll_B(1+j)^{-B}$ for every B. By
VARIATION (11) we have at every ternary address
$$
                 D(z)=\sum_{w\ \text{legal root at }z} a_w A(I_wz).
$$
Define $U_k$ by keeping $|w|<n$ and using $A_n$ in place of A,
setting $U_k$ zero on nonunits. This uses at most $2n\le k$
trits. On units the short sum with A is comparable to the
same sum without A, by the truncated argument immediately
following VARIATION (11). Indeed dropping the first odd step
of a nonempty root supplies a unit for the strict part and
at most ten joining positions contribute to any resulting
word. This costs a constant independent of n. In particular
the short sum with A is bounded below on units by the empty
root. Thus replacing A by $A_n$ is a **relative**
$O_B((1+n)^{-B})$ change there. Combined with the discarded
long sum and boundedness of A this proves (2) for D.

For every y in G, FIRST (1),(3) at a nonperiodic site and
$m_y>M$ give $\delta_y\ll M^{-c}$ for some $c>0$, and
$P(y)=D(y)(1+O(\delta_y))$, using $D(y)=y h(y)$.
If $3\mid y$ its only ancestors are dyadic multiples, and
the mass is zero. This proves the remaining part of (2).

On either integer sample the trit residue distribution is
within $O(3^k/Y)$ of uniform in sum norm, also on the odd
sample by coprimality. Compare first to $U_k$ and then to
Haar D. Tightness gives the weak limit. To compare tails
sandwich between Haar thresholds $t(1\pm O(1/\log Y))$ with
additive error $O(Y^{-1/25000})$. TAIL (14) now gives (1)
and its uniform $O(t^{-2})$ upper bound for $1\le t\le Y^\epsilon$.
Integrating tails proves the assertions on the capped moments.

## 5. A cost for every possible escape

Along any unbounded trajectory $y_j=T^j x$, the sets of starts
hitting $y_j$ increase to the entire component C. Their ordinary
densities tend to $d_C$: use a fixed positive ancestor in C
and the equivalent description by the increasing union of
its backward sets, with the tightness argument below. For the
following lower bound only $\delta_{y_j}\ge\delta_{Tx}>0$
for large j is needed if $x$ is odd. For an even x take
its odd part first.

Each such trajectory has a state $y_j\in[Y,2Y)$ for all large
Y, by its first crossing. At this y, $P(y)/Y$ is bounded
below by a fixed positive constant. Thus
$$
 \liminf_{Y\to\infty}\frac1Y\sum_{Y\le y<2Y}P(y)
    \ \ge\ 1+\nu\sum_{C\ {\rm escaping}}d_C .                    \tag{5}
$$
Indeed on any fixed finite list of escaping components choose
one such state for each. These states are distinct. The capped
mean accounts for the one, and the cap on the selected states
costs $o(1)$ after division. To check the density convergence
above, use the minimum along each ordinary orbit. By FLOOR (1),
the upper probability that this minimum exceeds B tends to
zero as $B\to\infty$. Each of the finitely many possible minima
through B in C reaches $y_j$ for all sufficiently large j.
Therefore $\lim_j\delta_{y_j}=d_C$. This argument uses no
countable additivity assertion for natural densities.

For example an upper bound $1+o(1)$ on the **uncapped** mean
along any unbounded sequence would exclude escape. It is open.
In particular (1) cannot simply be integrated through values of
order Y. The proof allows long finite excursions as well as
infinite ones.
