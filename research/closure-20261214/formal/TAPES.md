# Almost sure normal digits at both ends of a stationary tape

**Proposed theorem.** Take **any stationary ergodic shortcut parity
tape of positive entropy**. Almost surely the inverse 2-adic state
has normal binary digits, and the 3-adic state obtained from the
past has normal ternary digits. This also holds jointly, aligning
the two strings by digit index. A prediction rule using the entire
available tape up to a growing delay has no asymptotic advantage for
a fixed digit block, even with access to a fixed local window at the
target date. The precise meaning is in §1.

The proof uses conditional laws and averaging a finite group of
frequencies. There is no appeal to measure rigidity for the circle.
Neither state has to be Haar. In fact at odd density at least
$\log_3 2$, both are singular by [INVERSE §3](INVERSE.md).

**Comparison.** Theorem 2 of
[tame_orbits, rStation 170](https://rstation.ai/problems/collatz/papers/170)
gives Haar mass at least the entropy in bits in a limit averaged
over binary heights on the odd part of an ergodic invariant law.
Proposition 5 there gives convergence in law at **each height**
for Bernoulli parity, with an explicit bound. Here we obtain Haar
mass one in the height average for every positive-entropy ergodic
law, at almost every individual origin, including even origins.
The separate individual normality results are already in the
repository. [PR 230, NORMAL][binary] includes the binary assertion
and independence from local tape windows for affine inputs.
[PR 239, TRITS][trits] includes the ternary one at odd origins
and treats polynomial images. The points here are the arbitrary
delayed prediction tests, the joint conclusion, and the route to
[all integer bases](UNITS.md). We do not obtain the single-height
Bernoulli bound by this argument.
The distinction between a typical origin for a limiting law and
the particular initial integer is essential. See §5.

[binary]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan2/NORMAL.md
[trits]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/trits/TRITS.md

## 1. The two filtrations

Use [INVERSE §1](INVERSE.md) for the two-sided symbols
$(e_i)$ of law $\mu$, shift $S$, odd probability $p>0$ and
states $X_i,Y_i$. Let $t_d$ be the position of the $d$-th
odd strictly before zero, in reverse order, with $t_0=0$.
For $z\in\mathbb Z_l$, write

$$
 w_d(z)=\frac{z\bmod l^d}{l^d}\ \in\ \mathbb R/\mathbb Z,
 \qquad \chi_d(z)=\exp(2\pi i\, w_d(z)).
$$

Use one of the following rows. In the reverse row $\mathcal H_d$
records the future from zero together with $t_1,\ldots,t_d$,
equivalently all symbols from $t_d$ on and the location of $t_d$.

| $l$ | $Z$ | $R_d$ | increasing information $\mathcal H_d$ |
|---|---|---|---|
| $2$ | $X_0$ | $S^d e$ | all symbols strictly before $d$ |
| $3$ | $Y_0$ | $S^{t_d}e$ | future from zero and first $d$ past odd locations |

Fix a bounded measurable function $U$ of a two-sided tape,
a nonzero $a\in\mathbb Z_l$, a deterministic sequence
$0\le b(d)\le d$ of integers tending to infinity, and uniformly
bounded complex $V_d$ measurable with respect to
$\mathcal H_{d-b(d)}$. Then

$$
 \frac1N\sum_{d=1}^N V_d\,U(R_d)\,\chi_d(aZ)
       \ \longrightarrow\ 0\quad\text{almost surely}.          \tag{1}
$$

The null set may depend on the prescribed tests. The sequence $V_d$
can vary arbitrarily subject to that information restriction.
The function $U$ is fixed in the moving frame. In particular this
allows a prediction table based on a fixed finite word there and
arbitrary older data, by expansion over the finite alternatives.

Taking the nonzero integer frequencies $a$, one gets uniform
distribution of $w_d(Z)$ on the circle and therefore normality by
the interval test for each fixed leading block of $w_d$. In (1)
one can replace the character by any fixed interval test of
$w_d(Z)$ minus its length. Indeed approximate the interval in
$L^1$ by trigonometric polynomials and use the already established
unweighted uniform distribution to bound the errors. Thus a
prescribed predictor of an $r$-digit word from the allowed data
has success frequency $l^{-r}$, by summing over its finitely many
possible answers. This does not cover prediction from all previous
digits without the delay.

## 2. Random frequencies at a fixed lag

Normalize the bounds of $U,V_d$ to one. First take $U$ depending on
a finite cylinder of radius $K$. Fix $L\ge1$ and put $n=d-L$,
discarding $d\le L$. The affine recurrences give a known phase
times a new character. More precisely, in the binary row

$$
 X_0=3^{-Q_n}\big(2^n X_n-B(e_0\ldots e_{n-1})\big),
 \qquad g_n=3^{-Q_n}\pmod{2^L}.
$$

In the ternary row

$$
 Y_0=\sum_{j=1}^n3^{j-1}2^{t_j}+3^n2^{t_n}Y_{t_n},
 \qquad g_n=2^{t_n}\pmod{3^L}.
$$

Thus apart from an $\mathcal H_n$-measurable unit complex factor,
$\chi_{n+L}(aZ)$ is $\chi_L(a g_n Z(R_n))$.
Here $Z(r)$ denotes the selected state at the origin of tape $r$.

Let $\nu_r$ be the conditional law of the whole tape given
$\mathcal H_0$, evaluated at $r$. Define

$$
 F_L(r,g)=\left|\int U(R_L(s))\,\chi_L(a g Z(s))\,d\nu_r(s)\right|.
$$

Then

$$
 \left|\mathbb E[U(R_{n+L})\chi_{n+L}(aZ)\mid\mathcal H_n]\right|
       =F_L(R_n,g_n).                                         \tag{2}
$$

For the binary row this is stationarity. For the ternary row split
over $t_n=-j$. The event specifying that position, together with
any information in $\mathcal H_n$ on that event, is measurable
from position $-j$ onwards. Apply stationarity at the deterministic
shift $-j$ and then sum. In either row the next $L$ steps of the
same clock from $R_n$ give $R_{n+L}$.

Use the finite group $G_L$ generated by $3$ modulo $2^L$ in the
binary row, by $2$ modulo $3^L$ in the ternary row. Its cardinality
is at least $l^L/4$. Indeed $3^2=1+8$ and repeated squaring
increases the valuation of the difference from one by exactly
one. Likewise $2^2=1+3$ and repeated cubing has that property
at three. These give the orders $2^{L-2}$ for $L\ge3$ and
$2\cdot3^{L-1}$ for $L\ge1$, with the small binary levels immediate.

Write $P_r(z)$ for the probability of $Z\bmod l^L=z$ under $\nu_r$.
The coefficients in the discrete Fourier transform inside $F_L$
have absolute values at most $P_r(z)$. Since $g\mapsto ag\bmod l^L$
has fibers of size at most $l^{v_l(a)}$, finite Parseval gives

$$
 \frac1{|G_L|}\sum_{g\in G_L} F_L(r,g)^2
       \ \le\ 4l^{v_l(a)}\sum_z P_r(z)^2 .
$$

The right hand side tends to zero almost surely, by
[INVERSE (4)–(5)](INVERSE.md). Indeed the conditional state law
is nonatomic, so two independent samples agree through $L$
digits with probability tending to zero. In particular

$$
 c_L=\int\frac1{|G_L|}\sum_{g\in G_L} F_L(r,g)\,d\mu(r)
       \ \longrightarrow\ 0.                                 \tag{3}
$$

## 3. Why the starting frequency can be fixed

In both clocks we need

$$
 \mathbb E\left[\limsup_{N\to\infty}
          \frac1N\sum_{n=1}^N F_L(R_n,g_n)\right]
            \ \longrightarrow\ 0\quad(L\to\infty).             \tag{4}
$$

In the ternary row use the measure preserving map
$(r,g)\mapsto(S^{-1}r,2^{-1}g)$ on the product with uniform
measure on $G_L$. Its Birkhoff average of $F_L$ starting at
$(e,1)$ exists almost surely, since the fiber has positive mass.
The expectation of that limit is $c_L$, by stationarity of the
tape and cycling through the whole group at the deterministic
times. Restricting a nonnegative average to the odd dates $t_n$
increases its upper limit by at most the factor $1/p$, since
$-t_N/N\to1/p$.

In the binary row the multiplier changes only at odd dates.
Use the measure preserving map
$(r,g)\mapsto(Sr,3^{-r_0}g)$. Denote the invariant Birkhoff limit
of $F_L$ by $A(r,g)$. Its product mean is $c_L$. For each $g$,

$$
 \int e_0 A(e,g)\,d\mu(e)
   =\int e_0 A(e,3g)\,d\mu(e).
$$

Indeed $A(Se,g)=A(e,3^{e_0}g)$ almost surely and the left
argument $Se$ has law $\mu$. Subtract the equal contributions
from even origins. The integral on the left is therefore at most
$c_L$, by averaging over $g$. Before the first odd the group
coordinate does not change. By shifting to that first odd,
for any fixed $M\ge1$,

$$
 \int A(e,1)\,d\mu(e)\le M c_L+\mu\{e_0=\cdots=e_{M-1}=0\}.
$$

Take $L$ to infinity and then $M$ to infinity. This proves (4).
In particular we have not assumed that the skew product is
ergodic, or that the phase and conditional law are independent.

## 4. Removing the conditional expectation

For fixed $L$ and all sufficiently large $d$, the multiplier
$V_d$ is $\mathcal H_{d-L}$-measurable. The product in (1) is
$\mathcal H_{d+K+1}$-measurable. This also holds in the reverse
clock since revealing $K+1$ further odds reveals at least $K+1$
further symbols. Subtract from the product its conditional
expectation given $\mathcal H_{d-L}$. The differences on each
residue class of $d$ modulo $L+K+1$ are bounded martingale
differences, hence have almost sure Cesàro mean zero. For example,
orthogonality gives convergence on square sample sizes by
Chebyshev and Borel–Cantelli, and boundedness fills the gaps.

The absolute upper limit of (1) is therefore bounded by the upper
limit inside (4), simultaneously for each fixed integer $L$, by
(2). Take expectations and use (4). This proves (1) for cylinders.
For general bounded $U$, approximate by a sequence of bounded
cylinder functions in $L^1(\mu)$. Birkhoff bounds the limiting
average absolute errors by their $L^1$ errors in the binary row,
and by $1/p$ times these errors in the ternary row using the
full reverse shift. This proves (1).

Finally the pairs $(w_d(X_0),w_d(Y_0))$ are uniformly distributed
on the two-torus almost surely. In a joint integer frequency with
nonzero binary coordinate, use the entire ternary character as
$V_d$ in the binary row. All its data are in the strict past
before zero. The remaining frequencies follow from the ternary
row alone. Independence here is a conclusion about the **empirical
digit frequencies**, not the underlying two states.

## 5. What passes to ordinary trajectories

Suppose the fixed-word frequencies on ordinary shortcut segments
converge to an ergodic positive-entropy parity law. Pick a uniform
date on each segment. For every **fixed** $D$, the law of the
lowest $D$ bits and lowest $D$ trits of the state converges to the
law given by this tape, as in [INVERSE §2](INVERSE.md). It
follows from joint normality that for each fixed pair of digit
words and tolerance, the fraction of dates with a wrong joint
frequency in these $D$ aligned positions goes to zero, taking
the segment limit first and then $D\to\infty$. This includes the
individual base tests and can be restricted to odd dates because
their limiting mass is positive.

There is no estimate here when $D$ is the full height of the
starting integer. Its binary digits are eventually zero. A
particular orbit can be generic for fixed parity cylinders
without its starting tape being a typical sample for the
almost sure assertion (1). Interchanging these limits would
invalidate an attempted exclusion of positive entropy.
