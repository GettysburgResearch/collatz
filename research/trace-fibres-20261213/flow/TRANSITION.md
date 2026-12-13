# Independent neighboring labels through the landing transition

**PROPOSED written theorem, source-qualified.** Use
[TRANSLATE](TRANSLATE.md), [HEIGHTS](HEIGHTS.md),
[LAW](../angle/LAW.md), [FLOW §2](FLOW.md), and their inputs.
The grade-bin argument adapts [PR 230, INDEPENDENCE §§1–4][I],
including its [mixed-family estimate][M] and the ordinary
[rotation spectrum estimate][S]. We also use the
[growing-translation merger bound][G].
This note assumes none of the December 11 OpenAI preprints.

## 1. Statement

Use the shortcut Collatz map $T(x)=(3^e x+e)/2$ with e
the parity at two. Take a finite list of bounded complex marks
$f_i$ on the positive integers, **invariant everywhere**, with
ordinary natural means $p_i$. Extend by the first integer
landing to positive rationals of denominator a power of three.
Write $\beta_i=\pi(f_i)=\pi_*(f_i)$ for their odd stationary
means, as in [LIFTS](../angle/LIFTS.md). All logs are binary.
Put
$$
              \gamma=\log 3,\quad\lambda=2-\gamma,\quad
              \mu=1-\gamma/2=\lambda/2.
$$
Take $N\le n\le2N$, $s\in\mathbb R$ fixed and
$L=L(n)=2n+s\sqrt{2n}+o(\sqrt n)$ integral, with the error
uniform on the range. Let the distinct integers $b_i=b_i(N)$
have log sizes $o(N)$ and be fixed across the range. Draw a
uniform integer $2^L\le a<2^{L+1}$.

**Theorem.** With $\Phi$ the standard normal distribution
function,
$$
 \boxed{\displaystyle
   \frac1N\sum_{n=N}^{2N}
    \left|\mathbb E_a\prod_i f_i\left(\frac{a+b_i}{3^n}\right)
       -\prod_i\left(\Phi(s)p_i+(1-\Phi(s))\beta_i\right)\right|
                      \ \longrightarrow\ 0.}                     \tag{1}
$$
Conditioning a on any one class modulo a fixed power of
three gives the same result, uniformly in the class.

Thus (1) is a law for fixed neighboring addresses on the
**critical** scale, where physical size is about
$2^{\lambda n}$ up to a factor exponential in $\sqrt n$.
For the failure indicator, conditional on existence of its
density, every prescribed binary pattern occurs with the
product probability at the displayed mixed parameter,
up to an error tending to zero for all but $o(N)$ depths.
The mixing choices in this statement are separate for each
neighbor. In the case of a single sample compare
[PR 234, CROSSING (2)][C] and LIFTS (3).

The theorem does not prove $p_i=\beta_i$. Its accuracy
does not eliminate a first-trit coefficient of order
$1/\sqrt n$.

## 2. First cut

Rescale so all marks have modulus at most one. Put
$M=\sqrt N$, $B=\lfloor KM\rfloor$, with K a large fixed
constant, and $t=L-B$. Write
$$
       a=2^t v+c,\qquad 2^B\le v<2^{B+1},\quad 0\le c<2^t .
$$
Without trit conditioning these are independent uniform
variables. With the fixed trit condition one can first use
uniform c up to exponentially small total variation error,
then take v in its prescribed class.

For the rational inputs through date t put
$$
           q_i=Q_t((a+b_i)/3^n),\qquad
           Z_i=(2q_i-t)/\sqrt{2n},\qquad r_i=n-q_i .
$$
All parities to that date depend only on c, so a single
Haar binary variable with shifts $b_i/3^n$ gives their
exact law with uniform c. The $Z_i$ approach **independent**
standard normals for all but $o(N)$ depths in the sense of
averaged bounded Lipschitz error.

