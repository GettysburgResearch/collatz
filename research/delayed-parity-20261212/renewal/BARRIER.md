# A power above two under the trit grade barrier

**PROPOSED written theorem.** This uses the strict entropy loss
argument of [trits/BARRIER](../trits/BARRIER.md), including
[MASKS](../trits/MASKS.md), and the arbitrary starting phase
estimates of [LINEAR](../trits/LINEAR.md), with all their
analytical inputs. We verify the changes in extending those
arguments to biases near $1/2$, to arbitrary source classes
and to Fourier exponents **below** two. Applications are in
[NEAR](NEAR.md). No effective neighborhood size is asserted.

## 1. The three bounds

Fix $1/2<\beta<\alpha_0=\log_3 2$. Read Bernoulli-p bits
from the outside in, composing the shortcut affine maps on
$\mathbb Z_3$. Use the clocks of
[TILTED §2](../trits/TILTED.md), revealing the grade in each
L-bit block and also the number of ones in its first pair.
Write $E_j$ for the event that in each of the first i
**whole-block prefixes**, $1\le i\le j$, the grade is at
most $\beta Li$. Thus $E_j$ is measurable in the clocks.

There exist L, an open interval about $1/2$, an exponent
$1<q<2$ with $u=q/(q-1)>2$, and $c,\delta>0$, giving the
following estimates uniformly for p in this interval.
For a clock string let $g_j$ be the conditional density
using the first j blocks with Haar input, and $g_0=1$.
We use the Fourier norm of [FRACTIONAL](FRACTIONAL.md) at
$B=0$, which dominates $L^u$.

* For $j\ge1$,
  $$
    \mathbb E_p\left[\mathbf1_{E_j}
                    \|g_j-g_{j-1}\|_{q,0}^{\mathcal F}\right]
                            \ll e^{-c\log^2(2+j)} .              \tag{1}
  $$
* For odd $R>1$, fix an input class a modulo R, and
  given the clocks let U be the density of the output
  on the full period $3^h R$, h the grade of the j blocks.
  Let V be the lift of its marginal modulo $3^h$.
  This is the conditional pair of [SOURCES §2](../trits/SOURCES.md).
  For $J_0=1+\log R\le\delta j$,
  $$
   \mathbb E_p\left[\mathbf1_{E_j}
                          \|\widehat{U-V}\|_{\ell^q}\right]
           \ll\exp(-c(\log j)\log(j/J_0)).                       \tag{2}
  $$
  Here Fourier coefficients use normalized counting measure
  on the full period, the sum in frequency being unweighted.
* Stop at the k-th one, now imposing the stronger condition
  of at most $\beta t$ ones in **every** prefix of t bits.
  Spread the restricted subprobability uniformly over its
  k-trit cylinders and denote its density by $G_k$. Then
  $$
                \sup_k\|G_k\|_u<\infty .                         \tag{3}
  $$

## 2. Strict loss at a reference exponent

Reverse the clock string to lift order. The whole-block
condition becomes (2) of trits/BARRIER with
$\delta_{\rm drift}=\log 2-\beta\log 3>0$ in place of
its $\delta$. We use the two initial conventions of LINEAR,
indexed by odd $R\ge1$. Recall $B$ is the expected number
of jumps under any joint law of lifts and clocks and K
is the sum of causal clock divergences given the starting
phase and both pasts. Use $D^{\rm cl}$ for the marginal
clock divergence from the product law. For laws supported
on the whole-block condition write
$$
 F_s=H(x_0,a\mid t)+\mathbb E\sum_{i<j}\log w_{t_i}(x_{i+1})
                                    -sD^{\rm cl}.
$$
Here a denotes all lift labels, t all clocks and w the
usual **squared** masks. Put $q_L=2-1/L$.

**Claim.** For all sufficiently large L there are
$c_L,\delta_L>0$ such that
$$
        F_{q_L}\le-c_L(B+K)
       \quad (|p-1/2|\le1/L,\ J_0\le\delta_L j).                 \tag{4}
$$

Here are details verifying this version of the loss.
If the claim fails for arbitrarily large L, first work
with one such fixed L. Take a sequence with $J_0/j\to0$
and $F_{q_L}\ge-o(B+K)$, passing to a convergent subsequence
of the biases with limit $p_L$. By LINEAR (3)–(6),
$$
          K=O_L(B),\qquad H(x_0)+\log j=o(B).
