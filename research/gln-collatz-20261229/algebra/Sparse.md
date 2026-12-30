# Conditional trit information outside a sparse set of dates

**Explore · PROPOSED.** This pursues [PR 265, Information §§2–5][i]
for random inverse words of the positive odd Collatz map
$S(x)=(3x+1)/2^{v_2(3x+1)}$. We keep the totals of **all** blocks
in the conditioning. The main device is to use a good trit window
with probability bounded below, then multiply the conditional gains
on disjoint stretches of gaps. This bypasses a variance hypothesis
for a weaker conclusion on the set of trits that may be retained.

## 1. Claim

Take independent positive gaps with law
$\Pr(G_i=k)=\theta (1-\theta)^{k-1}$, $0<\theta<1$. Put
$a=1/\theta$, $D=\log3$ and suppose
$$
        H=a\log a-(a-1)\log(a-1)>D ,
$$
using natural logarithms. Define
$$
         S_i=\sum_{l=1}^i G_l,\qquad
         X_r=\sum_{i=1}^r 3^{i-1}2^{-S_i},\qquad
         X=\lim_r X_r\quad\text{in }\mathbb Z_3 .
$$
Agreement of a target with $X_r$ modulo $3^r$ means that
the word of inverse moves $y\mapsto(2^{G_i}y-1)/3$
is integral from that target, by successive reduction.

Fix a sufficiently large integer b and let E be the sequence
of totals of the disjoint b-gap blocks starting at the beginning.
Given E the blocks are independent and uniform on the respective
compositions. Let $d_N(E)$ denote $D$ minus the conditional entropy
of trit $N+1$ of X given the first N trits, in the law at the
specified E. Trit 1 is the least significant.

There is $0<\kappa<1$ such that for **every** $A>0$
$$
            \boxed{\quad
              \Pr_E\{ d_N(E)>N^{-A}\}
                              \ll_A N^{-\kappa}.\quad}            \tag{1}
$$
In particular almost surely in E one may remove a set of trit
positions, depending only on E, of cardinality
$O_E(L^{1-\kappa/2})$ through L. On the remaining positions
the conditional digit law is absolutely continuous relative
to independent uniform trits. Also for any fixed set of positions
$\{N_i+1\}$ with $N_i\ge1$ distinct and
$\sum_i N_i^{-\kappa}<\infty$, its digit law has this absolute
continuity almost surely in E, hence also without conditioning.

The removal is an actual limitation. The proof does not imply
summability of the expected one-trit deficits or absolute
continuity of the entire X. These assertions concern the
random source and do not constrain a specified ordinary orbit.

## 2. A good test with probability bounded below

For a $\mathbb Z_3$-valued variable Y write $Y_j=[Y]_{3^j}$ for its low
j trits, with $Y_0=0$. In this paragraph Y can be $X_r$ or X,
and subscripts on the bracket operation indicate **precision**.
At a fixed lower string of length j let P be the conditional
probability vector of the next B trits, a law on $\mathbb Z/3^B$.
For $U_B=(\mathbb Z/3^B)^\times$ define
$$
 K_{j,B}(Y)=\frac{1}{|U_B|}\sum_{\xi\in U_B}
                    \mathbb E|\widehat P(\xi)|^2,\qquad
 J_{j,B}=|U_B|K_{j,B}.
$$
The Fourier transform takes expectation of
$\exp(2\pi i \xi z/3^B)$. Expectations here average the lower
strings. A superscript E will mean that the entire calculation
takes place in the conditional law at E. Translation and
multiplication by units preserve both statistics, since each
lower string undergoes a permutation and its next block an
affine unit change.

We claim there are fixed $c>1$, $\eta,\delta>0$ such that for
each sufficiently small $\epsilon>0$ we can fix B divisible by b
as large as needed with the following property. For every
sufficiently large multiple r of b and every class modulo b,
some deterministic j in that class satisfies
$$
 \begin{split}
       &(1+\eta)r\le j\le cr,\\
       &\Pr_E\{K^E_{j,B}(X_r)\le\epsilon\}\ge\delta .
 \end{split}                                                       \tag{2}
$$
Only the first $r/b$ coordinates of E matter here.

