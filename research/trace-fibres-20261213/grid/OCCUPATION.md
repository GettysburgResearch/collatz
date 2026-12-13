# What the large Kummer traces count

**PROPOSED written theorem.** The all-period count in [GRID](GRID.md)
can be tested against the real value, low trits and low bits at once.
It has the same profile on every subfamily of cycles, up to an
absolute error. The bound is of interest on families large enough
to exceed that error. A separate power saving applies to all
cycles omitting a fixed piece of that profile.

Write $F_b(x)=(3^b x+b)/2$ and $T=F_b$ selected by parity. For d
prime to six let $\mathcal E$ be **any** union of positive rational
cycles of reduced denominators dividing d. All heights and all periods
are allowed. At each state use the weight
$$
                 b(x)=1_{x\ {\rm even}}\log(1+1/(1+x)).
$$
Its sum along a cycle is g in [TOWER](TOWER.md). In particular
$\sum_{\mathcal E} b(x)$ is finite.

Let $(Y,Z)$ be the real and 3-adic limits of the same random
composition $F_{e_1}\circ\cdots\circ F_{e_k}(0)$ with iid fair bits,
written with the outermost map first. Let U be independent Haar on
$\mathbb Z_2$. These limits exist almost surely by the law of large
numbers for the products of slopes. Write $\nu$ for the joint law
of $(Y,Z,U)$. In it, b uses the parity of U. We have
$$
              \nu(b)=v=\tfrac12\log(4/3).
$$
In fact the expectation of $\sqrt Y$ is finite by
$\rho=(1+\sqrt3)/(2\sqrt2)<1$ and subadditivity of the square root
in the series for Y. Stationarity therefore permits taking expectations
of $\log(1+F_eY)-\log(1+Y)$ for an independent fair e. The difference
is $e\log3-\log2+b(Y,e)$, proving the claim.

Let f take values in $[0,1]$, be uniformly Lipschitz in the real
coordinate, and depend on only fixed finite residues in the other
two. At a rational argument x evaluate it diagonally. Set
$L=1+\log d$. Then
$$
 \boxed{\displaystyle
  \sum_{x\in\mathcal E}b(x) f(x)
     =\frac{\nu(b f)}{v}\sum_{x\in\mathcal E}b(x)
                            +O_f(d\log(2L)/L).}                     \tag{1}
$$
The error is uniform also over the choice of f for bounded Lipschitz
constant and fixed residue depths. Taking the subfamilies where the
signed discrepancy per cycle is positive or negative shows that
the sum of the **absolute** discrepancies per cycle is of this
same order as an upper bound. For $d=4^l-3^l$ with l prime, the
exact-denominator mass in TOWER is $\asymp d/\sqrt L$. Thus the
normalized limit on this subsequence is the probability $b\,d\nu/v$.

## 1. Short empirical averages seen from the grid

It suffices to take large d. Set $m=\lfloor(\log_2 d)/2\rfloor$,
$R=m^{100}$ and $\epsilon=\log(m)/\sqrt m$. In this paragraph
a bounded test H in $[0,1]$ has the same regularity as f, including
uniform constants. Among **all** starts $x=a/d$ with $0<x\le R$,
all but $O(d m^{-10})$ have
$$
       \left|\frac1m\sum_{i=0}^{m-1}H(T^i x)-\nu(H)\right|
                          \ll_H\epsilon.                            \tag{2}
$$
For a test of the first j binary digits we may use the next j parity
bits instead, by the parity bijection. Over grid inputs there are
at most $\lceil d R/2^{m+j}\rceil$ representatives of each parity
word. Thus an exception probability $O(m^{-111})$ for fair bits
suffices, even if the real and ternary starting values can depend
arbitrarily on the entire word.

Take $K=\lceil C\log m\rceil$ with C sufficiently large. For
$i\ge K$ replace the real and ternary states at i by the image of
zero under the last K branches. The actual real states are bounded
by those obtained by starting at R. At any date the latter have
expected square root at most $\sqrt R+1/(1-\rho)$. Independence of
the next K bits gives a bound $\rho^K(\sqrt R+1/(1-\rho))$ on
the expected square root of the error. A union bound and Markov give
real errors at most $m^{-2}$ simultaneously except with probability
$O(m^{-112})$ upon increasing C. For a fixed trit depth, the last K
bits contain enough ones except with the same probability by the
binomial tail. The same coupling from an independent stationary
start shows that each replacement has mean within $O_H(m^{-2})$
of $\nu(H)$.

The replaced observations use only bits $i-K$ through $i+j-1$.
Split their dates into $K+j+1$ residue classes. Within a class the
tests are independent. Hoeffding's inequality at threshold
$C'\log(m)/\sqrt m$ gives a total exception probability
$O(m^{-112})$ by taking $C'$ sufficiently large relative to C.
The first K dates cost $K/m$. This proves (2). In particular it
applies to a cutoff changing with d provided the uniform bounds hold.

