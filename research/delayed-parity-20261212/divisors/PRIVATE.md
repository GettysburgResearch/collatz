# Private prime divisors on almost a full logarithmic interval

**PROPOSED written theorem.** Consider N positive odd states with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, all $x_i\ge s$ and
$N\ge s^\epsilon$. Fix $\epsilon>0$, $0<\tau<1$, set
$H=\log_2 s$ and take $s\to\infty$. Test origins i with
$x_i\le s^{2-\tau}$. For an integer $L\ge1$ take the window
$$
 W_i(L)=\{j\ge0:i+j<N,\quad A_j=\sum_{r<j}a_{i+r}\le L\},
                  \qquad h=|W_i(L)|.
$$
Here the clock $A_j$ starts at zero at i. Use the classical
finite Diophantine type of $\log_2 3$ through the affine case of
[FIBRES](FIBRES.md). Section 4 for nonlinear polynomials uses
the additional elementary number-field inputs there.

There exist $c,\xi,\delta,\eta,K>0$ depending only on the fixed
parameters with the following properties. Choose any set S of
at most $H^{1+\eta}$ primes. For all but $O(Ns^{-\xi})$ tested
origins, **simultaneously for every** $1\le L\le cH$, one can
mark at most
$$
                         K h L/H                                  \tag{1}
$$
columns j of $W_i(L)$. For $L\le H^{1/2+\eta}$ no marks at all
are needed. At every unmarked j, for every integer $k\ge2$,
$$
 \boxed{\quad
  \prod_{\substack{\ell>3\ {\rm prime},\ \ell\notin S\\
              k\nmid v_\ell(x_{i+j})\\
              \ell\nmid x_{i+r}\ \forall r\in W_i(L),\ r\ne j}}
                     \ell > s^\delta .\quad}                      \tag{2}
$$
Even the marked columns must be avoided by these primes. For
example, restricting to $L\le\min(c,\rho/K)H$ for fixed
$\rho>0$ gives a logarithmic clock window with at least
$(1-\rho)h$ unmarked columns. For $x_i\le4s$ one can also
take ordinary windows of $m$ odd states by using $L=2m+2$
when this fits. Indeed $2^{A_j}x_{i+j}\le 4^j x_i$.

This applies to every primitive cycle, taking N its least odd
period and adjoining another lap for wraparound, by
[G26 §1](../grid/SHORT_PERIODS.md). One may select S after
seeing the cycle. On a cycle with all states below $4s$,
for instance, all but a power-saving fraction of origins
have no marked column on the next
$\lfloor H^{1/2+\eta}/3\rfloor$ odd dates. This also applies
at the low visits of cycles with unbounded spread, with
exceptions measured as a fraction of the full period.

In (1)–(2), counting a prime once and testing all k is
important. For any integer exponents $u_j$ and any $k\ge2$,
$$
 \sum_{\substack{\ell\notin S\cup\{2,3\}\\
       k\nmid\sum_j u_j v_\ell(x_{i+j})}}\log_2\ell
         \ \ge\ \delta H\cdot
                  \#\{j\ {\rm unmarked}: k\nmid u_j\}.            \tag{3}
$$
Indeed at such j apply (2) with $k/\gcd(k,u_j)$ and use
disjointness of the private primes. In particular each
unmarked valuation column has a private set of rows with
entry gcd one, so the unmarked columns have an integer left
inverse after deleting all shared rows and the primes in
$S\cup\{2,3\}$. Unlike [CLASSES](CLASSES.md), this assertion
allows an exceptional set of origins. It requires a long path
above s, and it does not exclude cycles.

## 1. A weighted larger sieve for shared factors

