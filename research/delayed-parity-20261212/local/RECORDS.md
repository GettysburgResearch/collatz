# A sparse terminal congruence condition

**PROPOSED written theorem.** A terminal integer can be tested
by a list of residues of vanishing relative size, with baseline
zero in the limit. We treat **uniform input** without any grade,
and also **one odd count** with reciprocal weights on a full
binary period. The estimates needed to deduce convergence from
either test remain open.

We use [SAMPLING](SAMPLING.md), [WORD_LOSS](WORD_LOSS.md)
and their inputs from [TAO](../harmonic/TAO.md) and
[CURRENT](../harmonic/CURRENT.md). For a short logarithmic
trit length we also use the weak square bound of
[TAIL](../harmonic/TAIL.md). All dates are in shortcut T steps.

## 1. The list

Put $\beta=5/8$. For $m\ge2$ list all binary words w with
exactly m ones, beginning with one, for which **every nonempty
suffix** has more than a $\beta$ fraction of ones.
Each has length at most $\lfloor m/\beta\rfloor$.
Starting at zero read the bits b in chronological order and
apply $z\mapsto(3^b z+b)/2$ modulo $3^m$, inverting two.
Let $S_m$ consist of the final residues, counted only once.
This does not require any trajectories.

Every listed word ends in 11, so every listed residue reduces
to 8 modulo nine. Also $S_{m+1}$ projects into $S_m$. Indeed
cut before the m-th one from the end. The final residue modulo
$3^m$ is unchanged by setting the value at that cut to zero.
With $H(\beta)=-\beta\log\beta-(1-\beta)\log(1-\beta)$,
$$
 \#S_m\le \sum_{t\le m/\beta}\binom tm
      \ll m\exp\big(mH(\beta)/\beta\big)
      \ll 3^{0.964m}.                                              \tag{1}
$$
Use monotonicity in t and the binomial bound with success
parameter $\beta$. The strict exponent inequality follows from
$(8^8)^{100}<(5^5\,3^3)^{100}3^{482}$.

Let $d_E$ denote the logarithmic density of starts never
reaching one. Use
$$
 \rho_*=\frac{\log2}{\log(3+1/32)},\qquad
 \eta=\frac{\rho_*-\beta}{1-\beta}>0.
$$
Here $97^5<2^8\,32^5$. For any nonstandard component minimum
$v=m_C$ we have $v\ge32$ by the
[finite check](check_sampling.py) that starts through 31
all reach one within 70 steps. Since
$v\le T^jv\le v(3+1/32)^{q_j(v)}2^{-j}$, the number $q_j(v)$
of odd departures satisfies $q_j(v)\ge\rho_*j$.

Call j a record if $q_j(v)-\beta j$ strictly exceeds all
previous values including the value at zero. Each record can
raise the running maximum by at most $1-\beta$. There are
therefore at least $\eta t$ records through any date t.
All nonempty suffixes through such j have odd fraction greater
than $\beta$, so if $q_j\ge m$ the endpoint $T^jv$ reduces
into $S_m$ by cutting before the m-th last odd departure.
In particular the count of hits of $S_m$ through time t is at
least $\eta t-\lceil m/\rho_*\rceil$.

## 2. Ordinary input

Let $X=(4/3)^{n/2}$ and let $m=m(n)\to\infty$ with
$m=o(\sqrt n)$. Set
$$
 P_n=\frac1{\lfloor X\rfloor}\#
       \{1\le x\le X:T^n x\bmod 3^m\in S_m\}.
$$
Then
$$
 \boxed{\displaystyle
    \frac{\log3}{4}\eta\,d_E\le\liminf_n P_n
                    \le\limsup_n P_n\le\frac{3\log3}{4}d_E.}       \tag{2}
$$
In particular a vanishing lower limit is equivalent to
convergence from every start, since any nonempty component
has positive density.

To check the baseline, the stationary law $\omega_{3^m}$
of [TERMINALS §6](TERMINALS.md) gives $S_m$ mass $o(1)$.
In fact on a full input period the law at
$t=\lfloor m/100\rfloor$ has point masses at most
$3^{t-m}$. Conditional on the t parity bits the endpoint is
uniform in a class modulo $3^{q_t}$ over this trit grid.
Use (1) and then the comparison with $\omega_{3^m}$ at
cost $O_A((1+t)^{-A})$ for every A. Thus the shorter-time
term in SAMPLING (3) is negligible. The standard pair always
misses $S_m$. The remaining term in SAMPLING (2) has decreasing
Gaussian weights of total mass $1/2+o(1)$ and maximum
$O(1/\sqrt n)$. By the record count and partial summation
it lies between $\eta d_E/2-o(1)$ and $d_E/2+o(1)$.
Here the first $u=o(\sqrt n)$ dates and the loss
$\lceil m/\rho_*\rceil$ in the record count cost $o(1)$.
This proves (2).

