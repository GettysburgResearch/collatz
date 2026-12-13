# Both clocks for several signed affine forms

**PROPOSED written theorem.** Fix nonzero rational numbers
$\lambda_1,\ldots,\lambda_d$ such that
$$
       \lambda_i/\lambda_j\notin 2^{\mathbb Z}3^{\mathbb Z}
                      \quad(i\ne j).                             \tag{1}
$$
Opposite signs always satisfy this condition. Choose v uniformly
from $V$ consecutive integers. Let $a=a_V$ be a positive odd
integer with $\log a/\log V\to A<\infty$ and part outside a fixed
finite set of primes at most $V^{o(1)}$. The choice $a=1$ suffices
for the examples. For real translations $r_i$ set
$$
   y_i(v)=\lambda_i a v+r_i,\qquad x_i(v)=y_i(v)+O(1)>0 ,
               \qquad y_i(v)\asymp aV .                          \tag{2}
$$
The $x_i$ are integers. The translations may change with V and the
rounding errors may depend on v. Use the shortcut map
$T(2u)=u,\ T(2u+1)=3u+2$. Write
$$
    L=\log_2 V,\quad B=\log_2(aV),\quad
    \gamma=\log_2 3,\quad\mu=1-\gamma/2,\quad e(u)=\exp(2\pi i u).
$$

For each i take $|f_i|\le1$ satisfying
$$
          f_i(x)=e(c_i+b_i(x\bmod2)) f_i(Tx)
                         \quad(x>Y),                             \tag{3}
$$
for fixed Y. These functions and both real frequencies can
depend arbitrarily on V. Use $|c_i|\le 1$.
Here is a formula comparing their **simultaneous** mean with
ordinary **separate** averages. Work along any subsequence on
which
$$
   \sqrt L\|(\ell+c_i)\gamma+b_i\|
$$
has a limit, finite or infinite, for every integer $\ell$ and i.
One can always extract such a subsequence. At most one $\ell$
per i has finite limit, by irrationality of $\gamma$. If one i
lacks such an integer then $\mathbb E_v\prod_i f_i(x_i(v))=o(1)$.
Otherwise use these integers $\ell_i$, and set
$$
 u_i=c_i+\ell_i,\qquad
 C_i=\frac1{aV}\sum_{aV<x\le 2aV} f_i(x)e(-u_i\log_2 x).
$$
Then
$$
 \boxed{\displaystyle
    \mathbb E_v\prod_i f_i(x_i(v)) =
       \Big(\prod_i C_i\Big)\,
           \mathbb E_v\, e\Big(\sum_i u_i\log_2 y_i(v)\Big)
              +o(1).}                                           \tag{4}
$$
In particular a nontrivial fixed **rational** pair $c_i,b_i$
modulo one always gives the vanishing conclusion. For invariant
labels of existing natural densities, (4) just gives the
product of those densities. The oscillatory factor is needed
for general real characters. For example the two real start
locations $v,5v$ have deterministic ratio even in the limit.

The inputs are [the angular estimate](SPECTRUM.md),
[PR 230, JOINT][J] and [PR 230, INDEPENDENCE][I] with the
dependencies in those proofs. We use their written estimates
as proposed, including the common binary source arguments,
the rational $S$-adic Subspace Theorem and the synchronization
bounds. The proof for positive slopes and invariant marks is
already in [INDEPENDENCE][I]. Here we retain the two phases
through the count and time matching and allow signed slopes.
In particular (1) does not require independence of initial
binary residues.

[J]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
[I]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md

## 1. Why the high-floor motion permits negative slopes

We use exactly [JOINT (1)–(2)][J] and its conditional convergence
in expected bounded-Lipschitz distance at the critical cell size,
now with (1) of this note. We give the changes to that proof.

* On a short common binary input the odd integer coefficients
  $c'_i$ in JOINT (3) can have either sign. In every pair the
  ratio $\alpha=c'_j/c'_i$ is a rational 2-adic unit outside
  $3^{\mathbb Z}$. The [PR 214 stationary classification](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md)
  is stated for each odd dyadic unit, using no real sign. In
  the exceptional-level exclusion of JOINT §1, apply the
  Subspace Theorem there to $(u3^s,v)$ with signed odd numerator
  u and odd denominator v of $\alpha$. The product of absolute
  values is unchanged in form, and the ratios are still distinct.
  Thus $v_2(\alpha3^s-1)=o(|s|)$ for $|s|\to\infty$ and is finite
  also at every fixed s. The occupation argument and bounded
  martingale CLT in that section give the same independent
  centered normals. In the special case $\alpha=-1$ there is
  no exceptional level even modulo eight.