Fix h primitive integer polynomials $F_1,\dots,F_h$ of
positive degrees at most d, pairwise coprime over the rationals,
with coefficients bounded by $2^R$ in absolute value, $R\ge1$.
For an integer X call a prime shared at column j if it divides
$F_j(X)$ and some $F_r(X)$ with $r\ne j$. Fix $\alpha>0$
and a subset J of b columns with $1\le b\le h$.
Let E consist of the integers $1\le X\le 2^{2H}$ at which
every column in J has shared prime product at least $2^{\alpha H}$.
Then for a sufficiently large $K_{d,\alpha}$,
$$
       b>K_{d,\alpha}hR/H
       \quad\Longrightarrow\quad
       |E|\ll_{d,\alpha}(hR/H)^2 .                               \tag{4}
$$

For prime $\ell$ and $y\bmod\ell$ let $m(\ell,y)$ be the
number of columns vanishing there, and let $w(\ell,y)$ be
the number of those belonging to J when $m\ge2$, zero
otherwise. Only finitely many weights are nonzero. In fact
each pair has nonzero resultant, of log size $O_d(R)$ by
the Sylvester determinant. A common residue requires divisibility
of this resultant, and there are at most d common residues
at that prime by primitivity, even if a leading coefficient
vanishes on reduction. Therefore
$$
 D=\sum_{\ell,y}w(\ell,y)^2\log_2\ell\ll_d b h R.                 \tag{5}
$$
Indeed $w^2\le 2w(m-1)$ when $m\ge2$, which counts at most
twice the ordered collisions with first column in J. The
square in (5) permits arbitrary multiplicity at a shared root.

Write $n(\ell,y)$ for the count of E in that class. Cauchy
on the nonzero weights gives
$$
 \begin{aligned}
  (|E|b\alpha H)^2
       &\le D\sum_{w(\ell,y)>0}n(\ell,y)^2\log_2\ell\\
       &\le D\left(2H|E|^2+D|E|\right).
 \end{aligned}                                                     \tag{6}
$$
The diagonal costs at most D per point. Each ordered pair
of **distinct** points costs at most the log of their absolute
difference, since every common class requires a prime dividing
it. By (5) and the condition on b, the first term can be
absorbed into the left side. Dividing the remaining inequality
by $|E|(b\alpha H)^2$ when E is nonempty proves (4).

This separates the two calculations. A prime is charged to
a branch resultant in (5) and to differences of actual starts
in (6). We do not assume random divisibility of the starts.

## 2. Apply the sieve to a branch

Fix L and the sequence of exponents needed to reach the last
column of a window, including an empty sequence when $h=1$.
At most $2^L$ sequences occur, by summing the numbers of
compositions of total clock at most L. We can work on each
without testing which extra date would leave the window.
Take the polynomials
$$
          F_j(U)=3^j U+C_j,\qquad
          C_j=\sum_{r<j}3^{j-1-r}2^{A_r}.
$$
These satisfy $F_j(x_i)=2^{A_j}x_{i+j}$. They are primitive
since $C_j\equiv2^{A_{j-1}}\pmod 3$ for $j>0$, and their
roots are distinct by strict increase of $C_j/3^j$. We can
take $R=3L$ in (4). Use [FIBRES (2)](FIBRES.md) at every
column with the same pool $S\cup\{2,3\}$, taking $\eta$ in
our statement smaller than the pool exponent there. Its
coefficient bound holds uniformly if $c$ is small. Thus on
discarding $O(hNs^{-\xi_0})$ origins per word for some fixed
$\xi_0>0$, every column has prime product above $s^{2\delta}$
in the test of (2) **before** excluding shared primes. Choose
$2\delta$ at most the exponent in FIBRES.

Mark the columns whose shared prime product is at least
$s^\delta$. If (1) fails, for sufficiently large K there is
a choice of J giving (4), with $\alpha=\delta$ and $R=3L$.
Summing over at most $2^h$ subsets J costs
$2^h O((hL/H)^2)$ **distinct starting integers** per word.
Each starting integer occurs $O(Ns^{-a})$ times for some
fixed $a>0$ by the repeat spacing in FIBRES §1. Summing over
all words and all $L\le cH$ costs
$$
          N\,2^{2cH} H^{O(1)}(s^{-a}+s^{-\xi_0}).
