# A stronger moment for strings below a grade barrier

**PROPOSED written theorem.** The two inputs are
[CLOCKS](CLOCKS.md), especially its modification of the
[PR 231, PRESSURE][P] limit argument, and
[MASKS](MASKS.md). The latter gives a short description of
a lift label when one knows cells of the two adjacent phases.
Here the cost of this description also controls label lists
**without the starting phase**. This allows recovery of
whole intervals preceding sufficient real expansion.

## 1. The estimate

Use $p,v,q_*,\theta,\alpha_0$ as in [MASKS (1)](MASKS.md).
Fix any $\beta$ with $p<\beta<\alpha_0$. Read independent
Bernoulli-p bits from the output backwards and stop at the
k-th one. Restrict this measure to words having at most
$\beta t$ ones through **every** initial t bits. The word
determines the k-trit cylinder. Let $G_k$ be the density of
the resulting subprobability spread uniformly on those
cylinders. We claim that
$$
      \boxed{\displaystyle \sup_k\|G_k\|_{v+\eta}<\infty
                                      \quad\text{for some }\eta>0.} \tag{1}
$$
This gains a power over the endpoint for the unrestricted
law. The application is [ENDPOINT](ENDPOINT.md).

For the proof use the L-bit clocks of [MASKS](MASKS.md)
and the primitive lift sum $Z_n$ of [CLOCKS](CLOCKS.md),
in lift order. Put
$$
         b_i=\log(M/Q_{t_i}),\qquad
         \delta=\log2-\beta\log3>0 .
$$
The condition we impose on the clock strings in lift order is
$$
           \sum_{i=s}^{n-1} b_i\ge\delta L(n-s)
                                \qquad(0\le s<n).               \tag{2}
$$
Only whole blocks are used. We will prove that for large L,
with $q_L=q_*-1/L>2$, the strict jump cost (2) of CLOCKS
holds for $F_{q_L}$ on these strings, even though the
unrestricted hypothesis (1) there fails.

## 2. If strict cost fails

Suppose that for arbitrarily large L the strict cost fails.
For each such **fixed** L use a sequence $n\to\infty$ of
joint laws of the paths and clocks supported on (2), with
$\log(n+1)=o(B)$ and $F_{q_L}\ge-o(B)$ as in CLOCKS §2.
Here $B=\mathbb E J$ with J the number of jumps. All
item-limit arguments below first send n to infinity at
fixed L. We write $o_L(1)$ for quantities going to zero
in the subsequent limit of large L.

The proof of [CLOCKS §§2–4](CLOCKS.md) up to its final
strictness test works without its fractional moment
hypothesis. It supplies the marking list W of entropy $o(B)$,
the limiting date towers $m_\lambda$ over the item probability
components of law $\rho$, and $\Delta=\lim D_n/B$ where
$D_n$ is the clock marginal divergence. Write $R_\lambda$
for the mass of a date tower. Each has mass one on jumps.
On finite towers use the normalized probability, with the
score $\Psi_\lambda$ of MASKS including the omission for
marked components. For a marked component we have **not**
charged the marginal clock cost in (5) of CLOCKS. For
precision use instead the score
$$
 P_\lambda=
 \begin{cases}
     \Psi_\lambda &\text{finite retained},\\
     \mathbb E[-k_0+\log w]&\text{finite marked}.
 \end{cases}
$$
For infinite components write $I_\lambda$ for the integral
in CLOCKS (4). Then $I_\lambda<0$, and $P_\lambda<0$ on
finite marked components, by the same argument there.
Set
$$
 E=\Delta-\int_{\rm finite,\ retained}
                   R_\lambda D(\gamma_\lambda\Vert\pi)\,d\rho\ge0 .
$$
It follows that
$$
  0\le\int_{\rm finite} R_\lambda P_\lambda\,d\rho
                +\int_{\rm infinite} I_\lambda\,d\rho
                -(q_L-1)E .                                    \tag{3}
