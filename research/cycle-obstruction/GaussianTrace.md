# Asymptotically uniform trit differences at the full denominator

**Explore · PROPOSED, source-qualified.** For a fixed ratio strip
and a growing mean class size, we improve [PairTrace (2)][pt] to
**relative error tending to zero**, uniformly over all residues.
For one word this gives asymptotic uniformity in mean square.
The proof also identifies the Gaussian distribution of the real
lift at the scale where it fluctuates. In particular it distinguishes
two questions. How many pairs agree modulo $D$? How far apart are
their actual weighted sums when they do agree?

We use the notation and hypotheses of [PairTrace][pt], its trace
formula and upper bounds, including their finite irrationality
exponent input. The proof of the lower bound here is independent
of its steering argument.

## 1. Statement

Let $k\to\infty$, $F$ be fixed and assume
$$
                     Q=\frac{3^k}{2^n-3^k}\longrightarrow\infty .
$$
For a trit word $b$ write $W(b)=\sum_i b_i L_i$ and let
$$
             \tau^2=\frac4{3D^2}\sum_{i<k} L_i^2 .
$$
Take two words $b,b'$ as in PairTrace with $m=o(\sqrt k)$
prescribed digits, at most one per date. Then
$$
 \boxed{\displaystyle
    \Pr(W(b)-W(b')\equiv a\bmod D)=\frac{1+o_F(1)}D
                                  \quad\text{for every }a.}     \tag{1}
$$
Here the convergence is uniform over all data along sequences with
these bounds on $m,Q$. Complementation as in PairTrace gives the
same conclusion for sums. For unpinned words, condition on **any**
one residue $a$ of the difference. Under each such condition,
uniformly,
$$
                  \frac{W(b)-W(b')}{D\tau}
                         \ \Longrightarrow\ \mathcal N(0,1).     \tag{2}
$$
The normalizing constant is exactly the standard deviation for
the unconditioned difference of the real lifts.

Write $N_a$ for the number of single words giving residue $a$.
In particular
$$
              \boxed{\displaystyle
        \frac1D\sum_{a\bmod D}(N_a/Q-1)^2=o_F(1).}              \tag{3}
$$
We give a joint version with the single-word real lift in §6.
The assumption on $Q$ includes all sequences of primitive positive
ordinary cycles in a fixed ratio strip with $k\to\infty$. Indeed
$Q\asymp_B M/k$ on such cycles with odd states in $[M,BM]$,
as recalled in [PairTrace §1][pt]. To see $k=o(M)$, use
$l=\lfloor\log_2 M\rfloor$ steps of the shortcut
$T(2u)=u,\ T(2u+1)=3u+2$. All states are at least $M$. If $q$
steps depart from odds then
$M\le BM(3+1/M)^q/2^l$, so $q\ge .6l$ eventually. Each parity
word identifies one residue modulo $2^l$ by successively lifting
one bit (the numerator multiplier is odd), with $O_B(1)$
representatives in the strip. The binomial upper tail gives
$k=o(M)$ since the odd states are distinct.

## 2. Mean conditional variance and the exceptional locations

For (1) choose the cut satisfying [PairTrace (10)][pt], rotating
the lattices as well as the pins. This only permutes the labels of
residues and preserves the trace. Without pins keep the original cut
for (2). Increase $F$ to $F^2$ if needed. Use the reverse-ordered
$Z_j,B_j,Y_j=Z_j/B_j$ of [PairTrace §3][pt], starting at $s$.
The martingale increments on free steps have conditional variance
$$
                 w_j I_j,\qquad w_j=\frac{2}{9B_j^2},
$$
where $I_j=1$ on active steps and zero otherwise, including pins.
Activity is decided by the state just **before** step $j$.
Set
$$
            \sigma^2=\frac{2}{3k}\sum_{j=1}^k w_j
                       =\frac4{27k}\sum_{j=1}^k B_j^{-2}.
$$
Here and below $\sigma$ can vary with the calendar and stays
between two positive constants depending only on $F$.

**Variance claim.** Fix $A>0$ and $0<h\le1$. Partition
$[-A Q\sqrt k,A Q\sqrt k]$ into intervals of length $h\sqrt k$
with a possible shorter last piece. On all but $o(Q)$ intervals,
uniformly for all starting lattice points $s$ there,
$$
          \frac1k\sum_{j=1}^k w_j I_j-\sigma^2
                          \ \longrightarrow\ 0
                               \quad\text{in probability}.       \tag{4}
$$
The exceptional intervals can depend on the target residue and
on the calendar. We prove this by combining an occupation estimate
for active steps with the arithmetic spacing of entirely silent
runs.

Let $p_j(z)=\Pr_s(Z_j=z)$. For every $s$ we have
$$
       \sum_{j=1}^k\ \sum_{z\ \mathrm{active\ at}\ j}
                              p_{j-1}(z)^2\ll_F \sqrt k .       \tag{5}
$$
Take an independent copy of the path with the same start. At
each free step, condition on both pasts. By convexity the expected
absolute difference of the two normalized coordinates is
nondecreasing. When they agree at an active input, this conditional
increase is at least $4/(9F)$ by the two possible roundings.
Each pin can decrease the expected absolute difference by at most
$2F$. The final expectation is $O_F(\sqrt k+m)$, by the martingale
second moment for the free increments and the total magnitude of
the pinned increments. Summing proves (5).

We may restrict attention to paths with
$$
             \max_{0\le j\le k}|Y_j-s|\le R\sqrt k,\qquad
                R=\min(Q^{1/4},(\log k)^{1/8}),                 \tag{6}
$$
since the complementary probability tends uniformly to zero by
the martingale maximal inequality and the pin budget.

## 3. Short blocks, sparse bad starts and silent runs

Let $l=\lfloor(\log_3 k)/4\rfloor$ and
$H=\lceil C_0\log k\rceil$ for a large fixed $C_0$.
For $0\le t\le k-l$ omit the starts within $H$ of the initial
time and those with any pin in steps $t-H+1,\ldots,t+l$.
Only $o(k)$ are omitted. For a remaining $t$ define
$$
 f_t(z)=\Pr\left(
  \left|\sum_{j=t+1}^{t+l} w_j(I_j-2/3)\right|>\epsilon l
                    \ \middle|\ Z_t=z\right),
$$
using the kernel from that state, for any fixed $\epsilon>0$.

**Uniform residue experiment.** As a function on the input lattice,
$f_t$ is periodic with period $3^l$ and its mean over that period
is $O(\exp(-c_{\epsilon,F}l))$. Indeed fix all the independent free
trits used for these $l$ updates in (3) of PairTrace. A shift
of the initial state by $3^v b$ for integer $b$ leaves all rounding
decisions unchanged for $v$ steps and shifts the resulting state
by $2^a b$, where $a$ is the sum of the first $v$ exponents.
Consequently each successive lift of the input modulo $3^{v+1}$
from modulo $3^v$ permutes the next three remainders. Exactly two
give an active update. Thus for a uniform starting residue the
indicators are independent with mean $2/3$, even with the chosen
trits fixed. Apply the bounded independent summands inequality,
then average over the chosen trits. In particular, for any interval
of length $O_F(R\sqrt k)$ on that lattice,
$$
                \sum_z f_t(z)^2\ll_{\epsilon,F}
                     R\sqrt k\; k^{-c'_{\epsilon,F}} .           \tag{7}
$$
Use $0\le f_t\le1$ and cover by complete periods.

**A recent active step.** Suppose the most recent active step
through $t$ occurred at $j=t-v$ with $0\le v<H$. For a given
state $z$ just before $j$, at most two inputs $z'$ at time $t$
are then possible. There are two possible roundings followed by
$v$ exact multiplications. Conversely, for given $z'$ there
are $O_F(1)$ possible $z$, by reversing those exact multiplications
and the one rounding. On paths satisfying (6) restrict $z'$ to
the interval $B_t[s-R\sqrt k,s+R\sqrt k]$.

For this fixed $v$, bound the sum over $t$ of the probabilities
of a bad block with this recent activity and (6). For an upper
bound keep the indicated interval restriction at $t$ and drop any
future restrictions from (6). By the Markov property the sum
is bounded by
$$
                     \sum_{t,z,z'} p_{t-v-1}(z) f_t(z')
$$
over the pairs above, with $z$ active. Cauchy, (5), (7) and the
bounded multiplicities bound this by
$$
              O_{\epsilon,F}\big(k R^{1/2}
                                    k^{-c'_{\epsilon,F}/2}\big).
$$
This is still $o(k)$ after summing over $v<H$.

**Entirely silent history of length $H$.** The $H$ updates
immediately preceding $t$ are now exact. Any two such paths at
time $t-H$ differ by an integer divisible by $3^H$, since they
end on the same lattice at time $t$ and only powers of two occur
in the numerator. Distinct final values at $t$ must therefore
differ by at least $3^H/F$. On all paths considered in (6),
throughout the full start range, the absolute values are bounded
by $F(AQ+R)\sqrt k$. Take $C_0$ large enough using the polynomial
bound on $Q$ from PairTrace §3. For each $t$ there is then
**at most one** possible final value of a fully silent run in
this range. Its normalized value is fixed independently of $s$.
By (6) it can matter for only $O_h(R)$ start intervals, at
distance at most $R\sqrt k$. Summed over all $t$ the number of
such incidences is $O_h(kR)=o(kQ)$. Thus, discarding $o(Q)$
intervals, the number of relevant $t$ per remaining interval is
$o(k)$, uniformly. For instance discard those with more than
$k\sqrt{R/Q}$ incidences.

Combining the cases and adding the exceptional paths in (6),
the expected number of bad blocks is $o(k)$ uniformly on the
remaining intervals for each fixed $\epsilon$. The discarded
intervals do not depend on $\epsilon$. Average the length-$l$
block sums over all starts, counting the omitted starts at
bounded normalized cost. Every date except $O(l)$ end dates
appears $l$ times. The expected absolute error in (4) is at
most $\epsilon+o(1)$. Let $\epsilon$ tend to zero to conclude
(4).

## 4. From martingale normality to a diagonal estimate

On all the retained intervals, uniformly over their starting points,
$$
               \frac{Y_k-s}{\sigma\sqrt k}
                        \ \Longrightarrow\ \mathcal N(0,1).     \tag{8}
$$
For detail, set the pinned increments to zero and divide all
free increments by $\sigma\sqrt k$. The resulting martingale
differences $V_j$ are bounded by $C_F/\sqrt k$ and the sum of
their conditional variances tends in probability to 1 by (4).
For each fixed real $u$, the conditional characteristic factors
$\psi_j=\mathbb E(e^{iuV_j}\mid\text{past})$ are
$1-\tfrac12u^2\mathbb E(V_j^2\mid\text{past})+O_{u,F}(k^{-3/2})$.
Their product tends in probability to $e^{-u^2/2}$, while
$\prod_j(e^{iuV_j}/\psi_j)$ has mean one and bounded absolute
value. This proves characteristic function convergence. The pins
contribute $o(1)$ to the scaled sum. The continuous normal limit
gives uniform convergence of distribution functions, since the
argument works along every sequence of retained starts.

For a full retained interval $I=[s_0,s_0+h\sqrt k)$ write
$z=s_0/(Q\sqrt k)$ and use $I$ also for its lattice points. Define
$\varphi_b$ to be the centered normal density of standard deviation
$b$. Since $Z_k=\lambda Y_k$ and $\lambda-1=1/Q$, (8) gives,
uniformly for $s\in I$,
$$
               K(s,I)=h\,\varphi_{\lambda\sigma}(z)
                               +O_F(h^2)+o(1).                  \tag{9}
$$
Here $h,A$ are fixed as $k$ grows. By [PairTrace (5)][pt] this
gives a lower estimate for the trace on $I$. For the upper bound
let $s_*$ be the least lattice point in $I$. For $s\in I$, the
nonnegative minors in PairTrace §2 imply
$$
   K(s,s)\,K(s_*,(s,\infty))
                \le K(s_*,s)\,K(s,(s,\infty)).
$$
The right tail for $s_*$ is bounded below by a positive constant
depending on $F,A$, by (8) and $|z|\le A$. The two tail
probabilities differ by $O_F(h)+o(1)$ by the same estimate.
Summing over $s$ and applying (9) at $s_*$ now gives
$$
             \sum_{s\in I} K(s,s)=
                     h\,\varphi_{\lambda\sigma}(z)
                                   +O_{F,A}(h^2)+o(1).          \tag{10}
$$

## 5. Assembling the trace

The trace contribution of any one discarded or incomplete interval
is $O_F(1)$ for large $k$. Use the common trit coupling of
PairTrace §5. The number of fixed inputs in the interval is at
most one plus its number of surviving adjacent gaps, whose
expectation is $O_F(h)$ by (11) there. Thus all discarded
intervals together cost $o(Q)$ for fixed $h,A$. The trace outside
the full range $[-A Q\sqrt k,A Q\sqrt k]$, for $A\ge1$, is
$O_F(Qe^{-c_F A^2})$ by the plateau assignment and tail estimate
in PairTrace §6. Indeed the plateau endpoints assigned there
are at least as far from zero as the corresponding fixed points
and $1-1/\lambda=1/(\lambda Q)$.

Divide by $Q$ and sum (10). The Riemann sum for the density has
mesh $h/Q$. The aggregated error on the bounded range after
division by $Q$ is $O_{F,A}(h)+o(1)$, since there are $O_A(Q/h)$
terms. The same reasoning holds on any fixed subinterval in the
coordinate $s/(Q\sqrt k)$. First let $k\to\infty$, next $h\to0$
and finally $A\to\infty$. We obtain
$$
     \operatorname{tr}K=(1+o(1))Q,\qquad
     \frac{1}{\operatorname{tr}K}
          \sum_{s\le x\lambda\sigma Q\sqrt k} K(s,s)
                                =\Phi(x)+o(1),                  \tag{11}
$$
where $\Phi$ is the standard normal distribution function.
This also follows by taking subsequences on which
$\lambda\sigma$ converges, as it ranges over a compact subset of
$(0,\infty)$. Equation (1) follows from [PairTrace (4)][pt].
For the original cut, $B_j=\lambda/r_{k-j}$, hence
$(\lambda\sigma Q\sqrt k)^2=\tau^2$ by substitution. Each
diagonal start is $s=(W(b)-W(b'))/D$, so (11) proves (2).

## 6. A single word and its real lift

For this section use one uniform trit word $b$. Put
$$
        X=\frac{W(b)-\sum_i L_i}{D\tau/\sqrt2},\qquad
        \nu_a(f)=D\,\mathbb E\!\left[
               {\bf1}_{W(b)\equiv a\bmod D} f(X)\right].
$$
For every fixed real $t$, with $f_t(x)=e^{itx}$, we have
$$
    \boxed{\displaystyle
     \frac1D\sum_{a\bmod D}
                 |\nu_a(f_t)-e^{-t^2/2}|^2=o_F(1).}           \tag{12}
$$
Indeed each summand of the standardized independent sum $X$
has size $O_F(k^{-1/2})$, by (1) of PairTrace, and the
variances sum to one. Thus $D^{-1}\sum_a\nu_a(f_t)$ tends
to $e^{-t^2/2}$, for example by the characteristic function
expansion in §4. The second moment
$D^{-1}\sum_a|\nu_a(f_t)|^2$ equals
$$
      D\,\Pr(W(b)-W(b')\equiv0\bmod D)
           \ \mathbb E\!\left[e^{it(X-X')}\mid
                             W(b)-W(b')\equiv0\bmod D\right]
$$
for two independent copies. This tends to $e^{-t^2}$ by (1)
and (2). Subtract the square of the limiting mean.
Taking $t=0$ proves (3).

For example, a proportion $1-o(1)$ of residues have
$N_a=(1+o(1))Q$ along any such sequence. Also the total
variation distance of the single-word residue law from
uniform tends to zero by Cauchy. Neither statement specifies
**which** residues are exceptional. In particular (12) is not
a pointwise estimate for the class zero of one word. The
existence of a nontrivial ordinary positive cycle remains open.

[pt]: PairTrace.md
