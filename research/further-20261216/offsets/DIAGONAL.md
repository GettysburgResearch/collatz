# A prime occurring once across four dates, outside finitely many starts

**Proposed written theorem.** Assume rational abc and the rational-point
form of the truncated Vojta inequality in [Triples §1](TRIPLES.md).
We use the two surface calculations in [Torus](../words/TORUS.md) and
[Triples §2](TRIPLES.md). Those arguments, including their translation
into the external hypotheses, have not been formalized here. Our
elementary finiteness input is [checked in Lean](Heights.lean).

Write $x_0=X$ for a positive odd integer,
$2^{a_i}x_{i+1}=3x_i+1$ with all the $x_i$ odd, $A_n=\sum_{i<n}a_i$,
$C_n=2^{A_n}x_n-3^n X$. All logs in the proof are binary.

Take $c=1/1000$. There is a finite set of positive odd
integers $\mathcal E$ with the following property. For each fixed
$X\notin\mathcal E$ and all sufficiently large $N$ depending on X,
take any $I\subset\{1,\ldots,N\}$ containing N with $|I|\le4$. Then
$$
   \boxed{\displaystyle
        \sum_{\substack{q\ \text{prime},\ q\nmid 6X\\
                     \sum_{n\in I}v_q(C_n)=1}}\log q\ \ge cN .}       \tag{1}
$$
Each prime counted occurs at one of the chosen dates, to the first
power there, and nowhere else in the list. For four dates the
argument does not prescribe which date. For at most three dates on an
orbit with distinct states, for any fixed $\epsilon>0$ we can
insist on the last date and a lower bound $(2-\log 3-\epsilon)N$,
allowing the finite exceptional set to depend on $\epsilon$.