$$
All positive parts are integrable by CLOCKS §2. In particular
almost every score on a finite tower is finite. In applying
MASKS to finite marked scores with $P_\lambda\ge-o(L)$,
note that $D(\gamma_\lambda\Vert\pi)\le\mathbb E k_0=o(L)$
so $\Psi_\lambda\ge-o(L)$ as well.

### High frequency components and their budget

Call a finite retained component high if
$$
        \mathbb E_{\gamma_\lambda}\log(Q/d)>0,\qquad
                               P_\lambda\ge-\kappa L
$$
where $\kappa>0$ is sufficiently small and fixed.
Write H for the total date mass of these components,
$\int_{\rm high}R_\lambda\,d\rho$. There are constants
$c_0>0,\ R_0<\infty$ independent of L such that there
$$
      \mathbb E b_0<-c_0 L,\qquad R_\lambda<R_0-1.               \tag{4}
$$
In fact [MASKS (2),(4)](MASKS.md) give
$\mathbb E J(u)\le(\kappa+O(\log L/L))/(q_*-1)$ here,
where $J(u)=D(u\Vert\theta)$. Thus the mean grade is
close to $\theta L$ and $D(\gamma_\lambda\Vert\pi)$
is bounded below by a fixed multiple of L. Equation (3)
of MASKS then forces $\mathbb E h_0\gg L$. The label alphabet
has size $\exp(O(L))$. Separating out its zero symbol bounds
this entropy by $\log2+O(L)/R_\lambda$, proving (4).

Only these components can have nonnegative score. Indeed
in the other case of the positive part in MASKS (4), equality
would require $\gamma_\lambda=\pi$ and zero integral of
the log swap mask. This is excluded by the phase argument
of CLOCKS §4. Thus $0<H\le R_0$ by (3)–(4). The total
positive score is $O(H\log L)$ by MASKS (4). Consequently
$$
 \begin{split}
        &E=O(H\log L),\qquad
          \int_{\rm finite} R_\lambda(P_\lambda)_-\,d\rho
                                             =O(H\log L),\\
        &\Delta\ll L H .                                        \tag{5}
 \end{split}
$$
For the last bound, components with $\mathbb E\log(Q/d)>0$
outside the high set have score below $-\kappa L$, so their
mass is $O(H\log L/L)$. On all finite retained components
with the expectation nonpositive, the negative score covers
$q_L D(\gamma_\lambda\Vert\pi)$.

## 3. Choosing disjoint intervals

We specify a list of disjoint intervals of physical dates.
They are long, carry in expectation a total length comparable
to HB, and can be described at entropy cost $o(B)$ for
fixed L. Inside each we will reconstruct an initial part
from its clock and the remaining labels.

Put $d_0=\delta/2$. Choose a small $\tau>0$ with
$d_0>\tau(\log2+\log3)$ and $\tau<1/4$. Use the retained
item subdivisions of CLOCKS §3 into K-item blocks, allowing
a shorter first and last part per retained portion. A full
block qualifies if its physical length is at most $R_0 K$
and all its initial physical segments of length at least
$\tau K/2$ have average b below $-c_0 L/2$. The following
choice can be made with $K=K_n\to\infty$ sufficiently slowly.

* The expected total physical length of qualifying blocks
  is at least $HB/2$.
* Their physical positions and lengths can be given along
  with W at total entropy cost $o(B)$.

For the first assertion average over K possible offsets,
for fixed K first. The normalized expected length divided
by B is the integral over starting items of the qualification
indicator times physical length divided by K, up to terminal
padding. This is a bounded finite-window test of the item
list, using only the clocks, lengths and flags. Its limiting
integral as K tends to infinity has lower limit at least H
by (4) and the ergodic theorem for the high components.
Thus one deterministic offset works in expectation. For
the second assertion use the list $W_K$ of CLOCKS §3 plus
one flag per full block. Its entropy bound is uniform in
the offset. Diagonal choice proves both assertions.

