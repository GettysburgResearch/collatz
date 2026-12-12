# A polynomial separation for the number of reachable dyadic rationals

**Proposed written theorem, source-qualified.** Consider the two maps
$F_0(x)=x/2,\ F_1(x)=(3x+1)/2$ without a parity restriction, and
the ordinary shortcut map T choosing the parity branch. Let
$N_k(x)$ count distinct values in $[1,4)$ of exact denominator
$2^k$ reachable from x by **any** finite composition of the two maps.
There is an absolute $\delta>0$ such that for each positive integer x,
$$
 \boxed{\begin{array}{ll}
    N_k(x)\ll_x 2^k k^{-1/2} &\text{if the ordinary orbit is bounded},\\
    N_k(x)\gg 2^k k^{-1/2+\delta} &\text{if the ordinary orbit escapes}.
 \end{array}}                                                       \tag{1}
$$
The second estimate holds for all sufficiently large k depending
on x, with an absolute implied constant. This increases the gain
$\sqrt{\log k}$ in [DYNAMICS_REACH](DYNAMICS_REACH.md) to a
positive power of k. The first bound is exactly §1 of that note.
We do not obtain a universal upper bound to separate from the second
line. A nonstandard cycle is on the bounded side.

Two ingredients allow a polynomial gain.

* A common output forces two **specified final odd counts** on one
  binary tape. Follow the geometric mean of their conditional
  probabilities. At an effective scale this supermartingale loses
  a fixed fraction in expectation, even though each marginal is
  an exact martingale.
* The positions of the binary changes used in [TOWERS](../capacity/TOWERS.md)
  can be controlled at a positive fraction of the logarithmically
  many scales, outside a set of indices of polynomially small density.
  It is important to distinguish failures detectable after a few
  digits from those requiring a long look ahead.

## 1. Outputs and the paired experiment

Use base-two logarithms, $\gamma=\log_2 3$, $\mu=1-\gamma/2$, and
$m=\lfloor k^{1/4}\rfloor$. As in DYNAMICS_REACH take any true
shortcut segment
$$
    v_i=T^i v_0,\quad 0\le i<m,\qquad
                 2^{\mu k}\le v_0\le 2^{\mu k+1}.
$$
This is available at a first height crossing on any escaping path.
Take $r_i$ so that
$t_i=3^{r_i}v_i/2^k\in[1,3)$. Then $r_i=k/2+O(m)$.
For $m/2\le i<m$ let $A_i$ be the set of values in $[1,4)$
of exact denominator $2^k$ given by length-k words of grade $r_i$
from $v_i$. The elementary binomial and intercept argument of
[DYNAMICS_REACH §4](DYNAMICS_REACH.md) gives
$|A_i|\gg 2^k/\sqrt k$ uniformly. It suffices there to prescribe
the wrong first parity, prescribe a large fixed number of zeros
at the outer end and use the square-root moment of the remaining
intercept. No ternary test is necessary.

Use a common Haar $U\in\mathbb Z_2$ and ordinary parity iteration
on the binary integers
$$
       X_i=v_i+3^{-r_i} U,\qquad E_i=\{Q_k(X_i)=r_i\},
$$
where $Q_l$ counts odd departures through l steps. For $i\ne j$,
$$
                |A_i\cap A_j|\le 2^k\Pr(E_i\cap E_j).              \tag{2}
$$
Indeed for a common output $c/2^k$, each of its two words is
the actual parity word of its source $X_i$ or $X_j$ when
$U\equiv-c\bmod2^k$. The word formula has numerator $c+U$
there. Divisibility by $2^k$ makes every prescribed bit legal,
by reducing modulo two and peeling. Distinct common outputs give
distinct cylinders since at fixed i a given cylinder determines
the whole word and hence the output.

We will prove, for all but $O(m^2 k^{-\delta})$ ordered pairs,
$$
                  \Pr(E_i\cap E_j)\ll k^{-1/2-\delta}.             \tag{3}
