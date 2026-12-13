# Four arms can lose a power of the logarithm

**PROPOSED, source-qualified written theorem.** The uniform comparison
with the initial Vandermonde in [Triples](TRIPLES.md) cannot hold
for four arms, even when every successive gap goes to infinity
and all intercepts are zero. This gives a limitation on
[Separated grades](../gates/SEPARATE.md).

Use the counted process of [Wide spreads](WIDE.md) with d equal
to four. Denote by H the first-merger coefficient and by
$V(e)=\prod_{i<j}|e_j-e_i|$ the initial Vandermonde as in
[PR 233, VANDERMONDE](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md).
Use its assertions (1) and (2) with the stated inputs. In particular
H is nonnegative, vanishes on a counted merger, is harmonic in
the initial configuration, and satisfies
$$
        H(s)\ll (1+G^2+\log(2+Z))^3
$$
for initial range G and offset statistic Z of WIDE.

Let m tend to infinity, $L=2^m$, $r=\lceil m^{1/3}\rceil$. On the
same binary input X take the four starts $3^{e_i}X$ with
$$
                       e=(0,r,L+r,L+2r).
$$
Then
$$
          \boxed{\quad H(s)\ll V(e)\,(\log G)^{-1/6}.\quad}         \tag{1}
$$
The example uses exact agreement of some short binary experiments
despite a very large grade shift. A second argument is needed to
preserve the loss up to times of order $G^2$.

## 1. The first m dates

Use the auxiliary triple $X,3^rX,3^{2r}X$ of grades $0,r,2r$.
The first actual pair is the first pair of this triple. The
second actual pair is its last pair evaluated at $3^L X$ with
a common grade shift of L. But $3^L\equiv1\bmod 2^m$ by successive
squaring. A counted merger within a pair by date $t\le m$ is
determined solely by the low m input bits. Indeed on each such
prefix, states at a tie have the same slope in the unread input,
so their equality is fixed. Thus on survival of the four arms
through t, **neither adjacent pair** in the auxiliary triple
can have merged through t. An outer-pair merger in that triple
is possible and must not be treated as a merger in the original
configuration.

For $1\le t\le m$ this gives
$$
             \Pr_s(\tau>t)\ll r^3 t^{-3/2}+t^{-1/2}.              \tag{2}