From the first qualifying start s, let e be the first date
after **including that full block** for which
$$
         \sum_{i=s}^{e-1} b_i\ge d_0 L(e-s).
$$
Such a date exists by (2). Take $[s,e)$, then repeat from
the first qualifying start at or after e. Write l for an
interval length, Y for their sum on the path. Each interval
has $l\ge K$ and average b between $d_0 L$ and
$d_0 L+L\log2/l$, since the initial full block has negative
average. Their union covers the qualifying starts. At most
one qualifying block can extend past each interval on its
right, costing at most $R_0 l$. Thus
$$
                   c_1 H\le\liminf_n\mathbb E Y/B
          \le\limsup_n\mathbb E Y/B\le C_1 H                     \tag{6}
$$
with constants independent of L.

Here is the proof of the upper bound. Under product clocks,
for any fixed such interval, the required average b has
probability at most $\exp(-c L l)$ for large K. Indeed
the total count is binomial on $Ll$ bits and
$d_0<\log2-p\log3$. Given the qualifying list, viewed
simply as possible starts, the product-clock exponential
moment for total selected length at multiplier $cL/2$
is at most two to the number of possible starts. To see
this sum over selecting no interval or any length $l\ge K$
at each start, retaining only disjoint choices and using
the average test on each. After multiplying their probability
bounds one may drop disjointness in the upper sum.
The expected divergence of the clock law given the list
from product clocks is at most $D_n+o(B)$. The expected
number of possible starts is $O(B/K)$. Applying the entropy
variational inequality and then (5) gives the upper bound.
We may now supply all the actual intervals at cost $o(B)$
by one bit per possible start plus self-delimiting lengths,
since the expected number is $o(B)$ and expected length
$O_L(B)$. Use $\log(1+l)\le\varepsilon l+O_\varepsilon(1)$.

### Recovery

In each interval mark for recovery the first
$m=\lfloor\tau l\rfloor$ dates. This initial piece has
average b less than $d_0 L$, by qualification within the
initial block and first passage thereafter. Its total
clock cost satisfies
$$
                 \sum_{i=s}^{s+m-1}(-\log\pi_{t_i})
                                         \ge c_2 L m              \tag{7}
$$
for some $c_2>0$. Indeed its average grade frequency is
at least $(\log2-d_0)/\log3>p$. Use convexity of
$D(u\Vert p)$ and the clock estimate of MASKS §1.

Given the phase at s, the clocks and **only the labels
after these first m dates in the interval**, the initial
m labels are determined. Two choices through m dates give
phases separated by at least $3^{-Lm}$, since they belong
to a translated grid of spacing the reciprocal product of
the Q's. They are distinct by coprimality of each Q with M
and the half-open phase convention. Indeed a nonzero first
label difference has magnitude less than the current Q,
and after clearing denominators this distinction persists
modulo that Q. After those m dates the expansion of the
difference has log at least $d_0 L l-Lm\log2>Lm\log3$.
This exceeds the room available in the final phase interval.
## 4. Paying for the other labels

Attach flags for the selected intervals and their two parts
to the original limit construction, passing to subsequences.
The additional flags have $o(B)$ expected changes, so they
are invariant on the limiting date towers. This can be
viewed as splitting the original ergodic components.
Indeed disintegration by the invariant flags on the item
shift gives invariant submeasures of each original ergodic
component, hence multiples of it. Their integrated date mass
inside the intervals is at most $C_1 H$ by (6) and truncation.
In particular only finite towers occur inside, up to a null
set. Some selected **dates** might be lost at unbounded age.
The expected number of selected **jumps** has no such loss
after division by B since the item limit is taken at jumps.