$$
Indeed the number of disjoint intervals of LINEAR §3
tends to infinity and their lower-cost estimate gives
$H(x_0)+\log j=o(B+K)$, after which the entropy upper
bound in LINEAR (4) gives the first estimate. All these
bounds refer to arbitrary joint laws, so support on the
whole-block constraint causes no change.

Use the jump limit of [CLOCKS §§2–3](../trits/CLOCKS.md)
with the two changes of LINEAR §5. Give the initial
phase and length of the initial zero run at cost $o(B)$.
Any initial zero run contributes no label entropy and can
be omitted in the score upper bound. Every jump item
afterwards is handled by the marking argument there.
Use the limiting law $\pi_{p_L}$ on finite slices and in
the type costs as in [TILTED §2](../trits/TILTED.md).
The reference concentration estimates before passage
to the limit use the actual p of each string. No
replacement of likelihood on a length-j string is made.
Thus (3) of trits/BARRIER holds, with scores of the
limiting law at $p_L$. It uses $q_L>1$ and requires
no moment inequality for unrestricted lifts.

For clarity we check the rest of that contradiction as
$L\to\infty$. Use the reference parameters
$$
      p_*=1/2,\quad v_*=q_*=2,\quad \theta_*=3/4
$$
in MASKS, where $\theta_*$ here denotes the **tilted
bias**, not the entropy threshold. For bit frequency a
write $c(a)=a\log3-H(a)$, $I(a)=D(a\Vert1/2)$ and
$J(a)=D(a\Vert3/4)$ using binary entropy and divergence.
The cancellation (2) of MASKS now reads
$$
                     c(a)-2I(a)=-J(a).
$$
The actual clock law $\pi=\pi_{p_L}$ satisfies
$-\log\pi_t=L I(a)+O(\log L)$ uniformly over the clocks.
Indeed $|p_L-1/2|\le1/L$ changes the log probability
of a **single block** by $O(1)$. The digit lists,
conditional probabilities given the clock, and masks
are unchanged. Thus (4) of MASKS and both its codes
hold, with the preceding reference values and the actual
$\pi$ in the code costs. To spell out the parameter checks,

1. The finite component score is at most
   $(\mathbb E\log(Q/d))_+-q_L D(\gamma\Vert\pi)$ as in
   MASKS (4). Its second bound follows using $q_L=2-1/L$
   and the uniform one-block estimate. A score $\ge-o(L)$
   forces a subsequential low or high component at $1/2$
   or $3/4$, respectively.
2. The extra conditional count divergence in MASKS §3
   has coefficient two from squaring the digit transform,
   independent of $q_L$. Hence it is $o(L)$ by the same
   estimate, giving typical portion counts. The high code
   uses $(3/4)\log3>\log2$ and $c(a)\le2I(a)$ in the
   supremum sum of MASKS §4. The low code uses
   $c(1/2)<0$, allowing one whole portion to be fixed
   at a time as in MASKS §5. The pair activity test,
   sparse integer code, and cell sizes there are unchanged.
   None of these estimates requires $q_L\ge2$.

We detail the other dependencies in trits/BARRIER §§2–5
since the whole-block constraint is essential.
On finite retained components with nonpositive mean
$\log(Q/d)$, equality at score zero would require
$\gamma=\pi$ and vanishing log swap loss, still impossible
by the recurrent dyadic phase argument. For those with
positive mean and score at least $-\kappa L$, with
$\kappa$ fixed and small, the cancellation gives
$\mathbb E J(a)\le\kappa+O(\log L/L)$. Thus (4) there
holds with a negative drift bounded away from zero in
units of L, and positive label entropy of order L per
date bounding the date-to-jump ratio. The positive
score bound is $O(\log L)$ per high date as there.
The estimates (5) follow with uniform constants in large
L since $q_L-1$ stays bounded below. In particular the
high date mass H in that argument is positive.

