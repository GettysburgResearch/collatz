# Excluding partial copies by matching two real heights

**PROPOSED written theorem.** Let the ordinary binary digits of
$x\in\mathbb Z_2$ from low to high have any stationary ergodic
law of positive entropy. For any finite list of nonconstant
integral polynomials write
$$
  Tz=(3^e z+e)/2,\qquad Rz=(z-e)/2,\qquad e=z\bmod2,\qquad
  s_i=v_2(P_i'(x)),\qquad Y_{i,t}=T^{t+s_i}P_i(x).
$$
Almost surely the $s_i$ are finite. Group i and j precisely when
$Y_{i,t}=Y_{j,t}$ for some $t\ge0$. Then the joint empirical
word frequencies of the input and the aligned output parities
**converge** to the original input law times independent fair
iid tapes, one per group, with identical tapes within each group.
In particular each pair either agrees from some date on or
disagrees at asymptotic frequency $1/2$.

This completes the ordinary-digit classification of
[TWINS](../directions/TWINS.md) using [MEETINGS](MEETINGS.md).
The remaining case in those arguments was a pair with proportional
derivatives, no actual meeting and positive but nonunit copy weight.

Here is the more general result proved below. Allow either the
ordinary digits or the **shortcut parities** of x as stationary
ergodic input of positive entropy. For a pair with proportional
derivatives, almost surely on no actual meeting the following holds
for every subsequential limit of the aligned empirical word laws.
If almost every ergodic component of **each output marginal** has
mean below $\alpha=1/\log_2 3$, then the limit gives zero mass
to equality of the two entire future output tapes.
The conclusion therefore holds for two fair marginals,
and by TWINS also for arbitrary such pairs when the shortcut
input law has mean below $\alpha$. We need no rate of convergence
of frequencies and no conditional independence between past and
future input blocks.

The proof uses the real carry inside the integer relation
between two trajectories. At a date of very close alignment,
that relation fixes a number of binary digits of the real carry.
We find which earlier interval supplies those digits by comparing
the two real height functions $t-(\log_2 3)Q_i(t)$.
These intervals can be chosen disjoint. Summing a fixed number
of independent samples lets us use the full bit cost of one carry
even if the input entropy is very small.
The result concerns random 2-adic inputs. In particular the
ordinary digits of a positive integer are eventually zero and do
not meet the positive entropy hypothesis.

## 1. Two kinds of agreement

Write $S=R$ or T for the input map, $e_t=S^t x\bmod2$ for
the input symbols and $f_{i,t}=Y_{i,t}\bmod2$ for output symbols.
Set
$$
 Q_i(t)=\sum_{0\le u<t} f_{i,u},\quad
 D_t=Q_2(t)-Q_1(t),\qquad
 \gamma=\log_2 3,\quad h_i(t)=t-\gamma Q_i(t).
$$
For each word I of length l on output i let $C_{i,I}$ be the
integer numerator in $2^l T^l y=3^q y+C_{i,I}$ with q its
grade (number of ones). We identify I with its interval of dates.
It is nonnegative and, for contiguous intervals I,J with I first,
$$
              C_{i,IJ}=3^{q_J} C_{i,I}+2^{|I|} C_{i,J}.
$$

Fix two indices with proportional derivatives. As in MEETINGS §1,
localize on an initial input cylinder with fixed $s_i$ and first
$s_i$ output branches before alignment. These cover almost surely.
Write $g_i$ for the corresponding initial grades. On this cylinder
$$
         A Y_{1,0}-B Y_{2,0}=C,\qquad
         V_i(x)=3^{g_i} P_i'(x)/2^{s_i}
$$
for fixed integers with $AB\ne0$, with $V_i$ 2-adic units and
$V_2/V_1=A/B$. We may take A,B odd: divide out their common
two-power, which divides C as well by the state relation.
These formulas use only that polynomials with proportional
derivatives differ by a rational affine change of values.

At a date with $D_t\ge0$ put $u_t=A3^{D_t}$. The integer
$$
 \begin{aligned}
   E_t &= u_tY_{1,t}-B Y_{2,t}\\
       &= 2^{-t}\big(3^{Q_2(t)}C + u_t C_{1,[0,t)}
                                      -B C_{2,[0,t)}\big)             \tag{1}
 \end{aligned}
$$
is dyadic by the second line and integral at two by the first.
Swap indices when necessary, using $B,A,-C$ in place of
$A,B,C$.

Suppose an empirical limit gives positive mass to equality
of the entire future tapes. For every fixed M, along the
same subsequence there must be a positive proportion of dates
with **both**
$$
        Y_{1,t}\equiv Y_{2,t},\qquad
        A3^{D_t}\equiv B \pmod {2^M},                               \tag{2}
$$
with a common lower proportion independent of M.
Indeed take a further limit including the affine records of
TWINS §5. There the two output states are affine functions
of the input state with slopes whose ratio is
$(A/B)3^{D_t}$ in the finite precision approximations.
For the T input the common input-grade factor cancels.
Equality of future tapes gives equality of states by the
parity bijection. The conditional nonatomicity in TWINS §1,
using its entropy equality verified in §5, forces equal slopes
on that event. Pass back using the finite residue tests.
This is the only part of the proof requiring the limiting affine
records. In either orientation (2) implies $2^M\mid E_t$.

## 2. Real heights and the choice of dates

Set
$$
 H_i(t)=\big(3^{Q_i(t)}+C_{i,[0,t)}\big)/2^t
            \le\sum_{s=0}^{t} 2^{h_i(s)-h_i(t)} .
$$
These are ordinary real numbers. Suppose along a subsequence
of lengths N that the output marginal converges and almost
every one of its ergodic components has mean below $\alpha$.
For each $\delta>0$, for some $c>0$ and $L_0<\infty$,
outside at most $\delta N$ dates t one has
$$
      h_i(t)-h_i(t-l)\ge c l\qquad(L_0\le l\le t) .                \tag{3}
$$
The constants apply eventually along the subsequence.

To see this, otherwise take $c\downarrow0$, $L_0\uparrow\infty$
and a further subsequence with at least $\delta N$ exceptions.
Take the rightmost exceptional t, keep a witnessing interval
$[t-l,t)$ and remove from consideration the endpoints in
$(t-l,t]$. Continue to the left. The disjoint intervals cover
at least $\delta N$ dates in total. Their empirical measures,
normalized by N, have a further stationary limit dominated by
the marginal law and of mass at least $\delta$. Stationarity
follows from the vanishing proportion of endpoints. Its mean
height increment is nonpositive by the witnesses. This is
impossible: the long-run average of the bounded increment
$1-\gamma f$ is strictly positive almost everywhere for the
marginal law and hence for the dominated measure. Integrate
that average under the stationary measure.

In particular $H_i$ is bounded outside any prescribed small
fraction of dates, by summing the geometric bound from (3)
and using the trivial estimate for shorter suffixes.
Also
$$
                  \log_2^+ H_i(N)=o(N).                            \tag{4}
$$
Indeed if some $h_i(s)-h_i(N)$ were at least a fixed positive
multiple of N, just the single interval $[s,N)$ would give
the preceding contradiction. Apply the sum bound for $H_i(N)$.

Fix a rational $w>0$ strictly below the copy mass. For each M
we may therefore impose the following tests at arbitrarily
large lengths N, with the constants other than M fixed.

* At least $wN$ dates $0\le t<N$ satisfy (2).
* For both outputs together at most $wN/16$ dates fail (3).
  Use the same fixed rational $0<c<1$ and integer $L_0$.
* Put $g=\lceil 2/c\rceil$ and $\eta=w/(100g)$. At most
  $\eta N$ dates have either $H_i(t)>K$, for a fixed integer K.
  Call the other dates good. Require also
  $\max_i\log_2^+ H_i(N)\le N/M$.

Here the third test may use the conclusion of (3) again with a
new, much smaller c to obtain K. The g used below stays fixed
from the second test.

## 3. Families and disjoint intervals

If the proposed exclusion fails outside a null set, we obtain
families of distinct input words of length N tending to infinity,
with $M\to\infty$, $M=o(N)$, all satisfying the tests in §2 and
$$
               \log_2|\mathcal A_N|=hN+o(N)                       \tag{5}
$$
where $h>0$ is the input entropy rate. Each word has a
nonmeeting witness and input empirical word frequencies tend
uniformly to the input law.

For detail, take the fixed constants and initial cylinder
by countable localization as in MEETINGS §1. For each M require
also input empirical accuracy $1/M$ through word lengths M and
prefix probabilities at most $2^{-(h-1/M)N}$. These tests hold
eventually almost surely by ergodicity and the entropy theorem.
The limsup in N of the required events, including nonmeeting,
has positive probability for each M, since the paths under
consideration pass all of them along their chosen subsequences.
For arbitrarily large N the event probability is therefore at
least $N^{-2}$, by summability. Choose one such N per M with
$N\ge M^2$ and project to the input prefixes, retaining a
witness for each. This gives the lower bound in (5). The upper
bound is the elementary word count of MEETINGS §1.
The same argument works with shortcut input symbols because
they identify binary cylinders of the same length.

On each witness keep an orientation with $D_t\ge0$ for at least
$wN/2$ dates in (2), interchanging the indices if necessary.
Keep only dates satisfying (3), good, and at least $L_0$.
There are at least $wN/4$ such dates for large N.
On them $u_t\ne B$ for large M. Indeed if $u_t=B$ then
$0\ne E_t=B(Y_{1,t}-Y_{2,t})$ by nonmeeting, while
$|E_t|=O_K(1)$ by (1) and $2^M\mid E_t$. Thus
$$
     |A3^{D_t}-B|\ge2^M,\qquad
     h_1(t)-h_2(t)=\gamma D_t\ge M-O(1).                          \tag{6}
$$

Select dates in increasing order greedily with spacing at least
$gM$, keeping at least $wN/(4gM)$ of them. Their $h_2(t)$
are positive and increase by at least $2M$, by (3).
For each t we want two good earlier dates $a,b$ such that,
writing $d_z=h_1(z)-h_2(t)$,
$$
  0\le d_a\le M/8+1,\qquad M/2\le d_b\le5M/8+1.                    \tag{7}
$$
Take first crossings by $h_1$ of the levels $h_2(t)+j$
for integer j in $[0,M/8]$ and $[M/2,5M/8]$, respectively.
By (6), positivity and the upper step bound one, these occur
before t in strictly increasing order with (7). Each list
contains at least $M/10$ dates for large M. Across different t
all lists are disjoint and ordered. Discard those t for which
either list has no good date. This loses at most
$10\eta N/M$ dates. On the rest choose one good a and one
good b. The intervals $[a,b]$ are disjoint.

Finally we want no retained t in **any** retained $[a,b]$.
Color from the latest t to the earliest with two colors.
Each t lies in at most one interval, necessarily of a later
date, so avoid its color if there is one. Keep a larger color.
There remain at least
$$
                 \kappa N/M,\qquad \kappa=w/(16g)                 \tag{8}
$$
triples with $a<b<t$ and at most $O(N/M)$ of them.

Freeze the orientation and the marked dates $a,b,t$ with
their types. The lists in each type have the same order
so no additional pairing data are needed. Use as cuts all
these dates together with 0,N. Freeze both output grades on
each successive cut interval. Keep a largest class. This
costs $o(N)$ bits, by the binomial bound on subsets of size
$O(N/M)$ and the concavity bound on the sum of logarithms
of one plus the interval lengths. In particular (5) remains
valid, and $Q_i$ and $h_i$ are fixed at all cuts.
Each marked $[a,b)$ is a single cut interval.

## 4. Saving bits on each matched interval

Take r independent uniform samples from the frozen class,
r fixed. We bound the entropy of the sum of their $Y_{1,0}$
modulo $2^N$. Write
$$
                 X_I=\sum_{\rm samples} C_{1,I}.
$$
All the $X_I$ on cut intervals specify the sum modulo $2^N$.
Indeed the formula on consecutive words gives their combination
into the aggregate carry on $[0,N)$, and $3^{Q_1(N)}$ is a unit.
For each cut interval $I=[p,z)$ one has
$$
           0\le C_{1,I}\le 2^{z-p} H_1(z).
$$
It therefore suffices to give $|I|+O_{r,K}(1)$ bits per interval,
plus $O(N/M)$ more for the very last one.

Proceed backwards. On a marked interval $I=[a,b)$ of length L,
the later aggregate carries already specify $X_{[b,t)}$.
Expand (1), using the consecutive-word formula twice:
$$
 \begin{aligned}
 E_t={}&A\,2^{d_b-L} C_{1,[a,b)}
           +u_t 2^{b-t} C_{1,[b,t)}\\
       &+ A\,2^{d_a}\frac{C_{1,[0,a)}}{2^a}
                 +2^{-t}\big(3^{Q_2(t)} C-B C_{2,[0,t)}\big).
 \end{aligned}                                                     \tag{9}
$$
Here $2^{d_z}=2^{z-t}3^{Q_2(t)-Q_1(z)}$ as a real number.
The last line is $O_K(2^{M/8})$ by (7) and goodness of a,t.
Sum (9) and use $2^M\mid E_t$ on every sample. With Z the
known second term after summing, we have
$$
 \operatorname{dist}\!\left(A2^{d_b-L}X_I+Z,\ 2^M\mathbb Z\right)
                           \le O_{r,K}(2^{M/8}) .                  \tag{10}
$$
Throughout the whole range $0\le X_I\le rK2^L$, the expression
on the left inside the distance varies by at most
$O_{r,K}(2^{5M/8})$. Thus at most one multiple of $2^M$ can
serve in (10) for large M. The number of possible integers
$X_I$ is at most
$$
                1+O_{r,K}(2^{L-3M/8}),
$$
since $d_b\ge M/2$. Also $L\ge d_b-d_a\ge3M/8-1$ by the
upper step bound. We can encode this interval with at most
$L-M/4$ bits for large M, uniformly over all later values.

The implied constants can depend on the fixed initial cylinder
and polynomials. By (8) and the bound on the number of cuts,
for each fixed r we have shown
$$
      H\!\left(\sum_{\rm samples} Y_{1,0}\bmod2^N\right)
                        \le (1-\kappa/4)N+o_r(N).                 \tag{11}
$$
In this counting argument the real uncertainty from the first
a dates need only be bounded. Its bits were never supplied.

## 5. A scalar sum needs almost the full length

For any $\epsilon>0$ there is a fixed r such that on any
of the classes of (5), for all large N,
$$
        H\!\left(\sum_{\rm samples} Y_{1,0}\bmod2^N\right)
                         \ge (1-\epsilon)N .                       \tag{12}
$$
We include the scalar form of the argument in MEETINGS §§4–5
to specify the role of the shortcut input option.

Draw a uniform word in the class. For each $\delta>0$ take b
fixed and large so that, except with probability at most $\delta$
over a uniform date t and the prefix before t, no conditional
atom of the next b input symbols exceeds $1-h/2$.
This is MEETINGS §4, using only (5) and empirical input
typicality. Take m fixed much larger than b. On conditioning
the r samples on their respective input prefixes before t, all
the low t bits of the sum are known for t sufficiently large.
For either input coding, the next m input symbols of one sample
specify the next m ordinary bits by a permutation preserving
the partition by b-bit prefixes, because both codings identify
the same binary cylinders at every depth. On each such
prefix, the same is true of the next m ordinary bits of
$Y_{1,0}$ by the unit derivative and Taylor expansion in
MEETINGS §1. In particular the conditional input atom bound
just described carries over to the b low bits of that m-bit
output block. The m-bit sum block is a sum of conditionally
independent blocks and a known offset, modulo $2^m$.

A character of $\mathbb Z/2^m$ nontrivial on $2^b\mathbb Z/2^m$
separates any two elements with distinct residues modulo $2^b$.
Under the atom bound, two independent draws have these distinct
residues with probability at least $h/2$. By the squared modulus
identity and the minimum distance between distinct $2^m$-th
roots, the modulus of its expectation is at most
$1-c_{m,h}$ for some $c_{m,h}>0$. Except with probability
$2\delta+o(1)$ at least half the r samples obey the bound by
Markov's inequality. Thus every conditional atom of the sum
block is at most
$$
                      2^{b-m}+(1-c_{m,h})^{r/2}
$$
on these good realizations by Fourier inversion. Take r large
enough that the entropy there is at least $m-b-1$.
Conditioning on the sampled prefixes gives at most the
entropy conditional on the low t bits of the sum. Sum this
last block entropy over the sliding positions: the chain
rule bounds the result by m times the full entropy.
This proves (12) by choosing $\delta$ small then $m/b$ large,
with fixed boundary losses harmless.

Now (12) for $\epsilon<\kappa/4$ contradicts (11). This proves
the general exclusion theorem. For ordinary digit inputs all
marginals are fair by TWINS, and nonproportional derivatives
are already separated by MEETINGS §7. In any mixture of
partitions from TWINS, each actual meeting forces a shared
part, and no other pair can share a part with positive
probability. Thus the partition is fixed on each sample and
the asserted full convergence follows.

## Verification scope

[ClockMatch.lean](ClockMatch.lean) proves (9) with denominators
cleared and the real lattice estimate underlying (10). It also
proves uniqueness given the carry sum modulo a shorter positive
integer when that modulus exceeds the uncertainty width.
[check_clock_match.py](check_clock_match.py) checks the identity
on 655 clock matches from the pairs $x,x+1$ in both orientations,
and recovers 9000 simulated aggregate sums from shorter residues
under the bounds in (10). These are finite checks. The statistical
and asymptotic arguments are written proofs.