Fix a small $\epsilon>0$ and use the two phase codes of
[MASKS](MASKS.md) for large L. In all the parts **after**
the initial m dates, call a nonzero label exceptional if
it occurs at the first date of this part, or if its two adjacent phases cannot
both be coded with the same kind. For clarity, the output
phase on a date uses that date's clock. The input phase
uses the clock at the preceding date. Write X for the count
of exceptional labels, including boundary labels as needed.
Then
$$
                    \limsup_n\mathbb E X/B=o_L(1) H              \tag{8}
$$
for fixed $\epsilon$.

Indeed the expected number of boundaries is $o(B)$. The
remaining failure test is closed in the phases for the
finite clock alphabet, by openness in MASKS §2. We may
therefore use the limiting jump integral to bound its
upper limit, recording the preceding date as well.
A missing predecessor at the first jump can be dropped.
On finite components with $P_\lambda<-L^{1/2}$ the date
mass is $O(H\log L/L^{1/2})$ by (5). On the rest, the
uncoded probability under the normalized date law is
uniformly $o_L(1)$ by MASKS §2, using stationarity for the
preceding date too. This uniformity follows by taking a
contradictory sequence of components, then using one of the
two cases of that lemma. For marked components use the
observation after (3). Since the selected mass is at most
$C_1H$, (8) follows.

### Information supplied before reading the symbols

In addition to W and the positions, supply all clocks on
the selected intervals at cost $O(\log L)$ per selected
date. In each interval supply the labels after its initial
piece by the following code.

* Record zeros, exceptional symbols and which phases need
  each code by bounded overhead per date. Give exceptional
  labels literally at cost $O(L)$ apiece.
* For remaining nonzero labels give both adjacent phase
  cells, paying just once for each date whose output phase
  is used. Require both cells in the part after the initial
  piece. Give the bounded ambiguity in the label by a fixed
  bounded cost. The two clock ranges can be taken disjoint.