With $c'=1/200000$, there is a finite exceptional set for
the following **simultaneous** conclusion. For the same choices of I,
all integers $k\ge2$ and all integer coefficients with $k\nmid B_N$,
$$
    \boxed{\displaystyle
        \sum_{\substack{q\ \text{prime},\ q\nmid 6X\\
                   k\nmid\sum_{n\in I}B_n v_q(C_n)}}\log q
                    \ \ge c'N .}                                   \tag{2}
$$
This gives uniform separation of the valuation vectors modulo any
power relation of length at most four. The exceptional set and starting thresholds are ineffective.
The theorem applies on every escape after restarting sufficiently
late and keeping that new launch fixed. It does not imply a forbidden
relation must occur. In particular, it is compatible with the cycle
of 1.

## 1. Why varying the launch restores generic pairs

Define
$$
       \gamma=\log 3,\quad d=3691/10000>1-1/\gamma,\quad
       Y_n=\frac{2^{A_n}x_n}{3^nX}=1+\frac{C_n}{3^n X}.
$$
On a distinct orbit the $Y_n$ strictly increase to some
$B_X>1$. The preimage of each finite set of limits among odd
launches with distinct states is finite. See
[Uniform §5](UNIFORM.md#5-lean-scope-and-an-absolute-visit-bound)
for the elementary proof, and
[LaunchCount.finite_preimage](Heights.lean) for the Lean statement.
Indeed a repetition in shortcut time would imply a repetition
in odd time. At the successive odd dates the shortcut ratios are
exactly the displayed $Y_n$.

Suppose there are infinitely many such launches X, with arbitrarily
late tests available at each, and in each test all the dates tend
to infinity for that fixed X. We may select one test per launch
on a subsequence so that **every pair of distinct selected dates**
gives a generic pair of normalized coordinates. More precisely,
the pair eventually avoids the zero set of any fixed nonzero
rational polynomial in two variables. We can require $N$ to exceed
any prescribed function of X.

In fact enumerate all such polynomials. In each remove the highest
power of the difference of the variables dividing it. This does
not affect its vanishing at any pair of our coordinates since they
are strictly ordered. The remaining polynomial restricts to a
nonzero one-variable polynomial on the diagonal. At stage j avoid
the finitely many launches whose limits are roots of any of the
first j restrictions. This is possible by the finite-preimage
theorem. Then take the dates sufficiently late at the chosen X.
Every tested pair tends to $(B_X,B_X)$, so continuity gives
simultaneous avoidance of the first j polynomials. This proves the
selection assertion. The same reasoning for larger lists implies
that every persistent polynomial relation must vanish on the
entire diagonal. It does not give full genericity in higher
dimension.

## 2. Pair costs on the selected sequence

We argue by contradiction for a family of infinitely many distinct
launches. Unless indicated otherwise, all limits here run over the
selected tests. Write $n_1<\cdots<n_s=N$ for the dates, passing
to fixed s. We take $N$ large enough that $\log(6X)=o(N)$. We
may also make every fixed-launch log constant divided by N negligible.
In particular $Y_n\le\exp(2976)$ on distinct orbits by
[Visits](Visits.lean) and [Launch](Launch.lean). For $n\ge1$,
$Y_n-1\ge1/(3X)$. Thus the real sizes of the $Y_n$ and
$Y_n-1$ in the argument below have log magnitudes $o(N)$ even
when $B_X\to1$.

In units of $\gamma N$ put
$$
 L_i=\lim n_i/N,\qquad K_i=\lim A_{n_i}/(\gamma N),\qquad
 H_i=\lim\log x_{n_i}/(\gamma N)=L_i-K_i ,
 \qquad m_{ij}=\lim\frac{-\log(Y_{n_j}-Y_{n_i})}{\gamma N}.
$$
Take subsequences for these and the finitely many other normalized
sums used below. They are bounded by the displayed formulas and
$Y_{n_j}-Y_{n_i}\ge Y_{n_i}/(3x_{n_i})$. Then
$\log C_{n_i}/(\gamma N)\to L_i$ since
$3^{n_i-1}\le C_{n_i}\le3^{n_i}X\exp(2976)$.
Use $\operatorname{wt}$ for a log in these units after taking limits.

The elementary inequalities in [Torus (2)](../words/TORUS.md)
hold unchanged with varying X. In particular
$$
 H_i\le dL_i,\qquad m_{ij}\ge H_j-d(L_j-L_i),\qquad
 \operatorname{wt}\gcd(C_{n_i},C_{n_j})\le L_j-K_i-m_{ij}.
$$
For the gap use $x_{t+1}+1\le(3/2)(x_t+1)$ backwards from
$n_j$ in the sum of the increments $Y_t/(3x_t)$, and bound
the number of summands by N. For the gcd use the integer
$3^{n_j}X(Y_{n_j}-Y_{n_i})/2^{A_{n_i}}$ as there.

For each generic pair use the **fixed** boundary at $0,1,\infty$
and the diagonal, on the normalized coordinates. This distinction
matters as X varies. Applying the forest proof of
[Triples §2](TRIPLES.md) gives
$$
    E_{ij}:=\operatorname{wt}\frac{C_{n_i} C_{n_j}}
               {\operatorname{rad}(C_{n_i} C_{n_j})}
         \le H_i+H_j-m_{ij}
         \le dL_j-(dL_i-H_i).                                   \tag{3}
$$
Here is an explicit check of the moving primes. In the usual
volume frame the star at 1 has coefficient
$1/((Y_{n_i}-1)(Y_{n_j}-1))$. At a prime $q>3$, including one
dividing X, its log contribution is at least the sum of the
two offset orders less $2v_q(X)$, times $\log q$. If neither
offset is hit, outside $6X$ any other contact can be paid by a
forest containing its edge. At primes dividing X allow also
one lost truncated count per prime. The total extra cost is
$O(\log X)=o(N)$. At two and three the star at 0 gives
$K_i+K_j-L_i-L_j$ in total, up to $o(1)$ including $v_3(X)$.
At infinity a forest with the diagonal gives $m_{ij}$. The
auxiliary big height is $O(N)$ and all the data defining the
surface are fixed. This proves (3).

## 3. From pair costs to a prime occurring once

Suppose first that (1) fails in the stated quantifiers. Then
there are infinitely many launches with arbitrarily late
failures at level $1/1000$. Eventually periodic launches can
be discarded. Indeed [Private
(1)](PRIVATE.md) with $m\le3$, $B=o_X(N)$ and $E_N=o_X(N)$
gives private terminal primes with log weight exceeding $N/1000$.
For example use $Q=2^{16}$ in that estimate. The limiting lower
bound after division by N is at least
$\gamma/(\exp(4)(1+\ln Q))-12/Q>1/1000$, already using
$\gamma>1.58$, $\exp(4)<55$ and $\ln 2<0.7$.

For each remaining fixed launch pass to a sequence with each
date bounded or tending to infinity. Discard bounded dates if
necessary. Removing an offset can add newly single primes of
log weight at most the log of that offset, negligible at the
fixed launch. Thus the selection in §1 applies with normalized
weight of single primes at most $1/(1000\gamma)$ in the limit.
We may ignore primes
dividing $6X$ at a cost $o(N)$.

For a single date, rational abc on
$3^N X+C_N=2^{A_N}x_N$ gives
$\operatorname{wt}(C_N/\operatorname{rad} C_N)\le H_s\le d$.
The common divisor is at most X since $C_N$ is prime to six.
For two or three dates take the first one or two earlier dates,
repeating one if necessary. As in [Pair budget](PAIRBUDGET.md),
every terminal order $v\ge2$ is charged at least $2(v-1)\ge v$
by the two pair costs together, and an order one shared with
any earlier date is charged at least once. By (3) the total
log weight in original units of private terminal primes is at least
$$
               \gamma N(1-2(1-1/\gamma))-o(N)=(2-\gamma)N-o(N).
$$
For this numerical bound one uses $1-1/\gamma$ itself in (3)
and the elementary gap estimate. The same argument, with a
fixed $\epsilon$ in the private-prime test, proves the
additional assertion about at most three dates. Bounded earlier
dates cost $o(N)$ after the same selection, and the single
date uses twice its own radical excess.

For four dates apply [Torus §§2–5](../words/TORUS.md), using
$Y_{n_i}$ for its $Y_i$. To be explicit about its hypotheses,
the estimates in §2 above supply exactly its (2). The only
further height inputs are abc on two monomial ratios, and the
fixed surface with boundary at $0,1,\infty$ and the diagonal for
one more pair. All valuations at two are unchanged since X is
odd. Primes dividing $3X$ can be dropped from the upper bounds
for radical support at cost $O(\log(3X))$. At infinity the
estimate $|Q-1|\ll_X Y_{n_4}-Y_{n_1}$ there, and likewise the
bound for the extra diagonal difference, have constants with
logarithm $o(N)$ by the two-sided bounds for $Y_n-1$ in §2.
The new generic pair is extracted from the fixed rational
functions of the normalized coordinates by Torus §3. Its test
surface is independent of X. We detail the small loss
from permitting singletons, since this gives the explicit constant.

Use the notation in Torus and let $e\le1/1000$ be the total limiting
singleton weight in units of $\gamma N$. At a prime where only the
last label occurs once, $\sigma=-1$. At a singleton of the first
three labels $\sigma=0$. Define $D$ as in Torus, $J$ by summing
$\sigma-(b-1)_+$ on nonsingletons, and $u_i$ as before with the
singleton of label i added. Then
$$
   s_1+s_2+s_3+D+J\le 3d-1+e,\qquad 0\le u_i\le J+e .
$$
Formula (4) there is unchanged with these definitions.
[Orders.lean](../words/Orders.lean) checks the local integer
identities and upper bounds for all four prime orders, without
a bound on their sizes. Summation and passage to limits are
written arguments. The three
upper bounds in (5) there use $D+J$ in place of G and each
can lose at most e from the singletons. The third one can be
weakened by dropping $-s_i$ on the right and using
$K_i+K_l\ge K_1+(1-d)L_2$ on the left. These are precisely
the three upper bounds in [Torus.lean](../words/Torus.lean),
with $K=K_1$, $\tau=\tau_2$. Finally $M=m_{13}$ gives
$K_1+M\ge L_1-s_3$, while $M=m_{34}$ gives Torus (7).
The Lean theorem **FourTorus.contradictions** checks that these
hypotheses are inconsistent over the reals, in both cases, even
with the allowed loss. It uses no unverified arithmetic axioms.
The derivation of its hypotheses is the written proof. This proves (1).

## 4. Uniformity over all coefficients

Exclude also the finite set for which the private bound for at most
three dates on distinct orbits might fail with constant $2/5$.
This is allowed since $2-\gamma>2/5$. Fix any remaining launch
and take I and k as in (2).
We give a quantitative deduction to avoid losing the uniform
constant when only earlier coefficients survive modulo a prime.
Write $0<c\le1$ by shrinking it. Eventually in N, for all
$1\le i\le N$,
$$
      \log C_i\le 2i+O_X(1)
$$
on a distinct orbit, by §2. On an eventually periodic orbit use the private
prime bound at N from §3 directly. It suffices because the only
coefficient tested at a private terminal prime is $B_N$.

Suppose now the orbit is distinct. Put $\lambda=1/32$.
Starting at N, retain earlier dates
in decreasing order until the next date is less than $\lambda$
times the last retained one. If no such gap occurs retain all
dates. Let r be the smallest retained date. Then
$r\ge\lambda^3N$, and the sum of logs of the omitted offsets
is at most $6\lambda r+O_X(1)$. Divide k and all retained
coefficients by their joint gcd. The new modulus is still
greater than one since $k\nmid B_N$. Reduce modulo any prime
dividing it, and retain only the nonzero coefficients in that
field. At least one survives. Their latest date is at least r.
If four dates survive, nothing was omitted. Apply (1) to them.
If at most three survive, use the private estimate with constant
$2/5$ on the surviving list. Each prime counted in either way
has nonvanishing weighted order in the field and therefore in
the original modulus for the retained list. The omitted dates
can cancel only primes dividing one of their offsets. Thus in
the second case at least
$(2/5-6\lambda)r-O_X(1)\ge N/200000$ remains for sufficiently
large N. This proves (2).

## 5. Scope

The passage across launches replaces the curve analysis for this
particular conclusion. It cannot be made at a prescribed exceptional
X by choosing arbitrarily many later dates from that one X.
The proofs in [Uniform](UNIFORM.md) and
[Four coefficients](../words/FOURCOEFFICIENTS.md) retain information
about the exceptional models. The two-dimensional input here does
not require the quadratic-field effective Subspace Theorem. The
same argument would work with only the specific rational-point
surface inequalities it uses.
