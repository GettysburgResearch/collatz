# Fastest inverse clocks for positive-entropy stationary sources

**PROPOSED written theorem.** Use [TRITS](TRITS.md) and its stated
inputs. Put $g=\log_2 3$ and
$$
 G(D)=D\log_2 D-(D-1)\log_2(D-1),\qquad D\ge1,
$$
with $G(1)=0$. This is the maximum entropy in bits of a positive
integer with mean D, by comparison with the geometric law. Set
$$
 G(A_*)=g,\quad A_*=1.64179412\ldots,\qquad
 h_*=(A_*-1)G'(A_*)=0.86968927\ldots .
$$
Take the inverse gaps and address $X_0$ of TRITS with a stationary
ergodic law of finite mean A and **positive** entropy rate h per gap.
For a ternary unit y let $C_n(y)$ be the minimum total clock of
n inverse gaps from y with all landings units. Each gap b sends
$y\mapsto(2^b y-1)/3$. Write
$$
 B(h)=
 \begin{cases}
   1+h/(-\log_2(1-2^{h-g})), &0<h<h_*,\\
   A_*, &h\ge h_* .
 \end{cases}
$$
Then almost surely, for all nonconstant integral polynomials P
such that $y=P(X_0)$ is a unit,
$$
           \boxed{\displaystyle
    \liminf_{n\to\infty} C_n(y)/n\ \ge                   \min\{A,\max(g,B(h))\}.}                       \tag{1}
$$
All competing prefixes can be selected after seeing the entire
address. A separate conclusion holds for their empirical gap laws.
Every **ergodic** subsequential limit along prefixes of bounded
mean clock has either mean exactly A or entropy rate at least g.
Here the mean of the limit may be smaller than the limit of means.

At the original address the following exact statements result.
$$
 \begin{aligned}
    A\le g&\quad\Longrightarrow\quad C_n(X_0)/n\longrightarrow A,\\
    h\ge h_*&\quad\Longrightarrow\quad C_n(X_0)/n\longrightarrow
                                                      \min(A,A_*).
 \end{aligned}                                                     \tag{2}
$$
More generally the same limit holds when $A\le\max(g,B(h))$.
Indeed the sampled gap ray supplies the upper bound A. For
$A>A_*$ use the universal upper bound $A_*$ from
[PR 231, UNIVERSAL](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md).
For example the latter source gives the entropy-root optimum
$1/A_*=0.6090897679\ldots$ for Haar-almost every unit. Formula (2)
also gives it at many singularly distributed addresses. One can
take a two-symbol iid gap law on 1 and 3 of mean 2 and entropy
one bit. The predicted trit entropy rate one is strictly below
$g$ by ERGODIC. Singularity also follows directly since the
possible first n trits number at most $2^n$.

## 1. Typical input versus an arbitrary competing tape

Fix P and derivative valuation s as in TRITS. Read a second
inverse path of $n+s$ gaps, aligning it as in TRITS §3. Require
both clocks bounded by $Cn$ for some fixed C. Consider empirical
limits of the joint symbols and coefficients started from a
sampled input and arbitrary choices of these competing prefixes.
Every such limit is stationary with the specified ergodic
input marginal. We claim that almost surely **every** such limit
satisfies
$$
                          r\ge h .                                \tag{3}
$$
Here r is the conditional entropy of the pair at a cut in
TRITS §1.

For a detailed countability argument fix l and the discrete vector
of a current pair, the previous l pairs and the two coefficient
residues at precision l. Its law under uniform choice of date
has bounded first moments in the symbol coordinates, with a
bound depending on C and l. Use constant padding at the ends.
On this set of laws the entropy conditioned on the indicated
past and residues is continuous for coordinatewise probability
convergence, by the tail bound in TRITS §3. A limit with that
conditional entropy below $h-2\epsilon$ belongs to a basic
neighborhood specified by finitely many open rational intervals for
point probabilities, whose closure on the bounded-moment set has
conditional entropy below $h-\epsilon$. Such neighborhoods are
convex and countable. For each, count the different n-gap inputs
admitting a companion with empirical vector law in the neighborhood.
Choose one companion per input. Uniform sampling of these pairs
has the averaged empirical vector law still in the neighborhood.
The finite chain-rule estimate of TRITS §3 bounds the logarithm
of their number by $n(h-\epsilon)+O_{l,s,C}(\log n)$.
The conditional information and Borel–Cantelli argument of
TRITS §4 therefore excludes infinitely many such n almost surely.
Take countably many l, rational $\epsilon>0$, P, s and integer C,
then let l grow. This proves (3).