## 2. No loss of incoming mass from high phases

First take a finite union E of the selected cycles and
$J=E\cap(0,R]$. For any nonnegative H put
$$
             P(H)=\frac1m\sum_{x\in J}\sum_{i<m}H(T^i x).
$$
Since each $T^i$ permutes E, $P(H)\le\sum_E H$. If $H\le G$ then
also $\sum_E H-P(H)\le\sum_E G-P(G)$ by subtraction.
[Occupation.lean](Occupation.lean) verifies this comparison.

Take a fixed Lipschitz real cutoff of bounded support with positive
$\nu$-mean. By (2) and GRID (2) with $h=0.98$,
$$
               |J|\ll d/\sqrt m .
$$
In detail, outside $O(dm^{-10})$ exceptions its empirical mean is
at least half its stationary mean, and the sum of the empirical means
is at most the number in the fixed support. The number $0.98$ exceeds
the entropy threshold since $H_2(\log_3 2)<H_2(3/5)<0.98$.

Take G equal to one up to $R/2$, zero from R onwards, linear between.
Then $\nu(G)=1-O(R^{-1/2})$ by the real moment bound. Thus
$\sum_E G-P(G)\le |J|-P(G)\ll |J|\epsilon+dm^{-10}$.
Apply the comparison and (2) to $H=Gbf$ and $H=Gb$. The discarded
mass in the finite sum is $O(d R^{-0.02}/\sqrt m)$ by summing
GRID (2) on shells and using $b(x)\le 1/(1+x)$.
The discarded stationary term costs $O(1/R)$ per element of J.
It follows that
$$
 \sum_E bf=|J|\nu(bf)+O_f(d\log(m)/m),\qquad
 \sum_E b=|J|v+O(d\log(m)/m).
$$
Eliminate $|J|$ and take increasing finite unions. This proves (1).
The comparison is needed because a long cycle can spend much of
its time beyond the cutoff.

## 3. A power saving for a missing open set

Let V be open in the product of the real, ternary and binary spaces
and have $\nu(V)>0$. For the union of all cycles avoiding V on every
phase there exists $\delta(V)>0$ such that
$$
                   \sum_{\mathcal E} b(x)\ll_V d^{1-\delta(V)}.      \tag{3}
$$
This conclusion does not require a quantitative distribution
theorem for the stationary series.

There is a fixed finite parity block that forces a visit to V from
**every** initial real value in $[0,10]$ and arbitrary initial
ternary value, whenever the specified parity block can be followed.
Indeed take a sample in V with convergent past and shrinking slope.
Keeping a sufficiently long terminal piece of this past brings the
entire real interval into the real neighborhood and fixes enough
ternary digits. Append a fixed parity prefix after the visit which
specifies the binary neighborhood. Let the block length be B.

Now set $M=\lfloor(\log_2 d)/2\rfloor$ and allow initial heights
up to $d^\eta$ for a sufficiently small fixed $\eta>0$. Under fair
bits, the probability of more than $0.55 M$ ones is exponentially
small. At $x>10$ an even departure changes $\log_2(1+x)$ by at most
$-1+\log_2(12/11)<-0.87$. An odd departure adds less than $0.59$
and an even departure never increases the log. If fewer than
$0.03 M$ starts of steps have height at most 10 and there are at
most $0.55 M$ ones, the total change is at most
$(0.55\cdot0.59-0.42\cdot0.87)M<-0.04M$. This is impossible for
large d if $\eta$ is small, by nonnegativity.

To make that argument uniform over the starting value, run the real
process from the largest height $d^\eta$. All smaller starts have
no larger states. At the first low date try the prescribed block.
Skip its B steps and try again at the next low date of the upper
process, continuing in this way. The trial starts are stopping
times for the past bits, and at least $\lfloor0.03M/B\rfloor-1$
trials fit outside the exceptional event. The probability that this
many trials occur and all fail is bounded by
$(1-2^{-B})^{\lfloor0.03M/B\rfloor-1}$, by successive conditioning.
This does not condition the fresh bits on having many future trials.

The exception probability is $O_V(\exp(-c_V M))$ for a positive
$c_V$ independent of further decreases of $\eta$. Transfer to the
grid as before, taking $\eta$ small enough to absorb $d^\eta$.
Above the cutoff $d^\eta$, the sum of b over the selected phases is
$O(d^{1-0.02\eta})$ by GRID (2). This proves (3).

For instance all positive integer cycles avoid real heights in
$(0,1)$. This open set has positive stationary mass by forcing
enough outer zero bits. At $d=1$ the power saving is still a constant.
Neither (1) nor (3) excludes a single additional integer cycle.
