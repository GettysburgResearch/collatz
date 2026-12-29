# Surviving without merger on a common binary input

**Explore · PROPOSED.** This is a finite-prefix theorem for the ordinary
shortcut $T(x)=(3^a x+a)/2$, $a=x\bmod2$. The same formula makes sense
on all integers, with residues 0 and 1. The only scalar absorption input
used here is the elementary [Pair (P)][pair] following Leen. We give the
activity argument to fix the uniformity, extending [Haar §2][haar].
No long-time equidistribution of ordinary orbits is assumed here.

## 1. Statement

Take $r\ge2$ fixed and put
$$
                    s_r=r(r-1)/4.
$$
Let $X$ have independent fair low binary bits. At date zero start
$r$ arms $3^{p_i}X+c_i$ with $p_i$ nonnegative integers and $c_i$
integers. At each step an arm's grade increases from $p$ to $p+a$.
At date $t$, with the first $t$ bits fixed, its value is
$3^{p} X_t+c$ where $X_t$ is the unread quotient. Call two arms
joined when their affine expressions agree, i.e. both grades and
both constants agree. The join persists, and implies literal equality
for every extension of those bits.

For **any fixed starting data**, the probability that no two have
joined by date $n$ is at most
$$
                        n^{-s_r+o(1)} .                            \tag{1}
$$
The exponent is attained, for instance, for $r=3$ by the ordered
arms $X,X+1,X-1$, all at initial grade zero. More precisely, given
any compact set of strictly ordered centers
$z_1<\cdots<z_r$ and any fixed tolerance $\epsilon>0$, the probability
of surviving with
$$
       |p_i(n)-n/2-z_i\sqrt n|<\epsilon\sqrt n\quad(1\le i\le r)    \tag{2}
$$
is at least $n^{-s_r-o(1)}$ uniformly over those centers for the
triple above. For each fixed $r$ there is also **one fixed** choice of
$r$ integer translates of $X$ attaining this lower bound. We do not
assert the lower bound for every tuple. Here and below a bound with
$o(1)$ in the exponent means a bound with every fixed arbitrarily small
exponent loss for sufficiently large $n$.

## 2. Uniform behavior in one long block

At any date write the current intercept of an arm as
$c=3^p\theta+B$, using a common real $\theta$. Initially one can take
$\theta=0$. On reading source bit $d$ and observing arm parity $a$,
$$
   \theta'=(d+\theta)/2,\qquad B'=(3^a B+a)/2.