* In JOINT §2 an individual negative-slope arm has the same
  law as a positive-slope one by reversing v. The simultaneous
  prospective maps use the single grid for $av+1$ as before,
  taking the integer cofactor to start at zero after translating.
  Formula (4) there holds with signed $c'_i$, and the jump count
  is $O(1+|c'_i|3^E)$, where E is the grade spread there. All
  evaluations therefore still use the one grid of [FLOW (3)][F].
  Its approximation and the just-proved short-input comparison
  give independent normal increments for one evaluation per arm.
  All the order, composition, residual and tightness arguments
  of JOINT §3 are single-arm statements or finite unions of
  them. Order here is in the proposed input grade for a
  positive **state**, independent of the order of v. The
  low-degree argument uses precisely the same joint short
  increments and separation of vectors at different dates.
* In JOINT §4 discard a bounded number of endpoints on **both**
  sides if necessary to keep all fixed rounding options positive.
  Splitting by a common denominator and taking off the fixed
  powers of two again gives signed odd factors times powers
  of three. For a single arm the residue comparison and the
  handling of bounded rounding changes are independent of the
  sign by reversal of v. The localization proof by stopping a
  fixed small amount earlier uses no sign.

These changes give all the cited inputs for (2), also on the
subintervals required for localization even though a translation
can then be large relative to the length.

## 2. The common cells and the phase at a counted join

Choose fixed $0<\kappa<1/4$, put $N=\lfloor\kappa L\rfloor$,
$n=N-1$. Stop at the first j with
$3^{Q_j(x_i)}2^{-j} y_i(v)<2^N$. Here $Q_j$ is the count of odd
departures on the first j steps. Define
$$
 t_i(q,v)=\lfloor\log_2 y_i(v)+\gamma q-N\rfloor+1,\qquad
 Z_i(q,v)=3^q2^{-t_i(q,v)} y_i(v)=2^{n+\{\log_2 y_i(v)+\gamma q\}}.
$$
At the stopping grade q these are the elapsed time and linear
prediction. Use [INDEPENDENCE §1][I] with the signed version of
JOINT above. In the present base-two notation, with probability
$1-o(1)$ all arms stop and the absolute errors of their states
relative to $Z_i$ are at most $L^D$ for a fixed D. Before stopping
all true states stay above Y by the nonnegative affine correction.
With
$$
    q_*=(B-N)/(2\mu),\qquad \sigma_\kappa^2=(1+A-\kappa)/(4\mu^3)
$$
the normalized stopping grades $(q-q_*)/\sqrt L$ conditional on
the common v-cell of length
$\lfloor V2^{-N}\exp(-\sqrt L)\rfloor$ converge to independent
$N(0,\sigma_\kappa^2)$ in the mean conditional sense there.
A final partial cell is discarded. In fact the normalized grades
are the centered counts divided by $\mu$ at date fraction
$(1+A-\kappa)/\mu$ up to $o_{\Pr}(1)$, and this is the critical
cell size in JOINT. The change from natural to binary units
rescales both the time parameter and the count normalization.

For each arm the required value at the idealized stopping
grade is
$$
    e(c_i t_i(q,v)+b_i q)\, f_i(\lfloor Z_i(q,v)\rfloor).        \tag{5}
$$
Partition a fixed bounded range of normalized grades into
fixed bins of width at most $\eta$. For a bin, a cell and an
arm require (5) to be constant as q runs through the bin, v
through the cell, and the integer argument through the full
$2L^D$-neighborhood of $Z_i(q,v)$. By the proof of
[INDEPENDENCE (7)][I] the probability of a bad cell for each
arm and bin is $O(\eta/\sqrt\kappa)+o(1)$. Here is the phase check.

Take the first bin grade $q_0$ and maximum time $t_0$ over
the cell and bin. For the sampled v put
$z=\lfloor3^{q_0}2^{-t_0} y_i(v)\rfloor$. Every candidate
integer argument w is
$$
 w=2^e3^g z+c',\qquad e=t_0-t_i(q,v')\ge0,\quad g=q-q_0\ge0,
 \qquad |c'|\le\exp(O(G+\log L)),\quad e,g=O(G),