$$
The remaining pairs, including the diagonal, cost $O(k^{-1/2})$
each by the marginal binomial law. Cauchy's inequality on the
multiplicity function now gives (1) from (2) and the sizes of $A_i$.
We decrease $\delta$ as needed throughout.

## 2. A loss in the geometric mean of the two bridge probabilities

Fix two indices and write $\Delta=t_i-t_j$. Consider a date
$k-n$, with $n$ a power of two between $k^{1/16}$ and $k^{1/8}$.
Call this scale **effective** for the pair if a probability on
integer positions $(p,s)$ exists satisfying
$$
 \begin{gathered}
   n/256\le p\le n/3,\qquad |s-p/2|\le C\sqrt n,\qquad
           \operatorname{dist}(2^p3^{-s}\Delta,2\mathbb Z)\ge 1/3,\\
   \Pr(p\in I,\ s-p/2\in J)\le C
       \min(1,|I|/n)^{3/4}\min(1,|J|/\sqrt n)
                     \quad(|I|,|J|\ge1).                          \tag{4}
 \end{gathered}
$$
C is a sufficiently large absolute constant fixed in §§5–6.

Use the filtration of low digits of U. At the start of this scale
write $u=r_i-Q_{k-n}(X_i)$ and $v=r_j-Q_{k-n}(X_j)$ for the two
remaining counts. For each arm let E denote its real affine intercept
up to this date, computed by iterating its parity word on zero.
Call the prefix regular if
$$
  |u-n/2|,\ |v-n/2|\le R\sqrt n,\qquad E,E'\le k^{10},             \tag{5}
$$
with a fixed absolute R to be chosen large. At each time t use
$$
   M_i(t)=\Pr(E_i\mid\mathcal F_t),\quad
   W_t=\sqrt{M_i(t)M_j(t)} .
$$
Each M is a martingale and W is a supermartingale. All unread
parity tapes separately have the fair iid law at each prefix.
In particular $M_i(k-n)=2^{-n}\binom nu$, interpreted as zero
out of range.