$$
Each $a$ is individually fresh fair and each parity **difference**
is predictable. In particular
$$
    \mathbb E(\sqrt{|B'|}\mid\text{past})
       \le \chi\sqrt{|B|}+1,\qquad
             \chi=(1+\sqrt3)/(2\sqrt2)<1.                         \tag{3}
$$
Only observed residuals are used in restarting a block. Bringing a
higher grade down to a lower one gives the integer displacement
$B_{\rm high}-3^g B_{\rm low}$ for grade gap $g$.

Suppose a block starts at scale $m\to\infty$ with grade spread
$O(\sqrt m)$ and $|B_i|\le\exp(C\sqrt m)$ for fixed $C$. Subtract
a common starting grade and suppose the scaled starting grades
converge to $u_i$. Observe $\lfloor T_0 m\rfloor$ new steps for
fixed $T_0>0$. Center all grade increments by subtracting half the
elapsed time and divide by $\sqrt m$. We claim the following.

* The probability of no join tends to the probability that independent
  Brownian motions of variance rate $1/4$ started at $u_i$ do not
  collide by $T_0$. The latter is zero for tied starting positions.
* On no join, the endpoint measure, **without** dividing by survival
  probability, converges to the analogous killed Brownian measure.

This statement concerns only a block, not a relative error in small
probabilities at a microscopic initial separation.

### 2a. Predictable covariances up to a tie

Stop at the first equality of grades. For any two arms still under
observation the difference $j$ is a martingale. At a parity mismatch
it takes a fair nearest-neighbor step. At a nonzero level $j$, the
conditional expected hold through the next move is at most
$2+\nu(j)$, with $\nu(j)=v_2(3^{|j|}-1)\le2+v_2(|j|)$. Indeed the
parity bijection makes $h$ successive agreements equivalent to equality
of residues modulo $2^h$. The difference of the two affine slopes has
two-order $\nu(j)$. This gives the tail bound
$\min(1,2^{\nu(j)-h})$. Stopping earlier only shortens a visit.

Here are details of the incidence argument for this stopped clock.
Write $N=\lfloor T_0 m\rfloor$. From any observed history before
stopping, the conditional expected number of remaining active dates
with a given slope $3^j\bmod2^\ell$ is at most
$$
         C\big((1+\ell)N2^{-\ell}+\sqrt N\log(2+N)\big).            \tag{4}
$$
Negative powers are read modulo $2^\ell$. The levels giving the slope
form a residue class modulo the order of 3, comparable with $2^\ell$
by the valuation formula. In an interval of length $L$ among the
possible nonzero levels $|j|\le O(N)$ the sum of the hold bounds in
that class is $O((1+\ell)L/2^\ell+\log(2+N))$ for fixed $\ell$ and
large $N$. Count successive powers of 2 dividing members of the
class, separately for the zero residue. Complete the jump signs
after stopping to an ordinary simple walk. The conditional hold
bound applies at the start of each actual visit, and dropping the
restriction to actual visits only enlarges its expected upper bound.
Use the binomial mass bound
$C(q+1)^{-1/2}\exp(-c h^2/(q+1))$ at displacement $h$ after $q$
jumps. Summing in bands of width $\sqrt{q+1}$ and then over
$0\le q\le N$ proves (4).

For fixed $K$, at each active date the conditional distribution of
the next $K$ parities of a pair is a permutation, separately in each
coordinate, of the uniform affine line law on residues modulo $2^K$
with the known slope. Continue the input for $K$ extra dates if
necessary. For slopes $A,B$, the inner product of two such laws,
multiplied by $4^K$, is bounded by
$1+\sum_{\ell=1}^K 2^\ell 1_{A=B\bmod 2^\ell}$, by counting the
solutions of the intersection congruence. Sum the laws over active
dates and divide by $N$. Conditioning at the earlier of two dates
and applying (4) shows that the expected squared norm of this measure,
times $4^K$, has limsup $O((1+K)^2)$. The diagonal vanishes for
fixed $K$. The actual empirical measure satisfies the same estimate
up to an absolute factor. For each word pair the centered indicator
is conditionally centered at the start and measurable after $K$
bits, so its averaged second moment is $O(K/N)$.

Among all pairs of $K$-words, the fraction with mismatch proportion
outside $1/2\pm\eta$ is at most $2e^{-2\eta^2 K}$. Cauchy–Schwarz
bounds the limsup expected empirical mass there by
$O((1+K)e^{-\eta^2K})$. The active interval is a prefix, so replacing
the average of these proportions by the count of mismatches divided
by $N$ costs $O(K/N)$. Send $N$ to infinity, then $K$ to infinity,
then $\eta$ to zero. The count of mismatches minus half the number
of active dates is $o_{\Pr}(N)$ uniformly over partial times by a
fixed fine grid and bounded increments.

### 2b. From ties to actual joins

The conditional covariance of two centered parity increments equals
$(1-2\,1_{\rm mismatch})/4$. Extend after the first grade tie by
independent fresh centered steps in all coordinates. Section 2a gives
quadratic covariations divided by $m$ tending uniformly in probability
to $t I/4$ for this extended vector. The martingale functional central
limit theorem applies since the scaled jumps are bounded by
$\sqrt{r/m}$. Up to the first grade tie this is the original vector.
With distinct limiting starts, the event of strict order up to the
terminal time is a continuity event for independent Brownian motions.
A first collision before the endpoint is followed by crossing almost
surely and there is no atom at the endpoint. Since grade differences
move by at most one, the probability and endpoint claim for no **tie**
follow. For tied limiting starts one can use the next argument directly
at time zero with gap $o(\sqrt m)$.

With probability $1-o(1)$ all residuals through the block stay below
$\exp((C+2)\sqrt m)$ in magnitude by (3) and a union bound. On a
tie with observed residuals within this bound the two arms have
integer displacement of logarithmic size $O(\sqrt m)$. [Pair (P)][pair]
bounds the conditional probability of not joining in the next
$\lfloor\eta m\rfloor$ steps by $O_\eta(m^{-1/4})$ for fixed
$\eta>0$. At time zero with gap $o(\sqrt m)$ the same bound with
an additional $o_\eta(1)$ suffices. The chance of a first tie in
the last $\eta m$ dates tends to zero in the iterated limit by the
Brownian crossing result. This proves both block claims, including
for any convergent sequence of allowed starting data. In particular
the corresponding additive error is uniform on compact sets of
starting positions by subsequences.

## 3. The scale exponent

For increasing starting positions $u$ and increasing endpoints $y$
the Brownian density before collision at time $t$ is
$$
       \det\big[\phi_{t/4}(y_j-u_i)\big]_{i,j=1}^r,                 \tag{5}
$$
where $\phi_v$ is the centered normal density of variance $v$.
This is the reflection formula, obtained by canceling paths under
a transposition after their first collision in the signed sum.
Two consequences for fixed $r$ and integer $A\ge2$ are needed.

1. For starting spread $R\le\sqrt A$ the survival probability to
   $A-1$ is $\le C_r(R/\sqrt A)^{2s_r}$. Translate the first start
   to zero and rescale time to 1. On this bounded set of rescaled
   starts, taking successive divided differences in the determinant
   rows extracts a Vandermonde in the starts. The remaining rows are
   bounded by normal tails times a fixed polynomial in the endpoints,
   integrable after expanding the determinant.
2. For $u$ in a fixed compact subset of the open ordered chamber,
   the probability to survive to $A-1$ and have endpoint divided by
   $\sqrt A$ in any fixed interior ordered box is
   $\gg A^{-s_r}$ for large $A$. The estimate is uniform for boxes
   of fixed small radius about centers in a compact interior set.
   After rescaling, the divided differences in (5) converge to
   the normal derivatives at zero divided by the corresponding
   factorials. Their determinant is a positive constant times a
   Gaussian times the endpoint Vandermonde, by the leading terms
   of these successive derivative polynomials. The initial
   Vandermonde contributes $\asymp A^{-s_r}$.

Here is why these fixed-ratio block limits give genuine power bounds.
Fix $0<\beta<s_r$. At scale $m$ put $R_m$ equal to the grade spread
divided by $\sqrt m$ and $V_m=(1+R_m)^p$ for any fixed $p\ge2s_r$.
On the event of no previous join and residuals at most $\exp(C\sqrt m)$,
for all sufficiently large fixed $A$ and then large $m$,
$$
   \mathbb E[1_{\rm no\ join\ through\ Am} V_{Am}\mid\mathcal F_m]
                       \le A^{-\beta}V_m .                        \tag{6}
$$
In fact if $R_m\le\sqrt A$, the next weight has bounded conditional
moments of every fixed order by the marginal binomial estimates.
Apply Hölder with $q$ large so that $s_r(1-1/q)>\beta$ to the
survival bound of §2 and item 1, using $(1+R_m)$ in place of $R_m$
to absorb the uniform $o(1)$ at fixed $A$. For $R_m>\sqrt A$ the
unrestricted conditional mean weight is at most
$C_p A^{-p/2} V_m$ by the same marginal estimates. Both constants
are independent of $A$ before the choice of a sufficiently large
fixed ratio.

For fixed starting data the exceptional residual event at scale $m$
has probability $O(\exp(-c\sqrt m))$ by (3), while the grade spread
is at most the initial spread plus $m$. Thus (6) iterates with
summable weighted errors on scales $m_0 A^j$, giving survival
$O_\beta(n^{-\beta})$ by using the last scale at most $n$. This
proves (1).

## 4. Attaining the exponent

Take a compact box with nonempty interior strictly inside the ordered
chamber. Track **centered** grades divided by $\sqrt m$ in that box
at geometric scales, and require residuals at most $\exp(C\sqrt m)$.
From any such configuration the probability of returning to the box
at scale $Am$ with no join and with the new residual bound is
at least $c A^{-s_r}$, for large fixed $A$ and then large $m$.
Use §2 and item 2, and (3) for the new bound. The constant $c>0$
is independent of large $A$. Take $A$ so this exceeds
$A^{-(s_r+\eta)}$ for any desired $\eta>0$.

For $X,X+1,X-1$ prescribe $b$ initial zero source bits. The first
arm stays even, the second follows 1 and 2, and the third follows
$-1$ on the low part. The grades become $0,\lceil b/2\rceil,b$.
Residuals are bounded by 2. For general $r$ take an initial all-zero
source prefix of some fixed large length $b$ and use the parity
bijection to pick translates in $[0,2^b)$ with distinct increasing
counts near $0,b/(r-1),\ldots,b$. Residuals are then $\exp(O(b))$.
Distinct final grades exclude any earlier join. In both cases use
the next $b^2-b$ steps and §2 at scale $b^2$ to enter the chosen
box at date $b^2$ with positive probability. The initial centered
positions after the prefix, divided by $b$, have distinct limits.
Taking the block duration divided by $b^2$ tending to 1 instead of
exactly 1 changes nothing in §2. The determinant in (5) gives positive
mass to an interior box, and (3) gives the residual bound for large $b$.

To keep the translates fixed for **all** exponent losses, first fix
one scale ratio giving positive return probability at sufficiently
large scales. Choose $b$ once for that ratio. Return in its boxes
a finite number of times to reach any necessary onset scale for a
second ratio depending on $\eta$. The finite cost can depend on $\eta$.
Iterate the second ratio up to the last scale $m\le n/2$.
Now $n/m\in[2,2A]$. One final block reaches the required centers
of (2) with probability bounded below uniformly in that compact
range by (5), restricting to a smaller interior box if needed.
This proves the lower bound, including its asserted quantifiers.
The residual bound $|B_i(n)|\le\exp(C\sqrt n)$ may be imposed at the
endpoint as well.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[haar]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/HAAR.md
