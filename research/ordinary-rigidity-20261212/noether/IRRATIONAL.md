# All positive real dilations of ordinary inverse residuals

**Proposed written extension to irrational slopes.** Use the notation
and inputs of [NONRESONANCE](NONRESONANCE.md). For any two fixed
nonperiodic odd positive ternary units a and b and any **irrational**
\(v>0\),
\[
                {\cal L}_{Q_a}(vL_a)\perp{\cal L}_{Q_b}(L_b).          \tag{1}
\]
Combined with the rational result there and the PR226 calibrated
decoder, this leaves only the literal aligned inverse cylinders at
arbitrary positive real dilations. In particular for a fixed such a,
the law of \(\log L_a\) is singular to **every** nonzero translate
of itself. The last assertion uses nonperiodicity at a in the
aligned case.

We retain the large-mass intervals and central-clock bound of
NONRESONANCE. We need a new upper bound on the probability of a
meeting at one slope and an atypical departure clock at the other.
We count early clock deviations using rational approximation, and
later deviations using an envelope of possible states over a short
real interval. Compressing the latter envelope costs a factor
\(O(\sqrt{\log i})\), regardless of the number of slopes and
intercepts that can occur. We never approximate v by a rational
through the full orbit.

## 1. Parameters and clocks on sparse scales

Use the parameters of (3) in NONRESONANCE, taking \(\lambda<10^{-4}\)
and meeting all its other upper bounds. Replace \(n=R^i\) by
\[
   n=n_i=4\log q_i,\qquad n_{i+1}\ge Rn_i,
\]
where \(p_i/q_i\) are reduced continued fraction convergents of
\(\omega=2/v\) along any subsequence with this growth and \(n_1>1\).
Only \(|\omega-p_i/q_i|\le q_i^{-2}\) and coprimality are needed.
We use
\[
 H=e^n,\quad H_-=\exp(n-C_2\sqrt{n\log i}),\quad
 m=\lfloor\lambda n\rfloor,\quad D=\lfloor\kappa\sqrt{n\log i}\rfloor,
 \qquad \sqrt{\lambda}/2\le\kappa\le\sqrt{\lambda}.
\]
Thus \(z_*=D^2/m=(\kappa^2/\lambda+o(1))\log i\to\infty\),
\(z_*=O(\log\log m)\). These are sufficient growth conditions for
[BRACKET](BRACKET.md). In its proof the Stirling loss in the lower
bound is \(O(1+\sqrt{z_*})+o(z_*)=o(z_*)\), and the polynomial
errors in m are negligible at every exponential rate in \(z_*\).

At each of the prescribed thresholds
\(B=2H,H_-,H_0=e^{\delta n}\), for fixed \(0<\delta<1/10\),
the clock bounds (2) of NONRESONANCE hold almost surely eventually
with the sharper errors \(O(\sqrt{(\log B)\log i})\), with absolute
leading constants. Indeed put \(\gamma=1.001,\ N=\log B\) and
\(B_j=\exp(N\gamma^{-j})\). Use the PR222 shell estimate (2)
cited there for all adjacent shells from B down to log height
\(\asymp N^{1/4}\), with \(u_j=C(\log i+\log(j+2))\).
These values are in range for large i since there are \(O(\log N)\)
shells and \(n_i\) grows at least geometrically. The exceptional
probabilities sum over i and j for a large absolute C, at either
fixed root. The errors sum to
\[
   O\left(\sum_{j\ge0}\sqrt{N\gamma^{-j}u_j}\right)
                =O(\sqrt{N\log i}).
\]
The omitted prefix is \(O(N^{1/4})\) by the rough clock law.
This proves both clock bounds, by summing block lengths and
exponent totals. The polynomial remainder and overshoot bounds in
NONRESONANCE are unchanged. Call these requirements the prescribed
clock conditions.