Here are details including the variance input from [Information][i].
For a finite discrete function of independent symbols, let
$L_j$ be the negative log probability of the realized next B
trits given the lower j of its output. Suppose the output is an
additive sum of independent $\mathbb Z_3$-valued symbols $A_i$, and set
$R(A)=\mathbb E(1-\log\Pr(A))^2$ at the sampled value. Then
$$
           \sum_{j\ge0}\operatorname{Var}(L_j)
                            \le C B\sum_i R(A_i).                 \tag{3}
$$
Indeed let $p_j(a)$ be the posterior probability of $A_i=a$
given j trits. Subtract from $L_j$ the information in the
sum with $A_i$ deleted. This latter variable depends only
on the other symbols and is the information conditional on
$A_i$, by independence and translation. The difference
is $\log(p_{j+B}(A_i)/p_j(A_i))$. The variance of $L_j$ is
bounded by the sum of the squared errors of these leave-one-out
predictors by the independent-variable variance inequality.

For completeness use the convex function
$\phi(x)=4x\log x-x\log^2 x$ on $[0,1]$, extended by continuity.
For $0<x\le1$, $0\le y\le1$,
$$
        \phi(y)-\phi(x)-\phi'(x)(y-x)\ge c_0 y\log^2(y/x)
$$
with the continuous convention at $y=0$. Indeed
$\phi''(t)=2(1-\log t)/t$. For $y\le x$ use $(x-y)^2/x$
and the bounded ratio $u\log^2u/(1-u)^2$ on $[0,1]$.
For $x\le y\le4x$ use $(x-y)^2/y$, and for $y>4x$
integrate $(y-t)\phi''(t)$ from x to $y/2$ using
$-\log t\ge\log(y/t)$. Apply to $x=p_j(a), y=p_{j+B}(a)$.
The linear term has conditional mean zero and $x=0$ contributes
nothing. Sum over a and telescope in j at each offset modulo B,
bounding $\phi$ by zero above and using Jensen at the start.
This proves (3).

At fixed E each b-gap block contributes one independent additive
symbol to $X_r$, with its earlier multiplier fixed by E. For
total u there are at most $2^u$ equiprobable words, so even after
any coincidences $R(A_i)\le(1+u\log2)^2$. Hence
$$
      \mathbb E_E\sum_{j\ge0}\operatorname{Var}^E L_j
                                             \ll_b Br .          \tag{4}
$$
Here $\operatorname{Var}^E$ is **within** the conditional law.

For $c>a\log2/D$ the first $\lfloor cr\rfloor$ trits of $X_r$
and E determine the entire word except on an event of probability
$o(1)$. Indeed $H\le a\log2$ by binary entropy, so $a\log2>D$.
By the strong law the positive real series for X converges almost
surely and $2^{S_r}X_r<3^{\lfloor cr\rfloor}$ with probability
tending to one. On this event the first trits and total recover
that integer numerator. Its terms
$3^{i-1}2^{S_r-S_i}$ have distinct binary valuations in
decreasing order. Read off each lowest valuation and subtract
its known term, from $i=r$ down to one. Together with $S_r$
this gives the word. Charging
one bit for the event and $S_r\log2$ on the exception costs
$o(r)$ by Cauchy–Schwarz. The full word entropy given E is
$r(H-H(S_b)/b)$, where $H(S_b)=O(\log b)$ by comparison with
a geometric variable of the same mean. Fix b so that the rate
exceeds D.

Consequently for sufficiently small fixed $\eta>0$ the trits from
$\lceil(1+\eta)r\rceil+1$ through $\lfloor cr\rfloor$ have total
expected conditional information $\gg r$. At each of the b
prescribed classes of window starts, each interior trit is
covered $B/b$ times since B is divisible by b. Lose the first
and last B trits at cost $O(B)$ before counting. Choosing j
uniformly among the indicated starts in the class and sampling
E, we have $\mathbb E_{j,E}\mathbb E^E L_j\gg B$ for large r,
where the inner expectation is in the conditional law.
The inner expectation is at most $BD$, so it is at least
$\alpha B$ with probability at least $2\delta$ for fixed
$\alpha,\delta>0$. By (4), $\operatorname{Var}^E L_j\le C_1 B$
except with probability at most $\delta$, for fixed $C_1$.
At an intersection of the two bounds, Parseval including all
frequencies and Chebyshev give
$$
 K^E_{j,B}(X_r)
    \le \tfrac32\mathbb E^E\exp(-L_j)
    \le\tfrac32(e^{-\alpha B/2}+4C_1/(\alpha^2 B)).