$$
where $v'$ is the chosen cell location and $G=\lceil\eta\sqrt L\rceil+2$.
Descending instead of increasing $y_i$ does not affect its
variation bound or the domination of z by ordinary interval
laws used in [INDEPENDENCE §2][I]. As there, the first e actual
steps on w produce the arm $3^{g+Q_e(c')}z+T^e c'$.
A simultaneous counted join at j further steps identifies
the final states and the adjusted counts $g+Q_{e+j}(w)$.
All intervening states exceed Y since $j\le\lfloor N/3\rfloor$
and $w\asymp 2^N$. Including the time and count already spent,
the two phase arguments are now
$$
        t_i(q,v')+e+j=t_0+j,\qquad
        q+Q_{e+j}(w)=q_0+(g+Q_{e+j}(w)).
$$
Thus (3) gives exactly the same complex value. The mixed-family
bound used in INDEPENDENCE applies to the entire family in z,
giving the stated bad-cell estimate.

Let $p_L$ denote the probabilities of rounding
$q_*+\sqrt L Z$ down to an integer for $Z\sim N(0,\sigma_\kappa^2)$.
By the fixed-bin substitution of [INDEPENDENCE §3][I] one obtains
$$
 \mathbb E_v\prod_i f_i(x_i(v))
 =\mathbb E_v\prod_i
   \left[\sum_q p_L(q)e(c_i t_i(q,v)+b_i q)
                  f_i(\lfloor Z_i(q,v)\rfloor)\right]+o(1).      \tag{6}
$$
Indeed on good cells the actual phase values are determined by
the bins and cell. For each fixed bin include the bad-cell
indicator as a cell weight in the mean conditional comparison.
The bound on summing over bins is therefore the bad-cell bound
times the **sum** of their limiting probabilities. This avoids
paying for every possible grade. Use the independent normals
also to undo the binning, and finally let bin width go to zero
and the bounded range increase.

## 3. Elimination of the angular profiles

For the notation $F_{i,n}$ and $\theta_i$ of
[SPECTRUM](SPECTRUM.md), the bracket in (6) equals
$$
 e(c_i\log_2 y_i(v))
 \sum_q p_L(q)e(q\theta_i)
      F_{i,n}(\{\log_2 y_i(v)+q\gamma\}).
$$
This follows by substituting $t_i+\log_2 Z_i=\log_2 y_i+\gamma q$.
Apply SPECTRUM §3 as $V\to\infty$ then $\kappa\downarrow0$.
The norm estimates on the circle apply on v as well. The real
pushforward of normalized length by $\{\log_2 y_i(v)\}$ has
uniformly bounded density by (2), and the empirical discrepancy
against that pushforward on arcs is $O(1/V)$. Each angular
profile has variation $O(2^N)$, as does the squared error of a
weighted rotation average from the retained fixed harmonic.
The discretization cost is $O(2^N/V)=o(1)$. If there is no
retained harmonic for one i, (6) therefore tends to zero.

Otherwise (6) equals the product of constants
$$
           \widehat F_{i,n}(\ell_i)
                \sum_q p_L(q)e(q(u_i\gamma+b_i))
$$
times the last expectation of (4), up to an error tending to
zero in the indicated successive limits. To identify these
constants, apply the same calculation to **one** arm on the
full interval $aV<x\le2aV$, with starting weight
$e(-u_i\log_2 x)$. Use cell parameters $L'=B,\ a'=1$ and
the very same N, so $\kappa'=N/B\to\kappa/(1+A)$.
Formula (6) holds with this weight inside both expectations
because its variation within each cell is $o(1)$. The full
interval's Gaussian has identical center and standard deviation
squared $(B-N)/(4\mu^3)$ up to $o(L)$, so the rounded probabilities
differ by $o(1)$ in sum norm by Gaussian scaling. Equivalently use
the exact finite variance $(B-N)/(4\mu^3)$ on both sides of the
comparison, which changes neither fixed-bin argument. The surviving
harmonic cancels the input weight, yielding $C_i$ up to the same
successive-limit error. Telescoping the products now proves (4),
whose two sides are independent of $\kappa$. This calibration
does not assume any regularity of the f's at the small states.

## 4. Curves and varying slopes

For the calibration on one full interval in §3, the intermediate
level satisfies $N/B\to\kappa/(1+A)$, rather than necessarily
$N=\lfloor B\kappa/(1+A)\rfloor$. This is sufficient in §§2–3.
The crossing date divided by B has the prescribed fixed limit,
the centering uses the actual N, and JOINT's conditional theorem
allows cell lengths with the specified limit of log length
divided by B. The Gaussian multiplier and spectrum estimates
likewise need only these limiting ratios.

Under the additional dependencies of [CURVES](../slopes/CURVES.md),
(4) and its vanishing alternative also hold for the entire
population in CURVES (1)–(2), including the option in its §6.
Use the scale parameter of that note in place of $aV$,
put $L=B$ equal to its binary logarithm, and take $A=0$.
For example, on a fixed subinterval away from the endpoints
the four integers
$$
          x,\qquad X-x,\qquad
          \lfloor x^2/X\rfloor,\qquad x+\lfloor x^2/X\rfloor
$$
are admissible. Caution that CURVES (3) itself is only the
invariant-mark statement.

To prove the extension use CURVES §§4–6 through the conditional
Gaussian approximation of the stopping grades. Its cell and
bin calculation uses exactly the representation in §2 above.
In particular the exponents there are the time and count
*differences* $e=t_0-t_i$, $g=q-q_0$, so the counted join
preserves the phases by the same calculation. The upper and
lower derivative bounds in that note give respectively the
variation within a cell and the domination of z used here.
This proves (6). The derivative bounds also justify the two
discrete-to-continuous estimates in §3 by monotonicity.
The individual calibration still uses full intervals. This
gives (4) as stated. The earlier signed rational proof retained
the additional common smooth spacing and used only the
fixed-multiplier inputs.