Here are details for the use of TRANSLATE so close to
exhausting the binary input. In the unconditioned Haar
comparison no second copy is needed. On the part of the
tape from $\eta N$ to $t-\eta N$, with fixed $\eta>0$,
the common depth l at a tie at date j lies between
$\eta N/4$ and $3N$ except on a negligible event by the
marginal fair laws. The real difference at a tie has the form
$$
       (b_{i'}-b_i)2^{-j}3^{-l}+I'_{j}-I_j,
$$
where the I's are the nonnegative word intercepts after
division by $2^j$. Each is bounded by $N^{10}$ with probability
tending to one simultaneously through this tape by the fair
square-root moment estimate of BLOCK §2. The first summand
is negligible. The identity (4) of TRANSLATE holds with
$v$ there equal to j, by numerator transport. Thus its
normal-rectangle and restart proof applies without a bound
on the individual large real states. For each j sum only
over n for which j belongs to the indicated interval.
The band count there uses $l=n-Q_j$ on the first arm.
Consequently the average fraction of ties is $o(1)$
after sending $\eta$ to zero. BLOCK §§4–5 on unequal slopes
and the martingale limit now give the asserted independent
normals. The time $t/(2n)$ tends uniformly to one.

Write
$$
         \rho_i=(2r_i-B)/M
               =-(s+Z_i)\sqrt{2n/N}+o(1).
$$
Restrict first to
$$
   |\rho_i|\le C,\qquad |\rho_i|\ge c_0,\qquad
                        |\rho_i-\rho_j|\ge c_0\quad(i\ne j),       \tag{2}
$$
with $C$ large and $c_0>0$ small. The lost mass in upper
limit is arbitrarily small, by the continuous limiting
laws. Take K sufficiently large depending on C.
All $r_i$ are positive. With the intercept bound the
actual states after this cut are
$$
          x_i(v)= v/3^{r_i}+c'_i,\qquad
          c'_i=(c+b_i)2^{-t}3^{-r_i}+I_{i,t},\quad
                         |c'_i|\le 2N^{10}.                        \tag{3}
$$
They have denominator dividing $3^{r_i}$ and numerator
residue $U_i=2^{-t}(a+b_i)\bmod3^{r_i}$. The latter follows
because each odd departure at positive depth multiplies
the numerator by $2^{-1}$ modulo the new power of three.
The early cut and (2) depend only on c.

We will prove that, given any such early data, the
expectation over v is approximated by
$$
             \prod_{\rho_i<0}p_i\ \prod_{\rho_i>0}\beta_i            \tag{4}
$$
in the successive limits specified below. This will prove
(1) by §2 and the sign test $Z_i>-s$ for $\rho_i<0$.

## 3. Independent grades to a small physical scale

Fix $R=\max r_i$. Split v by $v_0=v\bmod3^R$. The class
weights are uniform up to exponentially small total variation
error on the allowed classes, since
$$
                (B-\gamma R)/M=\mu K+O(C+1)>0.
$$
Now $v=v_0+3^R z$ and the slopes in z are $3^{R-r_i}$.
The $U_i$ are fixed within this row. When $v_0$ is uniform,
each is marginally uniform at its depth, possibly in a
specified class of bounded precision. The densities with
respect to the unrestricted uniform measures are thus
bounded by a fixed constant.

It suffices to work along any subsequence on which all
$\rho_i$ converge subject to (2). In formulas using limits
write $\bar\rho_i$ for these limits. Set
$$
 l=\lim(B-\gamma R)/M,\quad E_i=\lim(R-r_i)/M,\qquad
 y_i(v)=v/3^{r_i},\quad W_i=B-\gamma r_i.
$$
The $E_i$ are distinct and $W_i/M\to l+\gamma E_i$.
Choose $0<\epsilon<c_0/4$ small and put $P=\lfloor\epsilon M\rfloor$.
Stop each arm at the first j such that
$$
                 3^{Q_j(x_i)}2^{-j} y_i(v)<2^P .
$$
The last departure is even. Write the time and grade as
$\tau_i,g_i$. Except on a vanishing set the stops occur, and
$$
 \begin{split}
   \tau_i&=T_i(g_i,v),\qquad
          T_i(g,v)=\lfloor\log y_i(v)+\gamma g-P\rfloor+1,\\
   Y_i(g,v)&=3^g2^{-T_i(g,v)}y_i(v)
                     =2^{P-1+\{\log y_i(v)+\gamma g\}},\\
   |T^{\tau_i}x_i-Y_i(g_i,v)|&\le M^D                                \tag{5}
 \end{split}
$$
for fixed D. Indeed [HEIGHTS](HEIGHTS.md) applies through
slightly past $t_i^*=(l+\gamma E_i-\epsilon)/\mu$ in units
of M. It gives tight grade fluctuations and the polynomial
intercept bound. The linear factor at the crossing is
exponentially small, so (3)'s error is harmless.
By the same comparison $\tau_i/M\to t_i^*$, and
$$
      \frac{g_i-g_i^*}{\sqrt M}\Longrightarrow
                \mathcal N(0,\sigma_i^2),\qquad
      g_i^*=(W_i-P)/\lambda,\qquad
             \sigma_i^2=t_i^*/(4\mu^2).                           \tag{6}
$$
Use (5) to substitute the time in the centered grade,
as in [INDEPENDENCE §1][I]. The limits are independent.

More precisely partition each z row into intervals
of length $\lfloor 2^{B-\gamma R-P-\sqrt M}\rfloor$ up
to a negligible boundary piece. The conditional probabilities
in (6) on these cells have vanishing **mean absolute**
errors for any fixed finite set of products of bins.
This is HEIGHTS §1 with $l_0=l-\epsilon$ at the limiting
times. The passage from the varying stopping times in (5)
to deterministic times uses unconditional tightness, so its
truncated error also vanishes on averaging over cells.
All these estimates hold uniformly in $v_0$ by the
translation uniformity of HEIGHTS. The stopping estimate on
the overshoot may use the unconditional assertion through
slightly later times.

In any fixed bounded standardized range of g in (6),
$$
          r_i-g=(\rho_i M+P)/\lambda+O(\sqrt M).                  \tag{7}
$$
For $\rho_i<0$ the state is already an integer. For
$\rho_i>0$ there is a positive remaining displayed depth
$d=r_i-g$ and its fractional part is fixed by
$2^{-T_i(g,v)}U_i\bmod3^d$ divided by $3^d$.
The extra information in the second case must be retained.

## 4. Removing the dependence of the grades on v

Fix a large bounded range for (6), then a finite partition
of it on each arm into intervals of length at most $\eta>0$.
For a fixed arm, cell and bin, consider all positive
rationals within $2M^D+3$ of $Y_i(g,v')$ for the listed
integer grades and $v'$ in the cell, with the prescribed
fractional part in (7), or zero fractional part on the
integer side. Call the cell bad for that bin if the mark
is not constant on this entire list. We claim that at
fixed $K,\epsilon$, the conditional probability over
the z row of such cells is
$$
                    O(\eta/\sqrt\epsilon)+o(1) .                 \tag{8}
$$
The constant may depend on the fixed data and the grade
cutoff, and the bound is uniform over the bins. The
following is the extra check needed for rational arguments
in [INDEPENDENCE §2][I].

Let $g_0$ be the least listed grade and $t_0$ the greatest
$T_i(g,v')$ over the bin and cell. Put $G=\lceil\eta\sqrt M\rceil+2$.
Then $0\le g-g_0\le G$ and $0\le t_0-T_i(g,v')\le 2G+2$.
For the sampled v itself put
$$
       z_*=\lfloor 3^{g_0}2^{-t_0}y_i(v)\rfloor+\theta_*,
$$
where $\theta_*=0$ for the integer side. Otherwise use the
fractional part given by $2^{-t_0}U_i$ at depth $r_i-g_0$.
Every candidate on the list has the form
$$
                 2^e3^b z_*+j,\qquad
       0\le e\le2G+2,\quad 0\le b\le G,\quad
                    j\in\mathbb Z,\quad |j|\le2^{O(G+\log M)} .   \tag{9}
$$
Indeed $e=t_0-T_i(g,v')$ and $b=g-g_0$ transport the
fractional part **exactly**. The variation of the linear
argument at $g_0,t_0$ across the cell is $O(2^{-\sqrt M})$.
This proves (9), including the size bound.

There are at most a bounded number of possible $t_0$
over the whole row at a given bin, by the factor-two
range in v. For each, $\theta_*$ is constant on the row.
The integer part of $z_*$ ranges over an interval of length
$J\asymp 2^{B-\gamma r_i+\gamma g_0-t_0}$ between scales
$2^{P-O(G+1)}$ and $O(2^P)$. Its point probabilities
are $O(1/J)$ after dropping the condition selecting $t_0$,
by the uniform progression in v and
$2^P\ll 2^{B-\gamma R}$. Thus the low $\lfloor P/3\rfloor$
binary digits of $z_*$ are dominated by a bounded multiple
of uniform, also with the fixed fractional part.

Apply e steps to the candidates (9). The resulting affine
arms have slopes $3^{b+Q_e(j)}$ on $z_*$ and integer
offsets $T^e(j)$, by the signed affine formula. The grade
spread and log total residual weight are $O(G+\log M)$.
The [mixed-family joining estimate][M] used in [I, §2][I]
bounds failure of **simultaneous** joining on the next
$\lfloor P/3\rfloor$ bits by
$O((G+\log M)/\sqrt P)$ on Haar input. The same test
applies to $z_*$ by the digit domination: at equal
effective grades the common input cancels, so equality
of states is decided by the finite parities. We can
include formal signed candidates in that test. The actual
listed states are positive and their marks agree when
they join. This proves (8).

Consequently we can use any representative mark for
each bin and cell. The chance of a bad cell in the
**selected** bin is bounded by summing the bound (8)
with the Gaussian probabilities of the bins, plus $o(1)$,
by the conditional assertion after (6). We may now
replace the grades by independent rounded normals of
centers $g_i^*$ and standard deviations $\sigma_i\sqrt M$,
independent also of the input. Reversing the bin and
cell approximation for those independent choices costs
the same error. We may ignore choices outside the retained
range at their Gaussian tail cost.

For clarity, after this replacement take an independent
real w uniform on $[2^B,2^{B+1})$ and couple v on each row
by quantiles to within $O(3^R)$. Equivalently use the common
continuous parameter to sample the z row. Replacing v by w
in (5) changes $T_i(g,v)$ with probability $o(1)$ uniformly
for a deterministic g, since the logarithmic phase has
bounded density. Away from that boundary the change in
$Y_i$ is $O(2^{P+\gamma R-B})=o(1)$. Thus within the
tolerance already allowed in (8) we can use
$\lfloor Y_i(g,w)\rfloor$ on the integer side. On the
other side take this floor plus the representative in
$(0,2]$ of the required odd numerator at the indicated
depth, divided by the displayed power of three.
Its difference from $Y_i$ is at most two. The floor in
this construction is independent of $v_0$.

## 5. Averaging independent normal choices

For $\rho_i<0$ the conditional grade average at w is a
Gaussian average over shifts $\gamma g$ of the logarithmic
profile of $f_i$ on octave $P-1$. Its difference from
$p_i$ tends to zero in second norm in the successive limits
$N\to\infty$, $\epsilon\downarrow0$, at fixed K. This is
the [ordinary spectrum consequence][S] as applied in
[INDEPENDENCE §4][I]. The width divided by $\sqrt P$ is
asymptotic to $\sigma_i/\sqrt\epsilon$, diverging as
$\epsilon$ decreases. The initial phase has bounded
density.

For $\rho_i>0$ abbreviate $d=r_i-g$ and
$u=2^{-T_i(g,w)}U_i\bmod3^d$. At fixed w and g the
mark can be replaced by its value at the odd representative
of u divided by $3^d$, losing $O_{c_0}(\sqrt\epsilon)+o(1)$
in mean over $v_0$, allowing dependence on the fixed trit
condition. This is the comparison of [LIFTS §3 (6)](../angle/LIFTS.md)
with translate at most $2^P$. In detail, the binary residues
of the representative through $\lfloor d/3\rfloor$ digits
are uniform conditioned on oddness up to exponentially small
error on the unrestricted grid, by direct counting. A fixed
integer translate of size at most $2^P$ fails to merge with
equal grade with probability $O(\sqrt{(1+P)/d})$ by [G],
using Haar and then restricting to odd. At a merger the
marks agree by invariance. The bounded density of $U_i$
allows the restriction to any of the fixed trit classes.

For this last average write $H_d^0(u)$ for the mark of
the compact representative, now **including nonunits**.
For unrestricted uniform $U_i$ couple the trits at all
depths. Its valuation k has law $2/3^{k+1}$ until truncation.
At fixed k and $d>k$ the mark is exactly
$H_{d-k}(2^{-T_i(g,w)}U_i/3^k)$ with unit input, by
invariance. Here the notation on the right uses $H$ of
LAW with the odd restriction of $f_i$. Its limiting mean
is $\beta_i$. For two grades g and g' in the retained
range the depth difference is $-(g'-g)$ and the change in
rotation exponent is $-\gamma(g'-g)+O(1)$. By the nearby-depth
comparison of FLOW §2, at one common depth their relative
rotation is therefore
$$
                   \lambda(g'-g)+O(1).
$$
The sign is immaterial. For the second norm of the
centered Gaussian average, [LAW (2)](../angle/LAW.md)
and bounded convergence now give the following upper
bound in the limit on unrestricted trits:
$$
    \operatorname{Var}_{\pi_*}(f_i)\,
     \mathbb E\operatorname{erfc}\left(
       \frac{\lambda |Z-Z'|}{\sqrt{8(\bar\rho_i+\epsilon)/\lambda}}
                                  \right),                       \tag{10}
$$
for the **squared** norm, where $Z,Z'$ are independent
normals of variance $\sigma_i^2$ and mean zero. One can
first truncate k and the two normalized grades and then
remove the tails. The formula is uniform in w by the
bounded rounding error in the difference of the rotations.
For fixed trit restrictions multiply the centered squared
error bound by the fixed density constant. Since
$\sigma_i\asymp\sqrt K$ for K large, (10) tends to zero
as K increases, uniformly for (2) and small $\epsilon$.

The grade choices are independent, so the conditional
expectation is now a product of these single-arm averages
at the shared $w,v_0$. By boundedness, replace them by
their means one at a time. This gives (4). The order of
limits is N first, followed by removing the bin mesh and
the grade cutoffs at fixed $\epsilon,K$, then
$\epsilon\downarrow0$, then $K\to\infty$, finally removing
(2) by increasing C and decreasing $c_0$. Uniformity
over the early data with (2) follows by taking subsequences
on the compact parameter ranges in §3. No rate of the
Subspace Theorem is needed.

## 6. Remaining issue

The neighboring labels can be asymptotically independent
while their common mixture has any value allowed by the
two marginal probabilities. To infer the conjecture one
would need additional information, for example a sharp
bound on the **difference** between the trit classes at
the smaller scale in CROSSING. A class of growing trit
precision cannot be inserted in §5 by the bounded-density
argument.

[I]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[M]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[G]: https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md