$$
If the triple has no grade tie through $\lfloor t/2\rfloor$,
it also avoids every counted merger there. This costs the first
term by VANDERMONDE (2) for three arms with $B=1+4r^2+\log 2$,
using a trivial bound at small times. Otherwise some adjacent
pair has its first grade equality by that date, since grades
cannot cross without touching. That pair has no counted merger
by t. The second term now follows from
[PR 231, RANGE (5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
at zero initial offset, taking a union over the two adjacent
pairs. These are unconditional bounds. In particular (2) at m
is $O(m^{-1/2})$.

## 2. Quantities to propagate

Write $g_i(t)$ for the actual grades. At date t put
$$
 \begin{split}
  D_1&=|g_1(t)-g_2(t)|,\qquad D_2=|g_3(t)-g_4(t)|,\\
  A_t&=\max_i|g_i(t)-e_i-t/2|,\qquad
  W_t=1+(A_t/\sqrt t)^q+Z_t/t,\qquad q=12,\\
  F_t&=t\,\mathbb E_s[1_{\tau>t}W_t],\qquad
  J_t=\mathbb E_s[1_{\tau>t}D_1D_2].
 \end{split}
$$
Here $Z_t$ is computed in the fresh affine chart. The normalized
offset contraction [PR 231, PAIR (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md)
on each pair gives
$\mathbb E[Z_{t+h}\mid\mathcal F_t]\le C+\rho^h Z_t$ with
$\rho<1$. In particular $\mathbb E_s Z_t\ll1$.

At m we have
$$
                            J_m+F_m\ll\sqrt m .                    \tag{3}
$$
Since $D_i\le r+2A_m$, it suffices to prove this for $F_m$.
The probability term uses (2). For a centered arm increment on
$[a,\min(2a,m)]$ with a a power of two, the q-th moment restricted
to $\tau>m$ is at most $C a^{q/2}\Pr(\tau>a)$ by dropping the
later survival restriction and using the conditional binomial
law. Bound the latter probability by $C m a^{-3/2}$ using
(2). Take q-th roots and sum by Minkowski over these intervals
and the first step. The geometric sum is bounded by
$C\sqrt m\,m^{-1/(2q)}$, proving (3).

## 3. Propagation to the full separation scale

There are fixed large integers $M,C_*$ such that for $C_*m\le t\le G^2$,
$$
 \begin{split}
  F_{Mt}&\le C_M J_t+\tfrac12 F_t,\\
  J_{Mt}&\le J_t+C_M (m/t)^\beta F_t
 \end{split}                                                       \tag{4}
$$
for an absolute $\beta>0$. We prove the two estimates together.
Condition at any surviving prefix at t. Use $h=(M-1)t$ further
dates. The grade spread at t is at most $G+t$ and hence
$1+\log(2+G+t)\ll m$ over this range.

First suppose $Z_t\le h^4$. Use WIDE (1)–(2) on the next block.
The exceptional probability and the sup error divided by
$\sqrt h$ are $O((m/h)^\gamma)$ with an absolute $\gamma>0$,
also accounting for a grade tie followed by survival to h.
On the remaining joint survival event compare the two terminal
absolute gaps with their Brownian counterparts. Drop the Brownian
cross-pair restrictions for upper bounds. Each of the two
independent Brownian pair gaps killed at equality has expectation
equal to the initial absolute gap by stopping the signed
difference in the appropriate orientation. The expected terminal
product on joint Brownian survival is therefore at most $D_1D_2$.

The Brownian probability of survival of both specified pairs
with weight
$1+(\max_i |B_i(h)|/\sqrt h)^q$
is at most $C_qD_1D_2/h$ with a constant independent of M.
Indeed for one pair the center evolves independently of the
gap. At unit time from normalized gap $0\le u\le1$, the
positive-side gap density is the difference of two normals of
variance $1/2$ centered at $\pm u$. It is bounded by
$C u(1+y)e^{-c y^2}$ at $y>0$, by the mean value theorem.
For $u>1$ use unrestricted moments of displacements. Multiply
the two pair bounds.

Let $A'$ be the maximum absolute centered increment in the new
block at its endpoint. It has all conditional moments on the
$\sqrt h$ scale bounded by the marginal binomial laws. Comparing
on joint survival and using Cauchy–Schwarz on the exceptions
therefore gives, with $\beta>0$ chosen sufficiently small,
$$
 \begin{split}
 \mathbb E[1_{\tau>Mt}D_1(Mt)D_2(Mt)\mid\mathcal F_t]
   &\le D_1D_2+C h(m/h)^\beta(1+(D_1+D_2)^2/h),\\
 \mathbb E[1_{\tau>Mt}(1+(A'/\sqrt h)^q)\mid\mathcal F_t]
   &\le C_q D_1D_2/h+C_q(m/h)^\beta .
 \end{split}                                                       \tag{5}
$$
In the first line $D_i(Mt)$ denotes the corresponding new
absolute gap. To see the dependence in that line, each terminal
gap divided by $\sqrt h$ has bounded fourth moment up to a
factor $1+(D_i/\sqrt h)^4$. On the good event its normalized
error from the Brownian comparison is bounded by the sup error.
The second line uses the inequality for the difference of
q-th powers and bounded higher moments. All constants here are
independent of M.

Since $A_{Mt}\le A_t+A'$, the second estimate after multiplication
by $Mt$ gives the first line of (4). Indeed the inherited
displacement term costs at most $C_q M^{1-q/2}tW_t$, the new
error at most $C_q M t(m/h)^\beta$ **if one multiplies the
unweighted error directly**. To absorb the latter term uniformly
we start the iteration at $t\ge C_*m$ with $C_*$ sufficiently
large depending on the fixed M. For the shorter range
$m\le t<C_*m$ we use only (3) and unrestricted moment propagation,
as detailed below. The offset term costs $C+\rho^h Z_t$.
Choose M large, then $C_*$ large, then m large so the sum of
the three error coefficients on $tW_t$ is at most $1/2$.
The first estimate in (5) gives the second line of (4)
using $D_i\le r+2A_t$ and $h\asymp_M t$.

If $Z_t>h^4$, the unrestricted bounds suffice in place of (5).
For the first line of (4) the constant $O_q(Mt)$ is absorbed by
$Z_t$ and the inherited terms have the same contraction.
For the second use
$$
  1+(D_1+D_2)^2/h\ll W_t^{1/2}
                      \ll (m/t)^\beta W_t,
$$
the last inequality following from $W_t\gg t^3$.
Both lines follow on integrating over the surviving prefixes.
Thus (4) is proved in its required range $C_*m\le t\le G^2$.

For precision, increase $C_*$ to an integer. We use (4) only
starting at $t_0=C_*m$. Then (3) also holds at $t_0$ with
a constant depending on $C_*$, by dropping survival beyond m
and using unrestricted conditional moment bounds on the added
interval. On $t_j=M^j t_0$ the quantities $F_{t_j},J_{t_j}$
remain $O(\sqrt m)$. Indeed the first recursion bounds each F
by $F_{t_0}+2C_M\max_{i<j}J_{t_i}$. The second then increases
the running upper bound by at most a factor
$1+C'_M(m/t_j)^\beta$ with summable excess.

## 4. Extracting the coefficient

Stop at the first $t_j\ge G^2$, so $t_j\asymp_M G^2$.
By the upper bound on H at the restart,
$$
 H(s_{t_j})\ll t_j^3 W_{t_j}.
$$
Indeed the range is at most $G+2A_{t_j}$, and
$\log^3(2+Z_{t_j})\ll1+Z_{t_j}$. Harmonicity and vanishing on
mergers give $H(s)\ll t_j^2 F_{t_j}\ll G^4\sqrt m$.
Since $V(e)\asymp G^4 r^2$ and $r\asymp m^{1/3}$, this proves
(1). The loss comes from the common low bits of the two pairs.
We do not determine the sharp loss over four-arm configurations.
