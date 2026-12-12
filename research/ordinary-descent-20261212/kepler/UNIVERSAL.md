# Attaining the inverse entropy ceiling from every prescribed ternary unit

**Proposed written results.** We use the Haar theorem in
[INVERSE](../trit/INVERSE.md). The passage to supplied states below
uses a second stationary chain, with the **desired source** fixed
at the outset. Its randomness concerns the choice between legal
physical words. Its block lengths and probabilities may depend on
the entire current low block of the source.

Let \(U=\mathbb Z_3^\times\). At \(y\in U\) a gap \(g\ge1\)
costs g shortcut steps and arrives at \((2^g y-1)/3\).
Every arrival must belong to U. Denote by \(C_n(y)\) the minimum
clock through n arrivals, and define
\[
       \theta_*=0.6090897679\ldots,\qquad
       H_2(\theta_*)=\theta_*\log_2 3,\qquad a_*=1/\theta_* .
\]

**Theorem.**

1. At **every** \(y\in U\) and every \(0<p\le\theta_*\) there
   are continuum many infinite legal gap sequences with
   \[
                    \lim_{n\to\infty}
                    \frac{n}{g_1+\cdots+g_n}=p.                 \tag{1}
   \]
   Zero can also be attained.
2. The worst minimum finite clock satisfies
   \[
             \lim_{n\to\infty}\ \max_{y\in U} C_n(y)/n=a_* .    \tag{2}
   \]
   For Haar-almost every y even the upper limiting frequency
   of every infinite legal path is at most \(\theta_*\), by
   INVERSE. Exceptional individual sources can admit higher frequencies,
   as at the fixed point \(-1\) with every gap one.
3. The stationary block rule below allows arbitrary finite lists
   of distinct compatible choices with at least two of positive
   probability at every state. It has exactly Haar as stationary
   law on its auxiliary trit state. Every prescribed initial state
   has the same almost-sure limiting choice frequencies. In
   particular, at each fixed \(0<p<\theta_*\) there is a
   bounded-gap random construction giving (1) and a positive
   rate of choice entropy. The rate for a particular rule is
   given in (8) below.