If the second empirical marginal is ergodic of mean $D\ne A$
and entropy $h_b<g$, every component has these fixed marginals.
By TRITS (3), its conditional entropy is at most
$(h+h_b-g)_+<h$. This contradicts (3) here, proving the assertion
about ergodic limits.

## 2. Controlling mixtures by the tangent to gap entropy

Write
$$
 \lambda=
 \begin{cases}
    -\log_2(1-2^{h-g}),& h<h_*,\\
    G'(A_*),& h\ge h_* .
 \end{cases}
$$
For all $D\ge1$,
$$
                 (h+G(D)-g)_+\le h+\lambda(D-B(h)).
                                                                    \tag{4}
$$
For $h\ge h_*$ the right side is the tangent to the untruncated
function at $A_*$ and is nonnegative at 1. Otherwise the right
side is $\lambda(D-1)$ and
$\sup_{D\ge1}(G(D)-\lambda(D-1))=-\log_2(1-2^{-\lambda})=g-h$,
by differentiation. In this case (4) at $A_*$ also gives
$B(h)\le A_*$.

On each ergodic component of a limit in (3), let D denote the
second mean. For $D\ne A$ formula (4) bounds r from above by
TRITS (3). For $D=A$, TRITS (2) gives $r\le h+(G(D)-g)_+$.
When $D\ge A_*$ use (4) again. When $D<A_*$ use $r\le h$.
Thus in all cases
$$
                r\le h+\lambda(D-\min(A,B(h))).
$$
Integrate and apply (3). The mean of the second tape in the limit
is at least $\min(A,B(h))$. This mean does not exceed the liminf
of the corresponding finite clocks per gap by truncation, also
when the first s discarded gaps are restored. Hence we have the
$B(h)$ part of (1).

## 3. A record argument for arbitrarily small positive entropy

It remains to prove the lower bound $\min(A,g)$. The positive
part in (4) can lose too much for small h. We will retain dates
belonging to runs between successive clock records and control
the entropy of long runs separately. Compare the use of ladder
blocks in [PR 231, STRICT_PRESSURE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/STRICT_PRESSURE.md).
Here fast suffixes allow a simple bound uniform in the root.

Fix $1<d<\min(A,g)$, and abbreviate $c_i=b_{s+i}$. Write
$R_t=\sum_{i<t}c_i-dt$, starting at $R_0=0$. A cut $t>0$ is a
record when $R_t$ is strictly smaller than every earlier score.
Include the cut 0. We prove that for any $\eta>0$, almost surely
there are only finitely many n admitting a choice such that
$$
                    n\text{ is a record},\qquad R_n\le-\eta n
                                                                    \tag{5}
$$
with the same bounds on the total clocks. This suffices. If a
competitor at length $n+s$ achieved clock at most $(d-2\eta)(n+s)$,
the aligned score at n would be at most $-\eta n$ for large n.
Stop instead at the first minimum on $[0,n]$, a record of date
$t\ge \eta n/(d-1)$, since every gap costs at least one.
The truncated prefixes meet (5) at t with a constant total bound.
Use the almost-sure law of large numbers for the input and a
countable choice of d and $\eta$.

**Few choices on a completed run.** For the L gaps between
successive records, every nonempty suffix of length j has clock
below $dj$. The total K is in $[dL-(d-1),dL)$ since the final
step decreases the score by at most $d-1$. In particular there
is at most one choice of integer K. Write the gaps as
$u_1,\ldots,u_L$, with $K_i=\sum_{j\le i}u_j$. At any fixed
starting trit residue y of precision L, legality implies
$$
           D=\sum_{i=1}^L3^{i-1}2^{K-K_i}\equiv 2^K y\pmod{3^L},
       \qquad 0<D\le \frac{3^{L-1}}{1-2^d/3}.
                                                                    \tag{6}