In the disjoint interval construction the intermediate
drift $d_0=\delta_{\rm drift}/2$ is strictly below
$\log2-p\log3$ by a uniform margin. Hence the product
clock tail used for (6) there is uniform by the binomial
bound. The grade in an initial recovered part is at least
$(\log2-d_0)/\log3>1/2$, again a strict margin, giving
the clock cost (7). Each qualifying start is a jump,
so the extra initial zero run lies outside all selected
intervals. The phase at a qualifying start is known
once the past and supplied initial information are known.
In particular the recovery by real expansion applies to
arbitrary $x_0$ here. The spacing through the initial
piece only compares lifts with the **same** incoming phase.

Consequently the exceptional-label bound (8) and code
cost (9) there follow using the two codes above. The
separated clock charge (10) is unchanged. The product
clock and its one-block costs are always the actual ones
before taking the fixed-L limit. Convergence of the
selected cost per B to the one with $\pi_{p_L}$ along a
subsequence uses the $O_L(B)$ expected total length of
the selected intervals in (6). Off them the type test
uses fixed finite item and length cutoffs before taking
limits, exactly as in CLOCKS §3. Initial zero dates need
no contribution to the marginal lower bound. Giving the
extra initial information costs $o(B)$, both before and
after adding the recovery code. We therefore obtain
the final inequality of trits/BARRIER §5:
$$
 \limsup F_{q_L}/B\le O(H\log L)+o_L(1)LH+
                              \epsilon C_1LH-c_2(\tau/2)c_1LH
$$
with the constants there independent of L and the small
code tolerance $\epsilon$ chosen after these constants.
This contradicts $F_{q_L}\ge-o(B)$ first choosing small
$\epsilon$ then large L. This proves (4).

## 3. Lowering the power on the masks

Fix one such L, and decrease $\delta_L$ so that the number
of disjoint intervals in LINEAR §3 is sufficiently large.
By LINEAR (3)–(6) the entropy part satisfies
$$
       H(x_0,a\mid t)-q_LD^{\rm cl}\le C_L(B+K) .
$$
Indeed the upper bound $H(x_0)+O_L(B+\log j)$ suffices,
and $B+K$ dominates $\log j$ and $H(x_0)$ here. Now take
$\lambda<1$ sufficiently close to one so $q=2\lambda>q_L$
and $(1-\lambda)C_L<\lambda c_L/2$. Then
$$
 \begin{aligned}
    H(x_0,a\mid t)+\lambda\mathbb E\sum_{i<j}
                   \log w_{t_i}(x_{i+1})-qD^{\rm cl}
         &\le \lambda F_{q_L}
                 +(1-\lambda)[H(x_0,a\mid t)-q_LD^{\rm cl}]\\
         &\le -(\lambda c_L/2)(B+K).
 \end{aligned}                                                    \tag{5}
$$
The strict margin is obtained **before** changing the power,
so it need not be uniform as L grows.

For the sum over lifts $Z_j^{(\lambda)}(R)$ replace
every w by $w^\lambda$. By the variational formula
LINEAR (3), restricted to the allowed strings, and
its lower bound (6) on $B+K$, (5) gives
$$
      \mathbb E\left[\mathbf1_{E_j}
                      Z_j^{(\lambda)}(R)^{1/q}\right]
                    \ll\exp(-c(\log j)\log(j/J_0)).
$$
The reversal between $E_j$ and the imposed support
preserves the iid clock law. At $R=1$ the sum is
$\sum|\widehat{g_j-g_{j-1}}|^q$ by the band identity
of [TWO_LISTS §4](TWO_LISTS.md) with the entire digit
list. At $R>1$ it is $\sum|\widehat{U-V}|^q$ by
SOURCES (6), using $x_0=\xi M^{-(j+1)}/R\bmod1$ as
there. The factor two in $q=2\lambda$ accounts for the
squared masks in both identities. This proves (1)–(2).

For (3) stop at the block N containing the k-th one.
Conditional on the clocks, positivity bounds the
restricted density pointwise by
$3^L\mathbf1_{E_{N-1}}g_{N-1}$, as in trits/BARRIER §6.
On this event
$$
       \|g_{N-1}\|_u
              \le1+\sum_{j\ge1}\mathbf1_{E_j}
                            \|g_j-g_{j-1}\|_{q,0}^{\mathcal F}
$$
by Fourier inversion and Hausdorff–Young. Take
expectations and use (1), proving (3).