The entropy argument is closely related to
[Weaver 127 §§1–9](https://rstation.ai/problems/collatz/papers/127)
on stationary inverse chains with a cap and positive probabilities
for every legal exponent. In particular, supplied-state trajectory
laws and transfer from near-optimal finite windows have that
precedent. [Worst-root inverse cost, rStation 229 §2](https://rstation.ai/problems/collatz/papers/229)
already derives the worst-root limit in terms of
\(\Theta_\infty\) from Weaver 127. Thus (2) is also an immediate
corollary of that result and the new identification
\(\Theta_\infty=\theta_*\) in INVERSE. We give a direct proof allowing sparse lists, two-stage choices across block
boundaries and different clocks, without a finite-window optimizer.
We also use the stationary entropy argument of
[STATIONARY](../trit/STATIONARY.md) and the two-position correction
idea of INVERSE. See [Weaver 150](https://rstation.ai/problems/collatz/papers/150)
for strict obstructions at fixed memory. Our passage to the
endpoint increases the allowed block sizes.

## 1. The block rule

Keep a fixed \(r\ge2,\ Q=3^r\), and a finite set of permitted
durations l with distinct values more than four apart. A *base*
word has ones at
\[
               1\le s_1<\cdots<s_{r-1}\le l-5,\qquad s_r=l .
\]
As in INVERSE, read from the outside inward and put
\[
          M=2^l,\qquad d=\sum_{i=1}^r 3^{i-1}2^{l-s_i}.
\]
Write \(E=\{0,1,5\}\), and \(h(0)=0,\ h(1)=2,\ h(5)=4\).
Moving the last one to \(l-h(e)\) adds \(Qe\) to d. In
particular all three modified words are valid binary words.

The auxiliary state Y can be **any** ternary integer. Given
\(Y\bmod Q\) choose a label \(b=(e,l,w)\), with \(e\in E\) and
w a base word of duration l, satisfying
\[
        Y-e\in U,\qquad  M(Y-e)-d\equiv0\pmod Q .
\]
Use any fixed distribution on these labels at each residue,
with at least two different labels of positive probability.
Update by
\[
                       Y'=\frac{M(Y-e)-d}{Q}.                   \tag{3}
\]
Here e chooses the modification of the **preceding** word.
The actual input to the present word before reading its
binary letters is \(Y-e\). At the next date the new choice
\(e'\) makes \(Y'-e'\) a unit, and
\[
              Y-e=\big(Q(Y'-e')+d+Qe'\big)/M .
\]
Thus concatenating the modified words gives exactly the
inverse series. The actual arrival at its r-th one has
state \(2^{-h(e')}(Y'-e')\), a unit. Its remaining \(h(e')\)
zero letters contribute to the next gap. All other intermediate
odd arrivals are units as well. Indeed each is the source
of a remaining series with a first term \(2^{-g}\) and later
terms divisible by three. This reasoning applies to arbitrary
infinite concatenations, since the product of the successive
\(Q/M\) tends to zero in the trits. To start at a given
unit y with no preceding word, we make one preliminary
block with \(Y=y,\ e=0\) in (3), as constructed in §4.

## 2. Exact separation after fixing only the total clock

Start the rule at \(Y_0\). Its first n choices have total
clock \(L_n=\sum_{i<n}l_i\) and total multiplier \(P=2^{L_n}\).
Writing their e labels as \(e_{-1},e_0,\ldots,e_{n-2}\),
we have
\[
             Q^nY_n=P(Y_0-e_{-1})-D,                            \tag{4}
\]
where D is the intercept numerator of the binary concatenation,
modifying every word except the last according to the next e.
This follows by induction from (3).

For fixed \(L_n\), the labels are recoverable from
\(D+P e_{-1}\). First, D modulo P determines the entire
binary word. At the first difference in order of increasing
powers of two the coefficient difference is odd, with all
smaller powers having identical coefficients. The number of
ones is fixed. Now the position of the r-th one determines
the first l and its modification since the sets
\(\{l,l-2,l-4\}\) for distinct durations are disjoint.
Remove all l letters of that block and repeat. Thus the
words, durations and internal modifications are all known,
and subtracting D recovers \(e_{-1}\). This separation does
not require that the list of durations itself be conditioned on.

## 3. Haar stationarity and convergence

The transition is Feller on \(\mathbb Z_3\) by local constancy
of the choices and continuity of (3) on each cylinder.
Haar is stationary, because given the low digit modulo Q
and choice, its remaining part is Haar and undergoes a unit
affine map.

Take any stationary law, and realize the chain in two-sided
stationary time. Use natural logs and base-Q digits, starting
at digit zero. Write \([Y]_j=Y\bmod Q^j\) in least nonnegative
residues. For \(s\le t\) let \(\mathcal F_{s,t}\) record
\([Y_i]_1\) and the choices at all dates \(s\le i<t\).
The record determines \([Y_s]_{t-s}\) by (4), shifted in time.
Conversely this residue and the labels determine each of the
recorded low digits. The likelihood of any specified history
is constant on its compatible starting cylinder.

Let \(H_{s,t}\) be the entropy of the random conditional
probability vector of \([Y_t]_1\) given \(\mathcal F_{s,t}\).
By the preceding description this is the entropy of digit
\(t-s\) of \(Y_s\) under the stationary law conditioned on
its realized lower digits. Multiplication by P just permutes
the conditional digit after a known translation. These
conditional probability vectors are bounded martingales as
s decreases for fixed t. Their entropies converge almost surely
and in mean to a stationary sequence \(H^*_t\). In particular
\(h_j=\mathbb E H_{0,j}\) is nonincreasing by conditioning, with
limit \(h_\infty=\mathbb E H^*_0\). Hence
\[
          F(m):=H([Y_0]_m)=\sum_{j<m} h_j
                                  =m h_\infty+o(m).             \tag{5}
\]

Keep only the data \(\mathcal C=(u=[Y_0]_n,L_n)\).
Conditionally, the variable \(W=(Y_0-u)/Q^n\) still has its
original law at u, independent of the choices, and
\[
           Y_n=P W+V,\qquad
        V=\frac{P(u-e_{-1})-D}{Q^n}\in\mathbb Z .                \tag{6}
\]
For fixed data, the V values are distinct on all the possible
label sequences by §2. They have magnitude at most exponential
in n with fixed constants. Fix a sufficiently large integer
C so that reduction modulo \(Q^{Cn}\) keeps them distinct,
and let \(m=Cn\).

There is a constant \(\xi>0\) such that, except with probability
exponentially small in n, the conditional entropy of
\([V]_m\) at the given data is at least \(\xi n\).
Indeed, by finiteness the largest individual one-step probability
is at most \(e^{-2\xi}<1\) for some \(\xi>0\).
Before conditioning on \(L_n\) every label sequence at u
has probability at most \(e^{-2\xi n}\).
There are only \(O(n)\) total clocks. Except on a set of
probability \(O(n e^{-\xi n})\) the realized clock has
conditional probability at least \(e^{-\xi n}\) at u.
On this event every conditional atom is at most \(e^{-\xi n}\).

On the other hand the averaged entropy gain in (6) is
\[
 \begin{split}
 0\le G_n&=H([Y_n]_m\mid\mathcal C)
                        -H([P W]_m\mid\mathcal C)\\
         &\le F(m)-F(n+m)+F(n)=o(n).                            \tag{7}
 \end{split}
\]
The first inequality uses independence in (6), and the upper
bound uses stationarity and (5).

We give the contradiction argument explicitly to address the
dependence of the clock and conditional translations on u.
Suppose \(h_\infty<\log Q\). For fixed data let \(b_j\)
be the entropy of digit j of V conditioned also on its
lower digits, averaged over those lower digits. With probability
tending to one the entropy lower bound above guarantees at least
\(\beta m\) positions \(j<m\) with \(b_j\ge c\), for fixed
\(\beta,c>0\).

For a fixed \(k\ge2\), consider a k-digit block starting at j.
Condition on the data and the lower j digits of \(P W,V\)
separately. Write A and B for the respective laws of the
k-digit blocks under this conditioning. Their conditional
sum is a convolution in the cyclic group of order \(Q^k\),
up to a fixed carry. Write
\[
              D(A)=(k-1)\log Q-H(A)+H(A\bmod Q).
\]
If \(H(B\bmod Q)\ge c/2\), two residues in the support differ
modulo Q, so their difference generates a subgroup containing
all multiples of Q. Equality in \(H(A*B)\ge H(A)\) would
imply that A is invariant under this subgroup, by strict
concavity of entropy. It would give \(D(A)=0\). Thus on
\(D(A)\ge\eta k,\ H(B\bmod Q)\ge c/2\) the gain has a positive
lower bound depending only on the fixed parameters, by
compactness. For \(b_j\ge c\) the second condition holds with
probability at least \(c/(2\log Q)\) given the data, independently
of A. The sum of the expected block gains over j is at most
\(kG_n\) by the chain rule in each residue class modulo k.
Indeed conditioning on both lower parts only decreases the
entropy of the next sum block, and any partial end blocks also
have nonnegative gain. We conclude that
\[
        \sum_{j=0}^{m-k}\Pr\{b_j\ge c,\ D(A)\ge\eta k\}=o(n)
\]
for each fixed \(k,\eta>0\) with \(k\ge2\) integral.

Put \(D^*_t=\log Q-H^*_t\). By the ergodic theorem there is
a shift invariant event \(\mathcal E\) of probability \(a>0\) where the
limiting time average of these nonnegative defects exceeds
\(3\epsilon>0\). For fixed k sufficiently large, for every s
the event
\[
                 \mathcal E,\qquad
            \sum_{i=1}^{k-1}D^*_{s+i}<2\epsilon k
\]
has probability below \(a\beta/16\), by stationarity.
Replace the summands by \(\log Q-H_{0,s+i}\), with
\(s=n+j\), and denote the resulting sum by \(R_j\).
The replacement has vanishing mean absolute error uniformly
in these s, by stationarity and martingale convergence.
Hence \(\Pr(\mathcal E,\ R_j<\epsilon k)<a\beta/8\) for large n.
The block defect \(D(A)\) is the conditional expectation of
\(R_j\) given \(\mathcal C,[PW]_j\). Indeed (6) preserves the
conditional upper law given u and merely permutes digit fibers
by P. Apply the chain rule above the first digit. Consequently
\[
       \Pr(R_j\ge\epsilon k,\ D(A)<\eta k)\le\eta/\epsilon .
\]
Choose \(\eta\) small enough that
\(\Pr(\mathcal E,\ D(A)<\eta k)\le a\beta/4\) for every j and all
large n. On E, outside a negligible event, at least
\(\beta m-k\) positions have \(b_j\ge c\). Summing the last
probability bound leaves at least \(a\beta m/2\) in the
preceding \(o(n)\) sum. This contradiction proves
\(h_\infty=\log Q\). All h values in (5) must be maximal,
so the stationary law is Haar.

For every fixed initial Y, the empirical distributions of this
chain converge to Haar almost surely. As in INVERSE §2, every
subsequential limit is stationary by the bounded martingale
difference strong law on a countable dense collection of
continuous tests, compactness and the Feller property. Another
bounded martingale difference law yields convergence of all
choice frequencies. In particular for probabilities \(\pi_z(b)\)
at residues z and their entropy \(H(\pi_z)\), the limits of
clock per block and of negative log probability per block of
the realized label string are
\[
      \bar l=Q^{-1}\sum_z\sum_b\pi_z(b)l(b),\qquad
      \bar h=Q^{-1}\sum_z H(\pi_z)>0 .                           \tag{8}
\]
Here all positive probabilities are bounded below, and the
law of a given string starting from a known state is the
product of the successive choice probabilities.

## 4. Supplying the lists for near-optimal clocks

Fix \(0<p<q<\theta_*\), choosing \(q>1/2\). Let r be large,
\(l=\lceil r/q\rceil\) and \(l'=\lceil A r\rceil\) with
\(A>\max(6,1/p)\). A unit y is *good* if there is a word
of \(r-2\) gaps reaching a unit with cost \(d_0\le l-12\).
This depends only on \(y\bmod Q\). The Haar proportion of
bad units tends to zero. Indeed by INVERSE one can take a
rational \(q'\) strictly between q and \(\theta_*\); almost
every unit has a path of limiting frequency \(q'\). Its
first \(r-2\) gaps pass the test eventually.

For good y we complete one such prefix to an admissible
base word of length l. After the prefix let v be the unit
reached. Among \(1\le g\le6\) with \(2^g v\equiv1\bmod3\),
the three values of \((2^g v-1)/3\) run through all residues
modulo three, since multiplying \(2^g v\) by 4 adds 3
modulo nine. Choose g making this next residue
\((-1)^{l-d_0-g}\). This is well-defined because the three
g have the same parity. The remaining gap \(l-d_0-g\ge6\)
is legal as far as division by three, giving the required
congruence in (3). Its successor is made a unit by the
next modification, exactly as in §1. The decisions here,
including the test at v modulo nine, require at most r
digits of y.

For **any** unit y there is a base word of length \(l'\).
Choose the first \(r-2\) gaps at most six with unit
successors, and complete the last two with the same rule.
Now \(d_0\le6(r-2)\le l'-12\). This construction is also
the promised preliminary block at y with \(e_{-1}=0\).

For each auxiliary state Y there are exactly two e in E
with \(Y-e\in U\). Choose uniformly between the two.
Use normal duration l for both if both units are good,
and otherwise use \(l'\) for both. Select any fixed
compatible base word at each of these finite choices.
The fraction of slow residues is \(o(1)\) as \(r\to\infty\),
by translation invariance of Haar and the bad-unit bound.
Thus the first average in (8) divided by r tends to \(1/q\).
For large fixed r it lies strictly below \(1/p\).
Mix this rule with the always-slow rule with a constant
probability so that \(\bar l/r=1/p\) exactly. This retains
two positive choices at every residue.

From any given unit y, make the preliminary block and then
use this rule. The n-th subsequent block has uniformly
bounded duration and r ones. The harmless trailing zeros
change the clock through the last arrival by at most four.
Thus (8) proves (1) almost surely. This gives continuum
many paths, since the labels after the preliminary block
are recoverable from the infinite word by the parsing in
§2 and every single label sequence has probability zero.
Equivalently one can use the binary branching construction
in the next section for all p. For p zero choose successively
larger gaps among the infinitely many choices with unit
successors (two residue classes modulo six).

## 5. Passing to the endpoint with genuine concatenations

We include the uniformity needed when changing rules.
For a fixed rule let P be its transition operator and f any
continuous real function of the state with Haar mean zero.
Then
\[
             \sup_Y\left|N^{-1}\sum_{j<N}P^j f(Y)\right|\to0 .
\]
Otherwise the averaged transition laws starting from a
sequence of states would have a nonstationary weak limit,
impossible by telescoping, compactness, the Feller property
and uniqueness. The second moment of
\(N^{-1}\sum_{j<N}f(Y_j)\) tends to zero uniformly in the
start as well. Indeed in the square expansion, condition
on \(Y_i\) in each sum over \(j>i\); the resulting expected
cross term is bounded by \(\|f\|_\infty o(N-i)\) uniformly,
and the diagonal costs \(O(N)\) before division by \(N^2\).
The additional bounded choice martingale has the same
conclusion. In particular (8) holds in probability uniformly
over all starting states.

Choose a sequence \(p_k\uparrow\theta_*\) from below and use
the corresponding fixed rules in §4. For each k take a
sufficiently large deterministic number of complete blocks,
including the preliminary one. Starting at **any** unit,
there are at least two distinct complete strings of
\(N_k\) gaps, ending at units, each with cost divided by
\(N_k\) within \(1/k\) of \(1/p_k\). Here \(N_k\) is r times
the chosen block count, with r for that rule. This follows
from the uniform probability estimate just proved, since
each label prefix has exponentially small probability and
one may select an allowed terminal modification to ensure
a unit endpoint. The preliminary block recovers the first
random e, and the rest of the modified words recover all
random labels. To concatenate, end exactly at the last
one, omitting the final zero to four unused letters.
The resulting endpoint is a unit by §1, and the clock
adjustment is included in the indicated tolerance.

Use these strings in consecutive stages, taking a positive
finite number of repetitions of type k so that before
stage \(k+1\) the total number of gaps already written
is at least \(k N_{k+1}\). At completed strings the average
cost tends to \(a_*\) by averaging the displayed tolerances.
An unfinished type-k string has cost \(O(N_k)\), which is
negligible relative to the preceding total as k grows,
by the choice of repetition counts. Every sequence of
binary choices at the successive strings therefore gives
(1) at the endpoint. The strings at any branching differ
over the same fixed number of gaps, giving continuum many
distinct paths.

For a fixed \(0<p<\theta_*\) the uniform finite construction
also gives, for each \(\epsilon>0\), a fixed length N from
which **every** unit has a legal N-gap word with cost at most
\((1/p+\epsilon)N\). Concatenate at actual unit endpoints,
and use at most six steps per gap in a final incomplete
piece. This bounds the limsup in (2) by \(1/p+\epsilon\).
Let p increase to \(\theta_*\). Conversely, each n-gap word
with cost at most \(a n\), \(1<a<a_*\), fixes one cylinder
modulo \(3^n\). Their total Haar mass is at most
\(3^{-n}\binom{\lfloor an\rfloor}{n}\), exponentially small
since \(a H_2(1/a)<\log_2 3\). There must be units with
minimum cost above \(a n\) for all large n. Letting a increase
to \(a_*\) proves (2).

This establishes a worst-source inverse frequency, with the
endpoint itself available on actual trit inputs. In particular
the construction starts at any positive integer prime to three.
It concerns inverse paths and leaves the forward Collatz
conjecture open.