Thus even an incoming phase that is still unknown poses no
problem. Each paid cell costs at most
$q_L(-\log\pi_{t_i})-\log w_{t_i}(x_{i+1})+\epsilon L$
by (5) of MASKS, and for low cells the sharper bound
$\epsilon L$ suffices. This expression is nonnegative
on unused dates too. The entropy of the full enlarged list
$W'$ therefore satisfies
$$
\begin{aligned}
 H(W')\le{}&o(B)+C L\mathbb E X+
                 (\epsilon L+O(\log L))\mathbb E Y\\
   &+\mathbb E\sum_{\rm selected,\ after}
               [q_L(-\log\pi_{t_i})-\log w_{t_i}(x_{i+1})].
\end{aligned}                                                     \tag{9}
$$
All encodings are finite-alphabet for fixed L, using prefix
lengths rounded up. In particular $H(W')=O_L(B)$, which
also follows by giving the selected symbols literally.
Once the past is known, the phase at the start of each
selected interval is known. So W' determines every label
in that interval by the recovery argument. This is an
assertion about the actual finite strings starting at zero.

### Charging the clock marginal on and off the intervals

Let
$$
             U_n=\mathbb E\sum_{\rm selected}(-\log\pi_{t_i}) .
$$
Pass to a subsequence on which its ratio to B converges.
We need the separated charge
$$
 \Delta\ge \lim_n U_n/B
        -O(\log L)\limsup_n \mathbb E Y/B
        +\int_{\rm outside,\ retained,\ finite}
                      R_\lambda D(\gamma_\lambda\Vert\pi)\,d\rho . \tag{10}
$$
Use the proof of [CLOCKS §3](CLOCKS.md) with the positions
of the selected intervals given, costing $o(B)$, **without**
the additional symbols in $W'$. The reference clock law
is product. On the given positions the divergence of the
joint law there is at least its expected negative product
log likelihood less $Y\log|\text{alphabet}|$ by the entropy
bound on the selected clocks. On the complement use just
the full retained blocks outside all the selected intervals.
Divergences on disjoint pieces can be added as lower bounds
by the chain rule and convexity. For the exterior blocks
use the type test at fixed k and $D_0$ of CLOCKS §3,
subsequently taking limits there. The earlier diagonal K
for choosing intervals is separate from this test. At
fixed k at most $O(k)$ windows can straddle any one boundary,
and the limiting flag is invariant. The same offset
averaging therefore gives the last term in (10).
Conditioning on the positions in addition to the block list
costs at most their entropy. This proves (10).

## 5. Contradiction

Apply the entropy chain rule (3) of CLOCKS with $W'$ in
place of W, paying $H(W')$. On the selected intervals the
conditional label entropy vanishes and the clock divergence
is exactly $-\log\pi_{t_i}$, since the clocks were supplied.
Outside take the same upper limit as in CLOCKS §2, using
the invariant exterior flag. The total causal divergence
with $W'$ given is $O_L(B)$ by the bound $K_{\rm causal}+
H(W')$ as in that proof. The large-age estimates remain
valid on the exterior by the same conditioning argument.
The limiting fields there need only include the new flags,
which preserve the component scores as noted above.

The external term $-(q_L-1)D_n$ in this chain rule now
uses (10). On the exterior the normalized contribution
including the marginal charge is at most $O(H\log L)$ by
(3)–(5). On each selected date the combined charge is
$q_L\log\pi_{t_i}+\log w_{t_i}(x_{i+1})$, up to the total
$O(\log L)\mathbb E Y$ cost allowed in (10). On the part
after the initial m dates this cancels the last sum in
(9). On the initial part we have a loss of at least
$c_2 Lm$ per interval by (7) and $\log w\le0$. Thus
$$
 \limsup_n F_{q_L}/B\le
    O(H\log L)+o_L(1)LH
                +\epsilon L C_1 H - c_2 L(\tau/2)c_1 H .
$$
Here (6),(8) were used and $m\ge\tau l/2$ for large n.
First choose $\epsilon$ sufficiently small, then take
large L. Since $H>0$, this contradicts the starting
assumption and proves the strict jump cost for all large L.

## 6. The passage to densities

Fix such an L. Choose $q_L<q<q_*$ and put $u=q/(q-1)$.
Then $v<u<2$. Use [CLOCKS §5](CLOCKS.md) with $q_L$
as the smaller exponent and restrict all clock lists
to (2). All upper bounds by the entropy variational formula
there still hold. It follows that
$$
                  \mathbb E[\mathbf1_{(2)} Z_n^{1/q}]
                                           \ll_A n^{-A}.         \tag{11}
$$
In particular, the minimum-jump argument on typical clocks
is unchanged, and the exponentially rare exceptional strings
are treated using $q-q_L>0$.

Return to outer-first order. For a clock sequence $\omega$
use the conditional densities $g_{\omega,j}$ of TILTED §2.
Their successive differences have squared $L^2$ norm $Z_j$
for the reversed block string. Let $E_j$ be the event that
at most $\beta iL$ ones occur through each of the first
i blocks, $1\le i\le j$. This is exactly (2) after reversal.
Thus interpolation as in TILTED (5) gives
$$
             \sum_{j\ge1}\mathbb E[
                \mathbf1_{E_j}\|g_{\omega,j}-g_{\omega,j-1}\|_u]
                                                    <\infty .
$$
Given the infinite clock sequence stop at the block N
containing the k-th one. The restricted conditional density
on k trits is bounded by
$3^L\mathbf1_{E_{N-1}}g_{\omega,N-1}$. Indeed the first
$N-1$ blocks already give their own trit distribution, and
at most L more trits remain. Dropping restrictions can only
increase the mass on each of their cylinders. On $E_{N-1}$
the $u$-norm of this previous density is at most
$1+\sum_{j\ge1}\mathbf1_{E_j}
\|g_{\omega,j}-g_{\omega,j-1}\|_u$.
Taking expectations proves (1).

[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