The same bounds hold with the congruence replaced by the
test that each of the final suffixes of lengths $1,\ldots,m$
has odd fraction greater than $\beta$, or just that the
last m departures have this property as a single block.
Each fair baseline is exponentially small in m by the
binomial tail. Each record after m meets both conditions,
and the alternating pair misses for all sufficiently large m.

## 3. All words of a single grade

Take n even, $k=n/2$, and now
$28\log_3 n\le m=o(\sqrt n)$. Define
$$
  Q_n=\sum_{\substack{1\le x\le 2^n,\ q_n(x)=k\\
                        T^n x\bmod 3^m\in S_m}}\frac1x .
$$
Writing $\nu=\log2-\tfrac12\log3$, we have
$$
 \boxed{\displaystyle
    \nu\eta\,d_E\le\liminf_n Q_n
                     \le\limsup_n Q_n\le\frac{\nu d_E}{2\rho_*-1}.} \tag{3}
$$
This yields the same equivalence, with no subtraction of a
predicted main term. The unrestricted mass in this grade
grows at least on the order of $\sqrt n$ by WORD_LOSS (4).

Use [WORD_LOSS (3)](WORD_LOSS.md) for the ordinary reciprocal
row on the entire terminal grid $\{3,\ldots,3^k\}$.
No hit of $S_m$ is missed by dropping one and two. The grid
takes the least positive output of each parity word. The
contribution from the component kernels at a nonstandard
minimum uses the weights
$$
 \frac{2}{\sqrt n}\phi\left(\frac{2q_j-j}{\sqrt n}\right),
$$
where $\phi$ is the standard normal density. These are
at least $2\phi(j/\sqrt n)/\sqrt n$ and at most
$2\phi((2\rho_*-1)j/\sqrt n)/\sqrt n$. The record count
against the smaller decreasing weights gives the lower
factor $\eta$ after summation. Summing the larger weights
gives $1/(2\rho_*-1)+o(1)$. The grid restriction on the
lower estimate costs $o(1)$ for each fixed component by
$T^jv\le2^j v$ and the Gaussian tail. Sum by the densities
$d_C$ to obtain (3) provided the common term $H_n$ of
WORD_LOSS has negligible mass on the test.

For that claim take $u=\lfloor n^{1/4}\rfloor$ and
$W=3^{\max(u,m)}$. The range $y\le W$ is negligible by
WORD_LOSS (4). The sequence
$y H_n(y)\mathbf1_{\{y\bmod 3^m\in S_m\}}$ has period W and
mean at most $O(n^{-1/2})P_u(S_m)$, where $P_u$ is the law
modulo $3^m$ at step u on a complete input period. Indeed
the binomial multipliers in $H_n$ are $O(n^{-1/2})$.
The period mean of each $y A_u(q,y)$ against this test is
exactly the joint probability of grade q and the test at
date u. This follows by averaging over the class of terminal
residues for each binary word, as in §2. Sum q for the claim.
By positivity and summation over periods, the total mass at
$W<y\le3^k$ is $O(\sqrt n\,P_u(S_m))$.

By TERMINALS §6 the latter probability is
$\omega_{3^m}(S_m)+O_A(u^{-A})$. The stationary term is
the integral of the ternary density D over this trit list
of Haar probability $p\ll3^{-0.036m}$. By
[TAIL (1)](../harmonic/TAIL.md) it is $O(\sqrt p)$,
integrating $\min(p,Ct^{-2})$ over $t>0$. Thus
$\sqrt n\,P_u(S_m)\ll\sqrt n\,3^{-0.018m}+o(1)=o(1)$.
This proves (3). If $m\ge n^\delta$ with any fixed
$\delta>0$, the elementary estimate of §2 suffices here,
without using TAIL.

## 4. A larger trit length

Both congruence criteria still work if $m\to\infty$ and
$m\le C\sqrt n$ with C fixed. The lower constants in (2)–(3)
then become positive constants depending on C. Indeed,
use the smaller list length $m'=\min(m,\lfloor n^{1/4}\rfloor)$
for each upper bound and each baseline bound, by projection.
The formula SAMPLING (2) itself is valid for the full test
without a restriction on modulus, and WORD_LOSS (3) admits
arbitrary grid tests as well. For either lower bound take
$D>2(C+1)/(\eta\rho_*)$ and restrict to the first
$\lfloor D\sqrt n\rfloor$ dates. The record count still gives
at least $\eta D\sqrt n/2$ hits for large n, also after
discarding the $u=o(\sqrt n)$ initial dates. On those dates
the smaller Gaussian weights used above are bounded below by
a positive constant depending on D times $1/\sqrt n$.
This proves the claim.