Choose \(C_2\) so the two prescribed crossings \(2H,H_-\) at a
and b have first-hit times \(t,s\) and odd depths \(k,j\) satisfying
\[
                    0\le d=t-s\ll D,\qquad |j-k|\ll D.              \tag{2}
\]
The same conditions will be imposed on candidate a-points x in
\([H,2H)\), whether or not an inverse path through x has x as
last exit. For b use the central test, regularity event \(G_i\)
and central mass estimate (4)–(5) in NONRESONANCE with these
prescribed clock conditions at \(H_-\). That proof carries over.
The short-annulus comparison used \(O(i^{-4})\) exceptions for
errors \(O(\sqrt{\zeta n\log i})\), which still hold. The gap
frequencies and polynomial errors hold without any upper bound
on the ratio of successive heights.

## 2. The meeting test and its binary envelope

Write
\[
            T^r X=3^{Q_r(X)}2^{-r}X+E_r(X)
\]
for the shortcut map and its additive offset. In the first-root
test BRACKET §2 impose also
\[
        E_r(3^h x)\le m^{10}\qquad(0\le r\le m,\ h=0,D).             \tag{3}
\]
This is still a test on the m low bits. Its extra failure probability
for odd Haar x is \(O(m^{-4})\), since for either arm the parities
after the first step are fair, \(E_{r+1}=(3^bE_r+b)/2\) at parity b,
and \(\mathbb E\sqrt{E_r}=O(1)\) by the square-root contraction
\((2^{-1/2}+\sqrt{3/2})/2<1\).
Consequently with \((1+\rho)\kappa^2/\lambda<1\) the intervals
\[
       I_x=[\log(v3^k2^{-t}x)-10/H,\ \log(v3^k2^{-t}x)+10/H]
\]
and their union \(F_i\), with x as in NONRESONANCE §3 and these
additional restrictions, still satisfy (9) there. Indeed the
success lower bound remains \(\gg i^{-\beta_0}\) with some
\(\beta_0<1\), the preceding upper threshold is still below
\(H^{1/3}\), and the prescribed clock conditions are eventual.

Suppose \(\log L_b\in I_x\) on \(G_i\), and write \(y=x_{H_-}\)
for the b-landing. Then
\[
                y=v3^{k-j}2^{-d}x+O(n^C).                           \tag{4}
\]
We will count y on progressions of step \(2\cdot3^l\), with
\(1\le l\le C_6\xi n\) for an arbitrarily small fixed \(\xi>0\)
as in NONRESONANCE §4. For that l put
\[
          Z=\left\lfloor \frac{y}{v3^l}\right\rfloor,\qquad
          r_1=r_2=\lfloor\theta m/2\rfloor .
\]
Here \(\eta,\theta>0\) are sufficiently small as in BRACKET, with
\(\theta<1/10\), and \(\xi\) is chosen afterwards so
\(C_6\xi n\log3\le\nu r_1/2\) for large i. We claim that (4)
and the meeting test imply a condition \({\cal A}_l\) on
\(Z\bmod 2^{2m}\) of Haar probability
\[
                       \ll e^{-(1-\rho)z_*}.                       \tag{5}
\]
The constant can depend on the fixed parameters but is uniform in l.

Indeed for \(h=0,D\), let \(X=3^h x\) and set
\[
            g=l+j-k+h+Q_{d+r_1}(X).
\]
At the aligned date plus \(r_1\) we have
\[
         T^{d+r_1}X=3^g2^{-r_1}Z+O(1)+E_{d+r_1}(X).               \tag{6}
\]
For this, solving (4) gives
\(X=3^{l+j-k+h}2^d(Z+O(1))+O(e^{O(D)})\).
The two resulting errors after applying the linear coefficient
at \(d+r_1\) are \(O(\exp(l\log3-\nu r_1+O(D)))=o(1)\), using
the early prefix condition of BRACKET and (2).
In particular \(g=l+r_1/2+O(D)>0\).