**Loss lemma.** On every regular prefix at an effective scale, for
$B=2^{12}$, $n'=n/B$, and all sufficiently large k,
$$
 \mathbb E(W_{k-n'}\mid\mathcal F_{k-n})
                           \le (1-c_R) W_{k-n}                     \tag{6}
$$
for some $c_R>0$ depending on R and the constant of (4).

Here are the pointwise identities used below. At an intermediate
date with N bits left and residuals U and V (temporarily using U
for a count), if $W_t>0$, the relative conditional loss
$(W_t-\mathbb E_t W_{t+1})/W_t$ equals
$$
    1-\sqrt{ab}-\sqrt{(1-a)(1-b)}\ \ge\ (a-b)^2/8 ,               \tag{7}
$$
where $a=U/N$ and $b=V/N$ if the next parities agree,
$b=1-V/N$ otherwise. Indeed either arm's next parity flips with
the fresh bit. The ratios of the two new M values to the current
one are twice the probabilities of the corresponding outcomes
under their respective binomial bridges. The left side in (7)
is half the sum of two squares of differences of square roots.
In particular on equal parity dates, (7) detects a difference
of residuals.

There is a uniform lower bound on the chance of an equal parity
date among any three consecutive departures, conditional at their
start. The slope ratio of the binary states on the unread tape
is a power of three with exponent the signed residual difference.
When this difference is even the ratio is 1 modulo four. If the
current parities differ, the inputs are $z,z+c$ modulo four
for an odd constant c. On even z the next parities differ just
when $c=3\bmod4$, and on odd z just when $c=1\bmod4$.
Thus with probability $1/2$ the next parities match.
If the residual difference is odd, a mixed departure first makes
it even. This proves the assertion.

## 3. Why the two residuals must separate

For the proof of (6) condition on the prefix (5) under the original
fair law. Let $D_l$ denote the signed difference of the remaining
counts after l further steps. It starts at $u-v$ and is a martingale
with increments zero on equal parities and a fair sign on different
ones. Set $l_0=n-\lfloor n/512\rfloor$. We claim
$$
                          \mathbb E|D_{l_0}|\gg_R\sqrt n .          \tag{8}
$$
For each point in (4) take $l=n-p$ and ask for $u-s$ odd departures
of the first arm in these l steps. The probability is $\gg_R n^{-1/2}$
by the local binomial estimate. If $D_l=0$ too, the second count
is $v-s$. The actual state difference is an ordinary integer since
the slopes on the unread input agree. As a real number it is
$$
   2^p3^{-s}\Delta+
   2^{-l}(3^{u-s}E-3^{v-s}E')+E_l-E'_l ,                         \tag{9}
$$
where the last two intercepts start from zero at the current scale.
Indeed the common U term cancels exactly in the two word formulas.
One can use ordinary integer lifts of the initial states for the
parity tests, or compute the common-input identity in $\mathbb Q_2$.
The rational difference belongs to $\mathbb Z_2$ and has only
powers of two in its reduced denominator. The middle term is
$o(1)$ since $l\asymp n$ and each new count is $l/2+O_R(\sqrt n)$.

Apply the argument of [TOWERS §1](../capacity/TOWERS.md) and
[PR 230, CAPACITY §§2–3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md).
We detail the changes for an initial offset $D_0$.
When the last J parities agree, the contributions of those J
departures to the two local intercepts cancel. Except for probability
$O_R(\rho^J/\sqrt n)$, $\rho<1$, on the specified pair of counts,
the absolute difference of the two older contributions is below
$1/4$. This uses the marginal square-root estimates conditional on
the two respective counts, by the same sampling-without-replacement
argument as in CAPACITY, and a union bound. Thus if the next
parities were also equal the integer in (9) would be even,
contradicting (4). Fix J large. We have accounted for probability
$\gg_R n^{-1/2}$ by $D_l\ne0$ or a mixed departure at one of the
last $J+1$ dates, with the specified first-arm count up to bounded
shifts.

Let $a(d,z)$ count, in conditional probability, mixed departures
from zero at local time d with first-arm count z since the restart.
Every excursion after a visit to zero has the joint survival and
grade bound of CAPACITY (6). Its proof uses only fresh fair marginal
parities, fair signs on mixed dates and a conditional expected wait
for a mixed date at nonzero gap b of at most $4+v_2(|b|)$.
Here the wait bound is unchanged: the two odd slopes have ratio
$3^{\pm b}$, so matching j further parities forces a congruence
of probability at most $2^{v_2(3^{|b|}-1)-j}$.

The contribution before the **first** visit to zero, with the
specified count at any of these dates, is $O(|D_0|/n)$.
Indeed the time from level b to $b-1$ for the absolute simple
walk in mixed steps has the ordinary one-level tail, but the
physical waits depend on the level. Here is a direct verification.
Start the killed simple walk at $d=|D_0|>0$. Its chance of avoiding
zero through N mixed steps is $O(d/\sqrt N)$ by reflection.
For $j\ge d^2$ the killed mass at b after j steps is
$$
             \ll d b\, j^{-3/2} \exp(-c b^2/j).
$$
This follows by subtracting the two reflected binomial masses
and telescoping adjacent lattice differences, using the smaller
of b and d for the number of differences and the larger for
the size of the numerator in the binomial ratio. Since
$\sum_{b\le A} b(4+v_2(b))\ll A^2$, the expected wait charged
at such j is $O(d/\sqrt j)$. For $j<d^2$ use the free binomial
upper bound, giving $O(1+\log(2+d)/\sqrt{1+j})$ for this charge:
on each interval of length $\lceil\sqrt{1+j}\rceil$ up to
$d+j$ sum the counts of multiples of $2^a$ over a, then sum
Gaussian tails over intervals. The total through N mixed steps
or killing is $O(d^2+d\sqrt N)$. For $d\le\sqrt N$, Markov's
inequality and reflection now give $O(d/\sqrt N)$ survival
through N physical steps; for larger d use one. Require survival
to halfway and use the maximal binomial atom thereafter to get
the stated $O(d/n)$. For $d=0$ the initial contribution is absent.

Consequently after the bounded shifts are absorbed we have
$$
 \frac1{\sqrt n}\ll_R
 \frac{|D_0|}{n}+
 \sum_{d\le l,z}\frac{a(d,z)}{1+l-d}
 \exp\left(-c\,\frac{(u-s-l/2-z+d/2)^2}{1+l-d}\right).
$$
Integrating (4) as in TOWERS costs $O(1/n)$ per coefficient
since $u-s-l/2=u-n/2-(s-p/2)$. All dates used are strictly
before $l_0$. Finally $|D_0|+\sum_{d<l_0,z}a(d,z)=\mathbb E|D_{l_0}|$
by conditional drift. This proves (8).

**Finishing (6).** Since $\mathbb E D_{l_0}^2\ll_R n$, (8) gives a
fixed positive probability that $|D_{l_0}|\ge c\sqrt n$.
At the same time we can require both remaining counts to be
within $C_R\sqrt n$ of half the remaining time, by choosing
$C_R$ large and using the two marginal variances. During the next
$\lfloor c' n\rfloor$ dates this event with c halved and
$C_R$ doubled still has probability bounded below at each date,
by the bounded-increment second moment estimates for sufficiently
small fixed $c'>0$. Choose $c'$ so these dates end before $n'$
steps remain. Start disjoint triples of dates in this interval.
At the start of each triple the weakened bounds hold with
probability $\gg_R1$. Through the triple they persist with
slightly worse constants by bounded increments. Whenever they hold
we have $W_t\gg_R n^{-1/2}$ by the local binomial bound, and
at an equal parity date the relative loss in (7) is $\gg_R1/n$.
The last observation of §2 therefore gives expected absolute loss
$\gg_R n^{-3/2}$ per triple. Summing and using
$W_{k-n}\ll n^{-1/2}$ proves (6).

## 4. Accumulating the losses without assuming independence

Use the $J\asymp\log k$ values $n=B^l$ between $k^{1/16}$ and
$k^{1/8}$, in decreasing order. If at least half are effective then
(3) holds. To see this, let G count the scales which are effective
and have regular starting prefixes. By (6), multiplying W by
$(1-c_R)^{-1}$ after each such scale gives a process whose
expectation at scale endpoints cannot increase. Thus
$$
   \Pr(E_i\cap E_j,\ G\ge J/4)\le (1-c_R)^{J/4} W_0
                                    \ll (1-c_R)^{J/4}/\sqrt k.      \tag{10}
$$
Here $W_k$ is the indicator of both events.

The intercept cutoff fails at one of the J dates for either arm
with probability $O(J k^{-5})$, by the uniform square-root bound
of [SPECTRUM §1](../capacity/SPECTRUM.md). On $E_i$ the first
residual count is the sum of the **last n** bits on that arm.
For any event of the last $\lfloor k^{1/8}\rfloor$ bits, the joint
probability with $E_i$ is at most $C/\sqrt k$ times its probability
under fair bits, by independence and the maximal binomial atom on
the earlier part. The same holds for the second arm separately.

Under fair bits the probability that at least $J/10$ suffixes
have count deviating by more than $R\sqrt n$ is exponentially
small in J for R sufficiently large. Indeed partition the suffixes
into successive disjoint rings, shortest first, and divide each
centered ring sum by the square root of its larger endpoint n.
The resulting variables are independent with uniform Gaussian
tails. The vector of normalized centered suffix sums is their
convolution with the weights $B^{-l/2}$ for $l\ge0$, truncated
to J entries. Its squared norm is at most four times the sum
of the squares of the independent variables by the triangle
inequality. An exponential moment bounds the chance of squared
norm at least $JR^2/10$ by $\exp(-c J)$ after fixing R large.
This proves the required complement bound for (10). It avoids
a comparison of the size of $c_R$ with the probability of a
single irregular prefix.

## 5. Locating effective scales on a common array

Take $i<j$ and fix $d=j-i$. Approximation by a rotation gives,
with $b_i=r_i+Q_i(v_0)-r_0$,
$$
        t_i=2^{-i}3^{b_i}t_0(1+O(e^{-c k})),\qquad
                     b_i=i/\gamma+O(1),
$$
by summing the logarithmic corrections at the first m states,
all exponentially large. In particular $f=b_j-b_i=d/\gamma+O(1)$
takes only boundedly many values for each d. Work separately for
each. The absolute number
$t_0 |1-2^{-d}3^f|$ is bounded above and at least $k^{-C_0}$
by the finite irrationality measure used in DYNAMICS_REACH §2.
Choose an integer a of magnitude $O(\log k)$ so that
$X=2^a t_0|1-2^{-d}3^f|\in[1,2)$. Then
$$
            |\Delta|=2^{-i-a}3^{b_i} X+O(e^{-c k}).                \tag{11}
$$
All constants are independent of d and f.

Use the board for $X3^z$ in [SLICES](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md)
with $100m$ rows. Write its coordinates as $(u,w)$,
$w=v+\mu u$, avoiding confusion with the earlier counts. At a
change in row z at bit position P they are
$u=P/\gamma,\ w=z-P/2$, up to bounded errors. Define
$$
                \xi=\mu/\gamma,\qquad w_i=b_i-(i+a)/2
                                      =\xi i+O(\log k).
$$
At scale n partition the line of $\xi i$ in ordinary dyadic cells
of length $h=n/1024$. For a cell $[a_0,a_0+h)$ meeting the range,
take the rectangle
$$
    w_0=a_0-h,\qquad u_1=w_0/\mu,\qquad
    u_1-128h<u<u_1,\qquad w_0<w<w_0+4h .                            \tag{12}
$$
This is admissible in SLICES, **protected from below in v**:
$w_0-\mu u_1=0$ and all tiles have $b_*-h_*\ge0$ in the notation
there. Its interior lies in the board with the required margin
in u since $i\ge m/2$, $n\le k^{1/8}=o(m)$.

Use the band of length $\sqrt n$ about $w_i$ inside this rectangle.
If at least half the band admits the horizontal estimate
[TOWERS (5)](../capacity/TOWERS.md) with a fixed constant,
sample uniformly in its good part and use the conditional measures
of that estimate. For each resulting change put
$$
                        p=i+a-P,\qquad s=b_i-z .
$$
By (12) we have
$$
      \frac{\gamma h}{\mu}-O(\log k)\le p
          \le (2\gamma/\mu+128\gamma)h+O(\log k),\qquad
      s-p/2=w_i-(z-P/2).
$$
Thus the size conditions in (4) hold and the probability has the
required rectangle bound, using the integration in TOWERS §2.
Since the change gives distance at least $1/2$ from $2\mathbb Z$
for $2^{-P}3^z X$, (11) gives at least $1/3$ for
$2^p3^{-s}\Delta$. The error is exponentially small since
$n=o(k)$ and distance is unaffected by sign. This proves
effectiveness whenever the indicated band has enough good lines.

## 6. Exponential control in the number of scales

We give the details because losing a small constant fraction of i
**separately at each scale** would not suffice for (3).
In the proof of SLICES §§4–5 use $\alpha=3/4$, the uniform w
coordinate, and the random choices among horizontal children
as there. At each step let g be the number of dyadic levels used
in w, H the number of horizontal choices and
$Z=\log_2 H-\alpha g$. Conditional on the past of the construction
the estimates in SLICES give
$$
            \mathbb E Z\ge1,\qquad
            \mathbb E 2^{c(g+|Z|)}\le C_1
$$
for some absolute constants, while steps remain. Thus there
exist fixed $\lambda,\tau>0$ with
$\mathbb E 2^{-\lambda Z+\tau g}\le1$, by Taylor expansion,
first choosing $\tau/\lambda$ small and then $\lambda$ small.
The product is a nonnegative supermartingale.

Stop at the first prefix with cumulative Z below $-A$,
for a large absolute constant A. For each $l\ge1$ let
$f_l(w)$ be the conditional probability in the horizontal choices
of first stopping this way at cumulative dyadic depth l.
Then, with w uniform on the vertical interval of (12),
$$
               \mathbb E_w f_l(w)\le 2^{-\lambda A-\tau l}.        \tag{13}
$$
Moreover $f_l$ is constant on each dyadic subinterval of that
interval at depth l, disregarding endpoints. Indeed each decision
through a specified depth uses only the vertical bands already
selected, with probabilities constant on them. Include the terminal
single choice for a bounded width as in SLICES, before moving to the
uncovered point. For lines with $\sum_l f_l(w)\le1/2$ the retained
conditional mass is at least $1/2$, so the horizontal estimate
in §5 above holds with a constant depending only on A. This fixes
the constant in (4).

Here is a useful consequence for a whole cell in (12). Write
$L_*=\lfloor\log_2(h/\sqrt n)\rfloor$, positive for large k.
For each $1\le l\le L_*$ there is a collection of bad dyadic
descendants at depth l of that cell, of total relative length
at most
$$
                       C_2\, 2^{-\lambda A-\tau l/2},               \tag{14}
$$
such that every ineffective i has $\xi i$ in one of these
collections. To see this, for $l<L_*$ flag vertical intervals
where $f_l(w)>c_1 2^{-\tau l/2}$, with $c_1$ so small the
thresholds sum to at most $1/4$. Flag all depth-l descendants
of the cell within $2\sqrt n$ of one of these intervals.
Their measure has (14) by (13), since the interval sizes are
$4h2^{-l}$ and $h2^{-l}\ge\sqrt n$. If no such flag occurs,
every point of the band, up to a null set, passes the tests at
the early depths, using $|w_i-\xi i|=O(\log k)$. For the tail,
flag a depth-$L_*$ descendant if the integral of
$\sum_{l\ge L_*} f_l$ on its $2\sqrt n$ neighborhood exceeds
$\sqrt n/10$. This gives (14) again by bounded overlap and
(13). In an unflagged descendant less than half of the band can
have tail above $1/4$. Section 5 proves the claim.

It remains to count points lying in such collections at many
scales. Use uniform real measure on $[0,2^{\lceil\log_2 m\rceil})$,
putting empty flags on cells not in use. Each test has a starting
binary depth s (the partition into cells of length h). If a depth-l
flag occurs, record the integer interval $[s,s+l)$ of binary
digits. For any fixed collection of disjoint such digit intervals
the probability that all the flags occur is at most the product
of (14), by successive conditioning. The flagged sets can be
different in different parent cells.

If at least $J/2$ tests flag the point, choose one interval per
such test. Their starting depths are distinct. Greedy selection
in descending length gives a disjoint subcollection of total
length at least $J/6$, since the threefold enlargements cover
the original intervals. By a union bound, even dropping the
disjointness requirement **after** bounding each probability,
the total exceptional probability is at most
$$
      2^{-\tau J/24}
       \left(1+C_2\,2^{-\lambda A}
                         \sum_{l\ge1}2^{-\tau l/4}\right)^J
                         \le 2^{-c_2 J}.                            \tag{15}
$$
Choose A large for the last inequality. All flagged events are
constant on dyadic intervals of length at least
$\min_n\sqrt n$, and the test cells use a common dyadic grid.
Thus their majority event is also a union of intervals of at
least this length, using half-open cells. The $\xi i$ are spaced
by the fixed positive constant $\xi$. This converts the measure
bound into $O(m\,2^{-c_2 J})$ indices i. The count is uniform
for each fixed d and each of its bounded list of f values.
Summing over d proves that all but $O(m^2 k^{-\delta})$ pairs
have at least half the scales effective. Sections 1–4 now give (1).

## Verification and scope

[BridgeLoss.lean](BridgeLoss.lean) checks the parity comparison
modulo four, the elementary inequality for the geometric mean,
the exact cancellation behind (9) and the multiplicity implication
for endpoint words. The stochastic and geometric arguments remain
written mathematics. In particular the use of the conditional
subdivision in SLICES and of the joint excursion estimate in
CAPACITY are separate inputs. The proof does not provide an
effective numerical exponent or an onset for (1).