$$
The bound sums the geometric majorant from the suffix clocks.
At fixed K, D determines the gap word by extracting successive
dyadic valuations, starting at the term of lowest exponent
and subtracting its known odd coefficient times that power.
Thus there are at most $C_d$ possible words on a completed run,
uniformly in L and in y. In counting a run beginning at t, its
starting residue is known from previous symbols, the discarded
s gaps, and the input through $t+L$, by (4) of TRITS. Here
$t+L>s$ suffices by Taylor expansion. We will only apply (6)
to runs longer than a fixed $M>s$.

**Counting records and long runs.** Suppose (5) is possible
on families of n-gap inputs of size at least $2^{n(h-o(1))}$
for a subsequence of lengths, with the input cylinder frequency
tests increasing to the given law and tolerances decreasing to
zero. Choose one competitor for each, sample uniformly and take a
stationary limit at uniform dates as in TRITS §3, retaining also
the binary tape of record cuts. There are at least
$\eta n/(d-1)$ records after 0, by the bound on each decrease.
In the limit the probability of a record is therefore positive.

At each n designate a date short if it lies in a half-open run
between consecutive records at distance at most M. All other
dates lie in complete long runs by (5). Reveal the starts and
ends of the long runs, at cost $o_M(1)n+o_n(n)$ bits, since
there are at most $n/M$ of each. Also reveal the first s second
gaps at cost $O_s(\log n)$. Use the chain rule over short dates
singly and long runs as blocks in chronological order.

* At a short date bound the cost by conditioning on the previous
  l pairs and the current two coefficient residues through l
  trits, as in TRITS §3. Keep knowledge that this date is short.
* On a long run first read the input gaps. Bound each by conditioning
  only on the previous l input gaps and the date being long.
  Then read the entire second word of the run at cost at most
  $\log C_d$ by (6), since the starting residue is now known.

Average over dates of each type, forgetting the specific date
and mask except for that type. By concavity the cost only increases.
At fixed $M,l$, pass to the stationary limit, using the same
boundary and entropy tail bounds as in TRITS §3. The short event
$S_M$ is read in a fixed window of the record tape. With $p_M$
its limiting probability the inequality becomes
$$
 \begin{aligned}
 h\le{}& p_M H(W_0\mid W_{[-l,0)},[U_0]_l,[V_0]_l, S_M)\\
       &+(1-p_M) H(a_0\mid a_{[-l,0)}, S_M^c)
          +o_M(1)+(\log C_d)/M .
 \end{aligned}                                                     \tag{7}
$$
Conditioning on an event denotes use of its normalized restriction,
with zero weighted term for a null event.

**The components with records.** Let M grow first. Up to null sets
$S_M$ increases to the invariant event S of belonging to a component
with positive record probability. On such a component there are
records arbitrarily far in both directions. On the other components
there are none. Thus $p=\Pr(S)>0$. The conditional entropies at
fixed l pass to these restrictions by truncation. The marginal
input has the given ergodic law on every component. On components
in S, every record has negative score increment from every earlier
cut, by passage of the finite tests to the limit. Evaluate the
ergodic theorem along future records to get $D\le d<A$ there.
Hence (3) of TRITS bounds r on each of them by
$$
                       (h+G(d)-g)_+< h .
$$
The limiting coefficient and symbol law restricted to S is
stationary, and its ergodic decomposition after forgetting the
marks obeys this same bound. Letting l grow in (7) now gives
$h\le p(h+G(d)-g)_++(1-p)h<h$, a contradiction.

Consequently some finite list of input tests and fixed positive
tolerance gives a bound $2^{n(h-\epsilon)}$ for the families
in (5) for some $\epsilon>0$ and all sufficiently large n.
Otherwise exhaust the tests to construct the violating subsequence.
As in TRITS §4 the conditional mass test and Borel–Cantelli give
the almost-sure assertion. This completes (1).

## 4. Scope

A non-ergodic limit of competing prefixes can have very different
clock costs on different components. We do not conclude the full
$A_*$ bound in the remaining range $h<h_*$ and
$A>\max(g,B(h))$. All source assertions above concern stationary
positive-entropy laws. They do not determine the fastest inverse
path at a specified positive integer and do not eliminate any
individual trajectory solely on the basis of its empirical law.

[InverseCut.lean](InverseCut.lean) checks finite parts of TRITS and
(6). The theorems cover slope cancellation after the first unequal
trit, recovery from the length, clock and numerator, uniqueness of
the record clock for rational d, and recovery of the word from the
root residue and the cell index of its numerator. The geometric
majorant, entropy estimates and limiting arguments are written
proofs.