$$
Choose c small before taking s large. The implied exponents
$a,\xi_0$ do not depend on c since we used fixed coefficient
and degree bounds in FIBRES. This gives the desired power
saving, and dividing out the shared prime product proves (2).

## 3. No missed columns on a shorter window

For the fixed word and one selected j, enlarge the pool S by
the primes two and three and all prime divisors of
$$
                 \prod_{r\ne j}\operatorname{Res}(F_j,F_r).
$$
The size is $O(H^{1+\eta}+hL)$ by the resultant bound.
Thus at $L\le H^{1/2+\eta}$ it is allowed in FIBRES by
choosing $2\eta$ strictly smaller than its pool exponent.
Apply FIBRES anew on the same finite list of choices, with
this larger pool, to obtain (2) at **all** columns outside a
power-saving set of origins. The enlargement depends on the
word, not on the input once the word is fixed.

## 4. A fixed polynomial, and separated windows in time

One can replace $x_{i+j}$ throughout by $f(x_{i+j})$ for
one fixed primitive irreducible integer f of degree $d\ge2$.
The polynomials used in §2 are now the primitive parts of
$$
            2^{dA_j}f\big((3^jU+C_j)/2^{A_j}\big).
$$
They have log size $O_f(L)$, the same splitting field as f,
and content supported on two and three, since the substitution
is invertible modulo any other prime. They are irreducible
and pairwise nonproportional by the distinction of root sets
in [POWERS §1](POWERS.md). Thus (4) applies. In this case
FIBRES permits even $x_i\le s^{C'}$ for any fixed $C'>1$,
after choosing its C large enough. In the sieve use $C'H$
in place of $2H$ in (6). The constants may depend on f and
$C'$. Include the zeros among the exceptions in FIBRES before
using valuations.

For the same f there is a useful version on **arbitrarily
spaced** dates. Choose any fixed number m of shifts $h_j$.
Test the dates i for which all $x_{i+h_j}$ are defined,
pairwise distinct and in $[s,4s)$. Then (2) holds for all
these m polynomial values outside $O_f(N\log H/H)$ tested
dates, with constants also depending on m and the fixed data.
Indeed FIBRES applies to each column. At a failure following
that deletion, some pair has gcd of its values at least
$s^{\delta/m}$, by distributing the lost prime weight.
For any two columns, partition the i dates into windows of
length $\lfloor H\rfloor$ and use the single nonlinear
polynomial version of [RECTANGLES](../cycles/RECTANGLES.md)
on the corresponding squares. The bound there is
$O_{f,m,\delta}(\log H)$ per square, giving the assertion
after summing over pairs. Terminal fragments can be covered
by squares in the full paths since $N\gg H$.

For the raw odd states at arbitrary distinct shifts on a
primitive cycle of period P, the same deduction from
[INTERSECTIONS (2)](../cycles/INTERSECTIONS.md), including
its Subspace Theorem input, gives (2) on the chosen columns
outside
$$
        O\!\left(M+s^{1/3-10^{-4}}+P/\log H\right)
$$
dates, where $M=\#\{i:x_i\ge4s\}$. Thus if $M=o(P)$ and
$P\ge s^{1/3-o(1)}$, each such choice of shifts has $o(P)$
exceptions uniformly. This last use of a numerical period
lower bound is a separate hypothesis. It is unnecessary for
(1)–(3) on a consecutive window.

## 5. Finite controls

Run `python3 -B check_private.py` in this directory with
assertions enabled. It tests (5)–(6) with the integer weights
$\lfloor\log_2\ell\rfloor$ for affine and quadratic
polynomials on 32 words of length five. It found repeated
root multiplicity up to six. It also tests the simultaneous
projection argument in [SATURATION §2](SATURATION.md) on
a four-row example, using every prime from seven to 150.
The asymptotic theorems here and in FIBRES and SATURATION
are written arguments.
