# Cancellation when the distance to the last digit is logarithmic in the bit length

**Proposed written theorem.** Suppose $x_i\ge S$ for $0\le i<N$,
where the $x_i$ are consecutive positive odd states with
$2^{a_i}x_{i+1}=3x_i+1,\ a_i\ge1$. Fix $\eta>0$, assume
$N\ge S^\eta$, and let $S\to\infty$. Write
$$
 u_i=\{\log_2 x_i\},\quad y_i=2^{u_i},\quad
 D(v)=\sup_{I\subset[0,1)}
 \left|\frac1N\sum_{i<N}\mathbf1_I(u_i)e(v y_i)\right|,
 \qquad e(t)=\exp(2\pi\mathrm i t).
$$
Here I runs over half-open intervals. Use natural logs elsewhere.
For every fixed $\kappa>0$,
$$
 \boxed{\qquad D(v)=o(1)\quad\text{uniformly when}\quad
        |v|\to\infty,\qquad |v|\le S/(\log S)^\kappa .\qquad}       \tag{1}
$$
There is no ceiling on the states, and the conclusion needs no
assumption on their distinctness. For shortcut steps the analogous
claim holds in base three. It applies also to imperfect rotations
with small errors of bounded total variation in the precise sense
of §1.

Put $L=\log S$, $P=\log L$, $k=\log(S/|v|)$. The estimate in
[PR 232, ROTATION](https://github.com/GettysburgResearch/collatz/blob/1742008949a3d95931668dbc2440e98fc5ea1198/research/pointwise-20261212/rotation/ROTATION.md)
has a term $\exp(-c k/\log(2L/k))$, which can stay bounded
away from zero for $k=O(P)$. We will obtain, for every fixed
$A>0$, eventually
$$
            D(v)\le \exp(-A k/P)
           \quad\text{for}\quad P^4\le k\le L/2 .                 \tag{2}
$$
Here and below "eventually" can depend on the fixed parameters.
For $k$ between $\kappa P$ and $P^4$ we will deduce (1) from
(2). The proof uses [Quantitative counting](QUANTITATIVE.md).
In particular it is conditional on the validity of the written
argument there. The cost of the constants rising with the number
of terms is paid by fixing a group size before taking L large.

## 1. Rotation and the one-frequency estimate

The proof only needs
$$
 u_{i+1}=u_i+\alpha+\epsilon_i\pmod1,\qquad
       |\epsilon_i|\le C/S,\qquad y_i=b^{u_i},                     \tag{3}
$$
for fixed $b>1$ and $\|h\alpha\|\ge c |h|^{-B}$ when
$h\in\mathbb Z\setminus\{0\}$, with $B\ge1$. We use the counting
theorem with $\beta=(\alpha\log b,-\log b)$. On the odd clock
$(b,\alpha)=(2,\log_2 3)$ and the error is
$\log_2(1+1/(3x_i))$. On the shortcut clock they are
$(3,-\log_3 2)$ and the error is zero on even steps, with the
logarithm in base three on odd steps. The only variation bound
needed is $\sum_{0\le h<H}|\epsilon_{i+h}|\le CH/S$ for available
steps.

We recall three consequences of the elementary rotation argument
in ROTATION. First the angular interval discrepancy is $O(S^{-a})$
for some $a>0$. Indeed take blocks of length
$M=\lfloor S^{\min(\eta,1)/2}\rfloor$ and use a reduced
Dirichlet approximation with denominator $q\le\sqrt M$ and
$\|q\alpha\|\le 2/\sqrt M$. Then $q\gg M^{1/(2B)}$. Each
consecutive group of q angles differs from a translated
q-grid, after permutation, by $O(1/\sqrt M+M/S)$ on the circle.
The incomplete groups and last block cost $O(q/M+M/N)$.
Integration by parts then gives
$$
          D(v)\ll |v|^{-1}+|v|S^{-a}\qquad(|v|\ge1).              \tag{4}
$$

Second, there exist fixed $C_1,\lambda>0$ such that the
following implication holds when $k$ is sufficiently large,
$k\le\lambda L$, $d\ge1$, $d/k$ sufficiently small and
$D(v)\ge e^{-d}$. One can find a frequency with parameters
$k',d'$ satisfying
$$
  D(v')\ge e^{-d'},\qquad
  2k-C_1 d\le k'\le (B+2)k,\qquad d'\le 2d+C_1.                  \tag{5}
$$
For detail take $J=\lceil\exp(C_2d)\rceil$,
$Q=\lfloor e^k/J^3\rfloor$ for sufficiently large fixed $C_2$,
and a shift $s\le Q$ with $c Q^{-B}\le \|s\alpha\|\le 2/Q$.
Square the average over the J translates by multiples of s
using Cauchy. The diagonal costs $1/J$. Each lag $hs$ with
$1\le h<J$ changes the angle by $h\zeta+O(JQ/S)$ modulo one,
where $\zeta=s\alpha-\operatorname{nint}(s\alpha)$.
Away from the wrap and interval endpoints the correlation
therefore has frequency $v'=v(b^{h\zeta}-1)$ on the intersection
of two intervals. The total error including edges of the time
list is
$$
 O(JQ/N+J/Q+JQ/S+S^{-a}+|v|JQ/S).
$$
This is less than $e^{-2d}/4$ after increasing $C_2$ and
restricting $d/k,\lambda$. Here the constant multiplying the
largest correlation in the squared bound can be taken at most
two by zero extension. Thus some correlation gives (5) by
$c' Q^{-B}\le |b^{h\zeta}-1|\le C' J/Q$.

Third, for fixed $0<\lambda_0<1/2$ we have
$$
             D(v)\le \exp(-c_{\lambda_0} L)
           \quad (\lambda_0 L\le k\le L/2).                        \tag{6}
$$
More generally this holds up to $k\le(1-b_0)L$ for any fixed
$0<b_0<1$. One way to see this is to use the same correlations
with $Q=\lfloor S^\xi\rfloor$, $J=\lfloor S^{\xi/4}\rfloor$,
where $\xi$ is sufficiently small compared to
$\eta,\lambda_0,a/B,b_0$. All errors are power saving.
Every step reduces $\log |v|$ by between $\xi L/2$ and
$2B\xi L$. Stop below $aL/2$, reducing a if necessary so
$a<b_0$. Use (4) there. Only a bounded number of square roots
is needed.

## 2. Simultaneous translation on the full available scale

Here is a way to avoid requiring an exceedingly accurate phase
at each individual translation. Suppose we have m tests
$z_j\in[V,2V)$ with $D(z_j)\ge e^{-d}$, where $V=S e^{-k}$,
$k\le\lambda L$, $k\to\infty$, $d=o(k)$, and $\log m=O(k)$.
Tests may be repeated. Take $H=\lfloor e^k\rfloor$ and a
relative width $w=e^{-k+u}$ with $0\le u\le k/4$.
Form all $2mH$ triples $(j,h,p)$ for $0\le h<H$, $p=0,1$,
with associated frequencies
$$
             z(j,h,p)= z_j b^{\{h\alpha\}-p} .
$$
Divide $[V/b,2bV]$ into intervals of length at most $Vw$,
using $O(1/w)$ intervals. Within each interval split the triples
in any order into lists of at most $\lceil mHw\rceil$ elements,
filling each list before starting the next. These will be called
packets. There are $O(1/w)$ packets and at most $O(m^2 H^2w)$
ordered pairs in common packets, since $Hw\gg1$. A pair below
means an ordered pair of triples in the same packet. With $z,z'$ the frequencies
attached to them, we claim
$$
            \sum_{\text{pairs}} D(z-z')
              \gg \frac{e^{-2d} m^2 H^2 w}{(1+k)^6}.               \tag{7}
$$
We can use $D(0)=1$.

Choose a witnessing interval $I_j$ and complex scalar of modulus
one for each test so its average has real part at least
$e^{-d}/2$. Average all tests and all H translations, losing
$O(H/N)$ at the ends. For each translation put
$E_{i,h}=\sum_{i\le t<i+h}\epsilon_t$ with missing errors
taken zero. Replace the cutoff at $i+h$ by the sum of the two
indicators
$$
                u_i\in I_j-\{h\alpha\}+p,\qquad p=0,1 .
$$
Off an exceptional set this records the correct wrap and the
exact phase is $e(z(j,h,p)y_i b^{E_{i,h}})$. The total cost
of the exceptions in the normalized average is
$O(H/S+S^{-a}+H/N)$ by (3) and the discrepancy estimate,
including angles near the wrap. On one frequency interval
with center Z replace the residual factor by
$$
                    e\big(Z y_i(b^{E_{i,h}}-1)\big).
$$
The error is $O(VwH/S)=O(w)$ after normalization. All these
errors are $o(e^{-d})$. **The residual factor is retained.**
For each i it has modulus one and total variation $O(VH/S)=O(1)$
as a sequence in h.

In the sum on one packet, remove this common
factor by partial summation in h. The absolute value is bounded
by a constant times a maximum over prefixes in h of the
remaining sum. The two angular endpoint tests are themselves
prefix restrictions in two other orders of the triples,
sorting by lower endpoint and by reversed upper endpoint.
Thus one needs only the maximum of a three-dimensional
rectangular prefix sum of scalar multiples of $e(z y_i)$.

For clarity, pad the ranks in each order to the next power
of two. Each prefix splits into at most $O(1+k)$ dyadic
intervals. Each rectangle thus splits into $O((1+k)^3)$
dyadic boxes, using $\log(mH)=O(k)$. Cauchy bounds the
squared maximum by $O((1+k)^3)$ times the sum of squares over
**all** dyadic boxes. Average in i and expand. Any pair occurs
in at most $O((1+k)^3)$ boxes because at each choice of three
levels a triple is in a unique box. Each pair average is
bounded in modulus by $D(z-z')$. Finally Cauchy across the
$O(1/w)$ packets and in i, with normalization
$mH$, gives (7). The use of maximal partial sums here allows
$H$ as large as the reciprocal normalized frequency.

## 3. A fixed number of squarings at bounded total cost

Fix an integer $R\ge2$. We prove the following implication with
an **absolute cost 100**, independent of R. There exists $C_R$
such that if
$$
 P^4\le k_0\le L/P^{C_R},\qquad
           k_0/P\le d_0\le k_0/\sqrt P,\qquad D(v_0)\ge e^{-d_0},
 \qquad |v_0|=S e^{-k_0},
$$
then we can pass to a single new frequency with gap K and
$D\ge e^{-d_*}$, $d_*\ge1$. It satisfies $K\le L/2$ and
one of
$$
 \begin{array}{ll}
  K\ge1.7 k_0,\quad &K/d_*\ge k_0/d_0,\\
  K\ge1.7^R k_0,\quad &K/d_*\ge k_0/d_0-100 .
 \end{array}                                                       \tag{8}
$$
Constants may depend on the fixed rotation data $(b,\alpha,C,\eta)$. All assertions here hold for L sufficiently large depending
on the fixed R. We may take $v_0>0$ by reflection.

### 3.1. The records

We construct up to R successive families of tests. At stage j
we use a common interval $[V_j,2V_j)$, $V_j=S e^{-k_j}$.
Each test has $D\ge e^{-d_j}$. Start with the singleton at
$j=0$. We continue to the next stage only when
$$
          1.8 k_j\le k_{j+1}\le 3 k_j,\qquad
          d_{j+1}=2d_j+P^2.                                       \tag{9}
$$
In particular $d_j=2^j(d_0+O(P^2))$, with $P^2/d_0\le1/P$.
In the estimates of negligible losses **at the end of the
group** we will use the sharper form
$(k_0/d_0)(P^2/d_0)\le1$. For $1\le j\le R$ we keep
$m_j=\lceil e^{4d_j}\rceil$ tests. We have
$d_j=o_R(k_j)$ and $\log k_j=O_R(P)$.

A test is represented by an ordered list of $2^j$ signed leaves
whose sum is the positive test frequency, each leaf of the form
$$
                    \pm v_0 b^{a\alpha-c},\qquad a,c\in\mathbb Z .
$$
Every translation adds the same pair
$(h,\lfloor h\alpha\rfloor+p)$ to all the exponents of its
list. A new list concatenates two such lists with the second
subtracted, changing the overall sign if necessary. Thus all
$|a\alpha-c|\le R$. Use
$T=\lceil\exp(C'_R k_0)\rceil$ with $C'_R$ sufficiently large
to bound all integer exponents, including differences of shifts,
by (9). Within a family retain at most one list per equivalence
class under **common addition of an integer pair to all
exponents** and reversal of all signs. No permutation is allowed.

Take $W=P^2$ and increasing fixed exponents $a_j\ge1$ to be
specified inductively. The absolute sum on every nonempty
sublist, divided by $v_0$, is at least
$$
                         \tau_j=T^{-W^{a_j}} .
$$
The singleton starts with this property. At each step take
$a_{j+1}$ sufficiently large in terms of $a_j$ and R for the
application of quantitative counting below. There are just R
choices, made before $C_R$ is fixed. Finally take $C_R$ so
large that
$$
                   \log T\cdot W^{a_R}=o(L).
$$
This ensures all differences of magnitude at least
$v_0\tau_R$ have gap at most $L/2$.

### 3.2. Counting exceptional pairs in (7)

At stage j write $k=k_j,d=d_j,m=m_j$ with $m_0=1$.
Take
$$
                u=40d_0\quad(j=0),\qquad u=d_j/R\quad(j>0).
$$
Use (7). Call a pair defective if the concatenated list has
any nonempty subsum of magnitude smaller than $v_0\tau_{j+1}$.
Two estimates will suffice.

* The total number of defective pairs is $O_R(m^2 H)$.
* The number of pairs with $|z-z'|<v_0\tau_{j+1}$ is at
  most $m H\exp(o_R(d_0))$.

For the first count, a defective sublist uses both halves since
the individual translation factors lie in $[1/b,b]$. Fix the
two parent tests and the choice of sublists. Their prior
magnitudes are at least $v_0\tau_j$. After dividing by the
first translation the cancellation forces the ratio of the
two translation factors to an interval of length
$O(\tau_{j+1}/\tau_j)$. These ratios are powers
$b^{l\alpha-c}$ in $[b^{-2},b^2]$ with $|l|\le H$.
Different integer pairs here give spacing $\gg H^{-B}$ by
(1) of Quantitative counting and the mean value theorem.
Thus at most one ratio works. It has $O(H)$ realizations
after the choice of wraps. Sum over the bounded number of
sublists.

For the second count fix the **first parent**. Divide out
its translation and $v_0$, so its whole list sum before
translation, with sign changed, is a fixed target term.
All the leaves on the second side now have changed by
one common pair of exponents. Their exponents $a\alpha-c$
are bounded by $R+2$ in absolute value. Any nonempty subsum
on the second side has magnitude at least $b^{-2}\tau_j$.
A proper sum including the target is separated from zero by
the complementary sum, to within $b\tau_{j+1}$. Consequently
(2) of [Quantitative counting](QUANTITATIVE.md) applies with
at most $2^j$ variable terms and one fixed term. First divide
all coefficients by a sufficiently large fixed constant
depending on R, to keep absolute values at most one. Use
$a=a_j+1$ there, and $a_{j+1}$ larger than the resulting
exponent A by at least two. Take the union over the finitely
many sign choices. The logarithm of the number of resulting
integer lists is
$$
               O_R(\log(W\log(2T))+\log T/W)=o_R(d_0).
$$
Indeed $\log T=O_R(k_0)$, $k_0\ge P^4$ and $d_0\ge k_0/P$.
Each resulting ordered list determines the second parent by
the equivalence restriction, and then determines the relative
translation. This gives the second count.

There is one further multiplicity observation. Each equivalence
class of concatenated lists arises from $O(H)$ pairs of triples.
The two ordered halves determine their respective parent classes,
hence the stored parents. The relative exponent pair of the
translations follows by comparing the first leaf of each half.
There remain at most H possibilities for the first shift and a
bounded number of wraps. This argument counts lists even if two
inequivalent lists evaluate to the same real number.

### 3.3. The transition

In (7) the pairs of the second count contribute negligibly
since
$$
            \log m+u-2d\ge 2d
$$
and $Hw\asymp e^u$. Suppose any remaining pair satisfies
$$
                     D(z-z')\ge \exp(-2d+u/2).                      \tag{10}
$$
This is impossible at $j=0$. Otherwise end the group immediately
with this frequency and $d_*=2d-u/2$. Its actual gap satisfies
$K\ge 2k-u$.

If (10) fails, the remaining defective pairs contribute at most
$O_R(m^2 H e^{-2d+u/2})$, negligible by (7) since $u\gg_R d_0$.
All pairs contributing less than $\exp(-2d-P^2)$ individually
also contribute negligibly by the bound $O(m^2 H^2w)$ on the
total number of pairs. This is the reason for splitting into
packets even when a frequency interval is heavily occupied.

The surviving pairs each contribute at most $\exp(-2d+u/2)$.
Their number is therefore at least
$$
                  m^2 H\exp(u/2-O_R(\log(2k))).
$$
If one survivor has actual gap larger than $3k-\log 2$,
take it as the new singleton with $d_*=2d+P^2$ and end the
group. Otherwise pigeonhole the absolute frequencies by dyadic
intervals $[V',2V')$. There are $O(1+k)$ choices. In a largest
bin keep one representative per equivalence class of lists
and change signs to give positive frequencies. By the
multiplicity observation the log number available is at least
$$
               2\log m+u/2-O_R(\log(2k)).
$$
This exceeds $4(2d+P^2)+1$ for large L. At $j=0$ use
$u/2=20d_0$. Later use $\log m\ge4d$ and $u/2=d/(2R)$,
with $d_0\ge P^3$. Retain exactly the required number for
the next stage. Its interval has gap at least $2k-u$ and
at most $3k$, hence satisfies (9). All list conditions follow
from excluding the defective pairs.

### 3.4. Accounting

For every normal continuation, and for the final step to a
singleton, the lower bound on the new gap is $2k_j-u_j$.
Through at most R steps the total loss after dividing the gaps
by $2^j$ is at most
$$
         \sum_{j=0}^{R-1}\frac{u_j}{2^{j+1}}
                \le20d_0+\frac{d_0+P^2}{2}\le21d_0 .
$$
For a last choice of one member of the final dyadic bin allow
an extra $\log 2$ in actual gap. If all R steps are taken,
$$
 K\ge 2^R(k_0-22d_0),\qquad d_*\le2^R(d_0+P^2).
$$
This implies the second alternative in (8), since
$k_0P^2/d_0^2\le1$. If the group ended by (10), then
$d_*\le2^{j+1}(d_0+P^2)(1-1/(4R))$, giving the first
alternative by $P^2/d_0=o(1)$ and $d_0/k_0=o(1)$.
If a large gap ended the group, $K>3k_j-\log 2$ gives
that same alternative. All selected gaps are at most $L/2$
because of the lower bound $v_0\tau_R$ on the retained
absolute frequencies. This proves (8).

## 4. Iteration and the logarithmic band

Suppose (2) fails with some fixed $A\ge1$. Start from a
violation with $d=Ak/P$, so $k/d=P/A$. Choose R sufficiently
large that
$$
                \frac{100}{R\log 1.7}<\frac1{4A}.
$$
Use (8) until the gap exceeds $L/P^{C_R}$. At any step we
can increase d to $k/P$ if it is smaller. This adjustment
sets the ratio to P, hence preserves any running lower bound
at most P. Only groups in the second alternative can cost
anything in the ratio, and there are at most
$P/(R\log 1.7)$ of them because gaps increase. Thus the
ratio stays at least $3P/(4A)$, justifying $d\le k/\sqrt P$
at every application for large L. All chosen frequencies are
nonzero.

For remaining gaps below $\lambda L$ use (5), reducing
$\lambda$ so that $(B+2)\lambda<1/2$. Again raise d to
$k/P$ whenever necessary. Each step increases k by at
least a factor 1.7 for large L and decreases the ratio
by a bounded amount. Indeed
$$
  \frac{k}{d}-\frac{2k-C_1d}{2d+C_1}
       \le C_1(1+k/d^2)
$$
and $k/d^2\le P^2/k$. There are $O_R(\log P)$ such steps.
We therefore reach a gap between $\lambda L$ and $L/2$
with ratio still at least $P/(2A)$. This contradicts (6)
and proves (2).

Finally suppose some subsequence violates (1), with
$D(v)\ge e^{-d_0}$ for fixed $d_0\ge1$. By (4) and (6)
we may assume $k<L/2$. Equation (2) disposes of
$k\ge P^4$. Otherwise start with $k\ge\kappa P$ and
use (5) until reaching $P^4$. After j steps
$d_j\le 2^j(d_0+C_1)$ and
$k_j\ge2^j(k-O(j(d_0+C_1)))$. Consequently the requirements
of (5) persist and we reach $P^4$ after $O_{\kappa,d_0}(\log P)$
steps with ratio at least $\kappa P/(2(d_0+C_1))$.
The last gap is at most $(B+2)P^4$. Taking A larger than
$2(d_0+C_1)/\kappa$ now contradicts (2).

For instance, when $S=b^s$ and digit positions are counted
after the leading digit, any fixed word at positions starting
at $j\to\infty$ with $j\le s-\kappa\log_b s$ has limiting
frequency $b^{-|w|}$ across dates. Use (1) at all fixed
nonzero integer multiples of $b^{j-1}$, decreasing $\kappa$
slightly, and apply the Weyl criterion. The frequencies can
also be restricted to a fixed interval of leading angles,
with the appropriate factor of its length.

**Scope.** The argument concerns the leading digits down to
a diverging distance from the floor scale. A prescribed low
bit at a bounded distance from that scale is outside (1).
Neither the parity bias at that boundary nor convergence
of every integer is established.

## Lean scope

[Packets.lean](Packets.lean) verifies the identification of
both ordered parents and the relative shift from a child
class, the bound on the size of such a fiber, the normalized
second-list identification, and the inverse-ratio inequality
for a full group. Take the additive alphabet to consist of the
two integer exponents and a sign in the cyclic group of order
two. Use Lean 4.36.0 with Mathlib and
`lean -DwarningAsError=true Packets.lean`. The analytic steps,
including the counting theorem and the maximal estimate,
are written proofs.