$$
Choose B large and average in j. This proves (2).

## 3. Disjoint opportunities at successively shorter lengths

Fix $\epsilon<1/4$ and choose B as above. Choose s a multiple
of b such that the total T of s fresh gaps has all atom
probabilities modulo $2\cdot3^{B-1}$ at most twice uniform.
This follows from Fourier inversion on the fixed finite group,
since the gap support contains consecutive integers. Then
$2^{-T}$ has this bound on $U_B$ by
$v_3(4^m-1)=1+v_3(m)$ for positive m. This identity follows by
cubing and factoring the remaining power prime to three.

At current precision N choose $r=b\lfloor N/(bc)\rfloor$ and
the j from (2) congruent to N modulo b. Skip $N-j$ gaps,
then take the next r as a test and the next s as a buffer.
Put $n=j-r-s$. For fixed $\epsilon$ and all sufficiently large N,
$$
              \lambda N\le n\le\rho N,qquad
       \lambda=\eta/(3c),\quad \rho=1-1/(2c)<1 .                \tag{5}
$$
Reveal the skipped gaps entirely, the lower j trits of the
test sum, the entire buffer and the lower n trits of the
remaining independent suffix sum. Given E, these data determine
the lower N trits. Additional conditioning only increases the
mean squared Fourier coefficients by conditional Jensen. The
new B-trit blocks of test and suffix then add independently
up to affine changes, with relative unit $2^{-S_r-T}$
where $S_r$ now denotes just the test total.
Thus, writing $E'$ for the totals after the buffer, at **every**
fixed E
$$
                   J^E_{N,B}(X)\le J^{E'}_{n,B}(X).
$$
More precisely the sum bounding the left is
$\sum_{\xi\in U_B} a_\xi b_{\xi 2^{-S_r-T}}$, with $a,b$
the respective mean squared coefficients of test and suffix.
The skipped part gives a common unit permutation. Now keep
the test and suffix totals fixed and average over the buffer
totals only. The sum has expectation at most
$$
                   2 K_{j,B}^E(X_r) J_{n,B}^{E'}(X).
$$
The estimate uses no independence of the conditional digits
within a block. Given the suffix totals, the test totals
satisfy (2) with probability at least $\delta$. On this event
Markov's inequality on the buffer therefore gives probability
at least $1/2$ of
$$
                 J_{N,B}^E(X)\le 4\epsilon J_{n,B}^{E'}(X).     \tag{6}
$$
This also holds if the right side is zero. Call the resulting
test and buffer event a success.

Repeat the deterministic precision choices inside the remaining
suffix until a fixed cutoff. All test and buffer stretches are
disjoint. The number m of rounds is at least $c_1\log N$
for all sufficiently large N by (5), where $c_1>0$ is
independent of $\epsilon$. Revealing the totals **backwards**
from the final suffix, each success has conditional probability
at least $p=\delta/2$. Thus the chance of fewer than $pm/2$
successes is $\le e^{-c_2 m}$, for $c_2>0$ depending only
on p. For example apply Markov to the exponential of minus
the number of successes and use
$1-p+p/e\le\exp(-p(1-1/e))$ in each conditional expectation.
On the complementary event,
$$
                  J_{N,B}^E(X)
                  \le |U_B|(4\epsilon)^{pm/2}.                  \tag{7}
$$
The exponent of the exceptional probability is independent
of how small we took $\epsilon$.

## 4. From a block to one trit

There is no need for a uniform positive lower bound on the
conditional child probabilities, which could fail after
conditioning on totals. At a fixed lower node write $w_y$
for the probability of a string y of the next $B-1$ trits,
and $I_y=3\sum_l P(l\mid y)^2-1\in[0,2]$ for the primitive
one-trit sum at the following position. At zero mass set
$I_y=0$. By Parseval at precisions B and $B-1$ the primitive
B-trit sum equals
$$
                       3^{B-1}\sum_y w_y^2 I_y .
$$
Cauchy–Schwarz gives
$(\sum_y w_y I_y)^2\le2\cdot3^{B-1}\sum_y w_y^2 I_y$.
Averaging and Jensen give
$$
             (J^E_{N+B-1,1}(X))^2\le 2J^E_{N,B}(X).
$$
The entropy deficit at one trit is at most that primitive
sum by $\log u\le u-1$. Choose $\epsilon$ sufficiently small
in (7) for the prescribed A, and start the proof at
$N-B+1$ instead of N. This proves (1) with a fixed
$0<\kappa<\min(1,c_1 c_2)$.

For the deletion claim use $A=2$ and remove all exceptions,
including the first trit. The expected number through L is
$O(L^{1-\kappa})$. Markov's inequality and Borel–Cantelli
on dyadic L give the claimed count. On the retained positions
the deficits are summable. Conditioning only on earlier
retained positions can only decrease them in expectation.
Thus the relative entropies of successive finite projections
against the product uniform law are bounded by the chain rule.
Their density martingale is uniformly integrable, giving
absolute continuity. For a fixed sparse sequence use (1) and
Borel–Cantelli directly in place of deletion, then average the
conditional laws.

The missing stronger estimate is a sufficiently small probability
of the **unsuccessful** environments. Merely enlarging B in (2)
gives arbitrarily strong contraction on successes while leaving
the guaranteed fraction $\delta$ fixed. In particular taking
$A>1$ in (1) alone does not bound the sum of the unconditional
deficits.

[i]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Information.md

## 5. A local form of the deletion bound

Take the **same** deletion set as in §4, with threshold $N^{-2}$.
Almost surely, for every fixed $0<\sigma<1$, every interval
of L positions ending at M with $L\ge M^\sigma$ contains at
most $O_{E,\sigma}(L^{1-\kappa/4})$ deletions. To see this,
write $\tau$ for shift by one coordinate of E. For every multiple
t of b, conditioning on all the first t gaps gives
$$
                  d_{t+n}(E)\le d_n(\tau^{t/b}E).
$$
Indeed the additional conditioning lowers entropy and the
remaining trits differ from the suffix by an affine unit change.

Use indices N of the trits $N+1$. Put
$q=b\lfloor\sqrt L/b\rfloor$. Cover the interval by the
aligned q-blocks of these indices that meet it, discarding the
initial block $[0,q)$ at a cost at most q. On a block
$[(h+1)q,(h+2)q)$ use $t=hq$, so $q\le n=N-t<2q$.
As $M\le L^{1/\sigma}$, for all sufficiently large L we have
$N^{-2}\ge n^{-6/\sigma}$. Hence it suffices to count times
in that block with $d_n(\tau^{t/b}E)>n^{-6/\sigma}$. This
count depends only on the totals of blocks in the gap interval
from $hq+1$ through $(h+2)q$, and has mean $O_\sigma(q^{1-\kappa})$
by (1). For h of either one parity these counts are independent.

Divide each count by q, obtaining numbers in $[0,1]$.
For each parity there are $O(\sqrt L)$ blocks. The probability
that the normalized sum exceeds $\sqrt L\, q^{-\kappa/2}$ is
at most $\exp(-c\sqrt L\,q^{-\kappa/2})$ for all large L.
Indeed the exponential moment of a variable V in $[0,1]$
is at most $1+(e-1)\mathbb E V$, and Markov's inequality applies
to the product. Multiply back by q and sum the exceptional
probabilities over lengths and the polynomially many endpoints M.
Borel–Cantelli proves the assertion, simultaneously by taking
a countable sequence $\sigma\downarrow0$.

## Bounded replay

Run `python -B check_sparse.py` for
[sparse_replay.txt](sparse_replay.txt). It checks exact finite
Parseval quantities for the one-trit comparison and the conditional
buffer inequalities in small examples. For speed the buffer totals
are supplied uniformly over one period in these tests. They do
not check the entropy-surplus asymptotic or any assertion of
absolute continuity by sampling.