Write \(Z=Z_0+2^{r_1}Z'\) with \(0\le Z_0<2^{r_1}\), and
\(\beta_*=Z_0/2^{r_1}\). At each fixed prefix \(Z_0\) include
**all** integer arms
\[
       3^g Z'+c,\qquad |g-l-r_1/2|\le C_7 D,\qquad
                    |c-3^g\beta_*|\le 2m^{10}
\]
for large fixed \(C_7\). By (3) and (6) these include both
witnesses. After \(r_2\) further dates their effective grades are
within \(C_8D\) of \(l+(r_1+r_2)/2\) and separated by at least
\((1-2\eta)D\), by \(d+r_1+r_2\le 2\theta m\) and the early
prefix condition. The effective grades have a common shift
\(l+j-k\) from the original grades. These witnesses join by
m dates from the new family since they joined by m from x.
Use as \({\cal A}_l\) existence of any such pair in this window,
with separation at least \((1-4\eta)D\) and joining by m.

For precision about the shifted grades and center, apply the
single-base grid argument in BRACKET §3 at fixed \(Z_0\), with
initial burn \(r_2\) in place of s. The initial spread is
\(O(D)\) and the logarithm of the packing weight at center
\(\beta_*\) is \(O(\log m)\). At prefix \(Z'=r+2^u W\) and
effective grade f, subtract \(3^f(r+\beta_*)/2^u\) from the
intercept, exactly as in PR222 mixed affine families. Residuals
at fixed grade have unit spacing and the same digit update.
The expected number of surviving labels at \(r_2\) is therefore
\(O(1+D/\sqrt{r_2})\), by the adjacent-pair argument of BRACKET.
Insert the grid across the shifted window with intercepts nearest
these centers. The polynomial residual bound through
\(\lceil(1+\eta)m\rceil\), the stopped agreement estimate and
the reduction to boundedly many grid pairs apply unchanged.
The grades are \(O(m)\) uniformly in l. The stopped bracket for
one grid pair, without any second base, gives (5), as in the first
bound of BRACKET (3). Only \(r_1+\lceil(1+\eta)m\rceil\le 2m\)
binary digits are needed. This proves the claim.

## 3. Two ways to count the second clock

Write \(\epsilon\) for the central window parameter and let
\(\lambda_0=\epsilon\nu/(8\log2)\). Use the raw dates
\[
   t_0=\lfloor 0.005n/\nu\rfloor,\quad
   t_1=t_0+r_B,\quad r_B=\lfloor\lambda_B n\rfloor,
\]
where \(0<\lambda_B<0.001\) is sufficiently small depending only
on the PR225 constant \(c_5\). Choose \(\delta\) small enough in
terms of \(\epsilon,\lambda\), and as in NONRESONANCE §4 require on
\(G_i\) that \(|k(H_0)-\log H_0/D_0|\le\epsilon D/8\).
This follows eventually from the prescribed clock conditions.
If y is noncentral, the odd count from y to its first odd entrance
through \(H_0\) differs from \(\log(H_-/H_0)/D_0\) by more than
\(7\epsilon D/8\). If also
\[
                  |Q_{t_1}(y)-t_1/2|\le\lambda_0D,                 \tag{7}
\]
then, for \(y'=T^{t_1}y\), the remaining odd count from \(y'\)
must differ from \(\log(y'/H_0)/D_0\) by at least \(\epsilon D/2\).
This is the computation of NONRESONANCE §4 with \(t_1\) in place
of M. The first \(t_1\) states exceed \(H_0\) by the halving bound.

Use the enlarged landing progressions in that section. Explicitly,
compare with a smooth odd source near \(H_-^{1+\xi}\), drop the hit
condition for upper bounds, and retain the odd landing word of
length \(l\le C_6\xi n\) and the band
\[
         2^{-h-1}H_-<y\le 2^{-h}H_-,\qquad 0\le h\le C_9\log n.
\]
The enlargement for each word takes all \(y=y_0+2\cdot3^l r\) in
the band, r in an integer interval. As shown there, the sum of the
enlarged probability costs is \(O(1)\) over all these words and bands,
and the omitted comparison and crossing errors cost \(O(n^{-5})\).
It suffices to bound fractions under the uniform law on every such
progression. Its length is at least \(e^{0.9n}\) for large i.
Below all \(O(e^{-cn})\) errors have some fixed \(c>0\).

### Early deviation

The event
\[
   \max_{u=t_0,t_1}|Q_u(y)-u/2|>\lambda_0 D                           \tag{8}
\]
has probability \(O(i^{-\sigma_1})\) for some fixed
\(\sigma_1>0\) depending only on \(\epsilon,\lambda\).
Indeed y is uniform on odd low residues through \(t_1\) up to
\(O(e^{-cn})\), giving the binomial bounds since
\(D^2/n\ge(\lambda/5)\log i\). We can also discard
\(E_{t_0}(y)>n^{10}\) at cost \(O(n^{-5})\), by the square-root
estimate.

We need (8) **together** with \({\cal A}_l\). Fix any class
\(r\bmod 2^{t_1}\), so the two counts in (8) are fixed. We have
\(Z=\lfloor\omega r+\theta_0\rfloor\), with
\(\theta_0=y_0/(v3^l)\). The low \(2m\) digits of Z are determined
by the cell of the circle partition of mesh \(2^{-2m}\) containing
\((\omega r+\theta_0)/2^{2m}\) modulo one. Along the class the
rotation step is \(\omega 2^{t_1-2m}\). Split into blocks of \(q_i\)
successive terms. Starting at any point, comparison with the
rational step \(p_i2^{t_1-2m}/q_i\) moves each point by at most
\(2^{t_1-2m}/q_i\) on a block. The rational grid has multiplicity
\(\gcd(2^{t_1-2m},q_i)\le 2^{t_1-2m}\). Hence for every cell its
fraction in a full block is at most
\[
              2^{-2m}+O(2^{t_1-2m}/q_i)
                       =2^{-2m}(1+O(e^{-cn})).
\]
Here \(t_1>2m\) and \(t_1\log2<0.03n<n/4\). The final incomplete
block costs \(O(e^{-cn})\) in fraction because the progression
has length at least \(e^{0.9n}\). Thus conditionally on every
class the chance of \({\cal A}_l\) is \(\ll e^{-(1-\rho)z_*}\)
by (5). The joint probability in this case is
\[
                          \ll i^{-\sigma_1} e^{-(1-\rho)z_*}.      \tag{9}
\]

### Late deviation

Assume the complement of (8) and \(E_{t_0}(y)\le n^{10}\).
Put
\[
 q_0=\lfloor t_0/2-D\rfloor,\qquad W=2^{t_0}/3^{q_0}
       =\exp(0.005n+o(n)),\qquad u=\lfloor y/W\rfloor .
\]
Each full cell of index u along the progression has
\(W/(2\cdot3^l)+O(1)\) points. This exceeds \(2^{2m} e^{cn}\)
for large i by the choices of \(\xi,\lambda\). The fraction
satisfying \({\cal A}_l\) **in each full cell** is
\(\ll_v e^{-(1-\rho)z_*}\). Indeed the increasing integer sequence
\(\lfloor\omega r+\theta_0\rfloor\) with repetitions allowed has
bounded multiplicity and image length at most a constant times
the number of terms. Count complete periods of \(2^{2m}\) and
two partial periods with (5). The two clipped endpoint cells may
be discarded at \(O(e^{-cn})\) overall cost.

It remains to bound the fraction of indices u whose cells can
contain **any** late deviation with these early restrictions. From
the definition of W,
\[
              T^{t_0}y=3^a u+c,\quad a=Q_{t_0}(y)-q_0,\quad
                    0\le a\le 2D+2,\quad |c|\le e^{C_{10} D}.       \tag{10}
\]
Here c is integral, with the bound from the fractional part of
\(y/W\) and the offset estimate. Use all the integer arms in (10),
with initial grade a, at the integer variable u. After \(r_B\)
further dates an actual candidate has effective grade f with
\[
                       |q_0+f-t_1/2|\le\lambda_0D                  \tag{11}
\]
by (7). It must have the remaining count deviation already deduced.

The full-cell indices u form a consecutive interval of length
\(J=\exp(0.995n+o(n))\) with endpoints comparable to J. Expose
\(u=u_0+2^{r_B}u'\), \(0\le u_0<2^{r_B}\). For uniform \(u_0\)
the expected number of distinct labels after \(r_B\) dates is
\(O(1+D/\sqrt{r_B})=O(\sqrt{\log i})\), by the same packing and
adjacent-pair estimate as before, now at center zero. In this case
the log initial weight and grade spread are both \(O(D)\), so the
packing burn \(O(D)\) is \(o(r_B)\). Each label is determined by
\(u_0\), including coincidences, because it consists of an effective
grade f and an integer intercept. The actual distribution of \(u_0\)
for uniform u has pointwise weights \(\le 2\cdot2^{-r_B}\).

At fixed \(u_0\) and each label satisfying (11) the endpoint is
\(3^f u'+c'\). The intercept is at most \(\exp(O(D+r_B))\) in
absolute value, more explicitly
\[
        |c'|+1\le (3/2)^{r_B}
           (3^{2D+2}2^{r_B}+e^{C_{10}D}+1),
\]
by evaluating the affine word at \(u'=0\), allowing signed states.
Thus over this whole \(u'\)-interval the endpoint progression has
positive endpoints comparable to its ambient interval length U,
where
\[
          U=3^f 2^{-r_B}J+O(3^f+1),\qquad
          0.8n\le\log U\le1.2n,\qquad 3^f\le U^{c_5}.
\]
The last condition follows from \(f\le r_B+2D+2\) and our choice
of \(\lambda_B\).

As in NONRESONANCE §4 apply the PR225 joint comparison at precision
five to this one progression. The remaining deviation test, with
\(\log(U/H_0)\) replacing \(\log(y'/H_0)\) at \(O(1)\) cost, is
read from the joint output, since all states through the comparison
date exceed \(H_0\). Estimate (12) there with tolerance
\(\epsilon D/3\) bounds the conditional fraction of bad endpoints
by \(O(i^{-\sigma_0}+n^{-5})\) for some fixed \(\sigma_0>0\),
uniformly over all such labels and prefixes. Its proof used only
\(D^2/n\gg\lambda\log i\) and \(D=o(n)\) for these scales.

Sum over labels, taking expectations over \(u_0\). This bounds
the fraction of full cells that can contain a late deviation
by \(O(\sqrt{\log i}(i^{-\sigma_0}+n^{-5}))\). Multiply by the
bound for \({\cal A}_l\) in each cell, using that the progression
point counts of full cells are comparable. The total probability
from late deviations is therefore at most
\[
       O\!\left(\sqrt{\log i}\,(i^{-\sigma_0}+n^{-5})
                    e^{-(1-\rho)z_*}+e^{-cn}\right).                \tag{12}
\]
This step needs no equidistribution of the floor sequence beyond
its elementary multiplicity bound.

## 4. Contradiction

The constants \(\sigma_0,\sigma_1\) are positive uniformly for
\(\kappa\) in the stated range. Choose \(\kappa^2/\lambda\)
strictly below one but sufficiently close to one, then \(\rho>0\)
sufficiently small, so that
\[
   (1+\rho)\kappa^2/\lambda<1,\qquad
   (1-\rho)\kappa^2/\lambda+\min(\sigma_0,\sigma_1)>1 .
\]
Then choose \(\eta,\theta\) and lastly \(\xi\) as above.
By (9) and (12) the enlarged progression estimates, including
their omitted polynomial errors, are summable in i after summing
with the word and band costs. This gives (10) of NONRESONANCE.
Its §5 now proves (1) exactly as written, since the leading
constants in the central mass and meeting interval bounds are
unchanged.

The null sets here may depend on v. The theorem does not assert
a single exceptional set working at once for uncountably many
dilations. It uses the same prior analytic inputs as the rational
case, and is written mathematics rather than a formal certificate.
