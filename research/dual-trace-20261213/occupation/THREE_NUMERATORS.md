# Three finite numerators and a uniform lower bound on every solenoid fibre

**Proposed written theorem.** In [ALL_COUNTS](ALL_COUNTS.md)
three independent words suffice in place of four, including the
moving targets and the prescribed solenoid fibres. The density
of **every signed triple sum** is continuous with strictly
positive minimum. For two summands both the finite and limiting
densities are bounded in every fixed finite $L^q$ norm.
There is a new point in the proof of positivity. Using unequal
grades on a fixed prefix forces the distribution of the tail
sum to be uniformly close to Haar, and two of those prefixes
still cover a full fibre.

Use the same notation for n-bit words, numerator $C_n$ of the
shortcut transformation, count Q, binomial masses $p_n$ and
stationary transform f as in ALL_COUNTS. In particular
$$
 A_n(a)_j=\mathbb E\,\mathbf1_{Q=j} e(a C_n/2^n),\qquad
 A_n(a)_j=B_n(-3^j a)_j ,
$$
where B is the transform of the actual starting integer in
[ALL_POWERS](ALL_POWERS.md). The second equality follows from
$C_n\equiv -3^j X\bmod2^n$ at count j. The frequency permutation
depends on the count, so (1) of that note cannot be used directly.

For each fixed $p>2$ we will prove, for some $c_p>0$,
$$
   \boxed{\displaystyle
    \left(\sum_{a\bmod2^n}\left(\sum_j
        |A_n(a)_j-F_n(a)p_n(j)|\right)^p\right)^{1/p}
                           \ll_p n^{-c_p}.}                        \tag{1}
$$
As in ALL_COUNTS, $F_n([r]_{2^n})=f(r)$ for
$r\in\mathbb Z[1/3]$ of height $H(r)\le n^{.58}$, and zero
elsewhere. We will also have
$$
            \sum_{H(r)>L}|f(r)|^p\ll_p (1+L)^{-c_p}                \tag{2}
$$
after adjustment of the positive constant. No assertion at
$p=2$ is made.

## 1. Energy with a permutation at each count

We strengthen [ALL_POWERS (7)](ALL_POWERS.md). For each count j
take **any** permutation $\pi_j$ of the frequencies preserving
the binary valuation, taking the zero frequency to itself.
Put
$$
         M^\pi(a)=\sum_j |B_n(\pi_j a)_j|.
$$
For arbitrary fixed $A>1$ and $0<\rho<1$, one has
$$
                 \sum_{M^\pi(a)>n^{-A}} M^\pi(a)^2
                                      \ll_{A,\rho} n^\rho.          \tag{3}
$$
The trivial global square bound $O(\sqrt n)$ also holds,
by the triangle inequality and Parseval at each individual count.
The point of (3) is that it holds uniformly over the permutations.
We prove it by keeping the last count **inside** the squares in
the recursive estimate.

Use the blocks, masks and constants of ALL_POWERS §§1–3, with
the same A and $\rho$. In particular the lengths are
$t_i=N_{i-1}-N_i$ where $N_i=\lceil n^{1-i\eta}\rceil$, and
we treat a group b by using the first b blocks. The remaining
$N_b$ letters are free. The group can be enlarged to
$2^v\mid a$, with $v\le N_b$ and
$N_b/(v+1)\ll n^{\tau+\eta}$. The group is unchanged by
every $\pi_j$. Terms having G or more ordinary blocks have
first norm at most
$$
                    C_J(n+1)n^{-\tau G/8}
$$
even after taking different frequencies at different j. Indeed
each single entry is bounded by the product of the second
operator norms. The choice of G there makes this negligible.
Expand the remaining terms as in that proof, each having fewer
than G free blocks before the last $N_b$ letters.

For a term with prescribed exceptional blocks and no other
restrictions, impose, in addition, the following count cut
**on the suffix immediately after each required block**.
If its length is R, require the suffix count to differ from
$R/2$ by at most $\sqrt{R+1}\log n$. Also require the final
count of the entire word to be central at that same precision.
The omissions are smaller than any inverse power per frequency
in first norm. Indeed the absolute contribution of each
omitted word is at most its probability, regardless of the
frequency or the masks, and its count fixes which frequency
is used. The number of blocks depends only on fixed parameters.

For the moment leave the full-word central cut aside. Let
$B_{\mathcal I,N}(a)_j$ be the complex vector on a length N
suffix with the required exceptional masks $\mathcal I$ and
the cuts immediately after those masks, using the same $\log n$
throughout. Set
$$
 E_v(\mathcal I,N)=\sum_{2^v\mid a\bmod2^N}
                         \sum_j |B_{\mathcal I,N}(a)_j|^2.
$$
If the first required block has length t, is preceded by m
free letters and has R letters following it, then
$$
       E_v(\mathcal I,N)\le C_h\log(2n)
                 \sqrt{\frac{R+1}{t+1}}\, E_v(\mathcal I',R),
                             \qquad v\le R,                        \tag{4}
$$
where $\mathcal I'$ is the remaining suffix specification.

To see this use the notation of ALL_POWERS §2. For given
final j the sum over intermediate counts s takes the form
$$
 \sum_s \mathbf1_{\text{exceptional at }s}\,
        U_s(a)\,\mathbf1_{|j-s-R/2|\le\sqrt{R+1}\log n}\,
           B_{\mathcal I',R}(3^{-s}a)_{j-s}.
$$
Here the suffix frequency is reduced modulo $2^R$. There are
at most $C\sqrt{R+1}\log(2n)$ nonzero summands, so apply
Cauchy–Schwarz with this cost. Now sum over j and a. For fixed
s and fixed y modulo $2^R$, there are at most $C_h$ choices
of the residue of a modulo $2^{t+R}$ with the exceptional mask
and $3^{-s}a=y$ on the suffix. Use ALL_POWERS (5) on the high
lifts. The result after summation over s uses
$\sum_s p_{m+t}(s)=1$, giving (4). In particular no restriction
on earlier free letters was imposed in this Parseval step.

For an entirely free suffix of length N one has
$E_v(\varnothing,N)=\sum_j p_v(j)^2\ll(v+1)^{-1/2}$.
Each required block at position i contributes in (4) the
factor $O_h(\log(2n)\sqrt{N_i/N_{i-1}})$.
The product would telescope if all b blocks were required.
At fewer than G missing positions we lose at most
$C_J n^{G\eta/2}$. Thus
$$
              E_v(\mathcal I,n)
                  \ll_{J,h} (\log(2n))^J n^{G\eta/2}
                             \sqrt{\frac{N_b}{n(v+1)}}.
$$
This bound is **invariant** under the individual permutations
at the final counts. Reinstate the full-word central cut and
use Cauchy–Schwarz to take the first norm in j, multiplying
this bound by $O(\sqrt n\log n)$. This leaves a bound
$O_{J,h}((\log(2n))^{J+1} n^{(G\eta+\tau+\eta)/2})$
for the sum of squares. Summing the bounded number of terms
and groups, as in ALL_POWERS, proves (3).

## 2. The limiting spectrum and the finite error

Let $M'_n(a)=\sum_j|A_n(a)_j|$. By §1, for any fixed $p>2$
and $\rho>0$,
$$
                      \sum_a M'_n(a)^p\ll_{p,\rho} n^\rho.          \tag{5}
$$
Indeed $M'_n\le1$, and below $n^{-A}$ use the global square sum
with A sufficiently large.

For the limit first bound the p-sum on $L<H(r)\le 2L$ with L
large, taking $n=\lceil L^2\rceil$. Here
$\sum_j A_n(r)_j=f(r)+O(e^{-cn})$ uniformly by the truncation
in [ALL_COUNTS §2](ALL_COUNTS.md). The reductions are distinct
and there are $\exp(O(L))$ such r. Take $2<p'<p$. By (5) the
$p'$-sum is $O_{p',\rho}(L^{2\rho})$. By the pointwise estimate
of [SOLENOID §1](SOLENOID.md) each $|f(r)|\ll L^{-1/4}$.
Thus the p-sum on this shell saves a power on choosing $\rho$
small enough. Dyadic summation proves (2).

Finally put $e_n(a)=\sum_j |A_n(a)_j-F_n(a)p_n(j)|$.
By ALL_COUNTS (2), $\sup_a e_n(a)\ll n^{-c}$ with $c>0$.
By (5) and (2) here, $\sum_a e_n(a)^{p'}\ll n^\rho$ for
every $\rho>0$. Multiply by $(\sup_a e_n(a))^{p-p'}$ and
choose $\rho$ sufficiently small to prove (1).

## 3. A strictly positive density for each triple sum

Use $S=(\mathbb R\times\mathbb Z_3)/\Delta\mathbb Z$, Haar
probability m, and the stationary projected probability $\nu$
from SOLENOID. Let $g_\sigma$ denote the density of the sum of
three independent samples of $\nu$ with fixed signs
$\sigma_i\in\{1,-1\}$. By (2) its Fourier series is absolutely
summable, so it is continuous. We claim
$$
                        \min_{y\in S} g_\sigma(y)>0.               \tag{6}
$$

After multiplying the entire sum by a common sign and permuting
terms we can take the first two signs to be positive. Put
$\sigma=\sigma_3$. The law of $Z_1+Z_2+\sigma 3^d Z_3$ for
independent $Z_i\sim\nu$ has a continuous density $h_d$ with
$$
         \|h_d-1\|_\infty
          \le \sum_{r\ne0}|f(r)|^2|f(3^d r)|
                               \ \longrightarrow\ 0 \quad(d\to\infty).
$$
Indeed use Hölder with the summable third powers, and that
multiplication by $3^d$ permutes the dual. On any fixed finite
list of nonzero r the third factor tends to zero. This also
proves absolute convergence for each d.

Choose a fixed large integer k so that $h_{4k}\ge1/2$ everywhere.
Condition the three independent affine series on their tails
after $8k$ outer letters, with projected tails $Z_i$. In the
first two words require four ones in each successive group
of eight, and in the third require all ones. The images y of
the full signed sum obtained in this way satisfy
$$
        Uy=Z_1+Z_2+\sigma3^{4k}Z_3,\qquad
                         U=2^{8k}3^{-4k}.
$$
Every member of this fibre is attained, since the sum of
the first two integer numerators runs through all residues
modulo $2^{8k}$ by [PairCover.lean](PairCover.lean).
The third fixed numerator merely translates those residues.
Each prescribed prefix triple has probability $2^{-24k}$.
For nonnegative tests $\varphi$, disintegrating Haar over
the $2^{8k}$ preimages as in SOLENOID §2 now gives
$$
 \int\varphi(y)g_\sigma(y)\,dm(y)
    \ge 2^{-24k}\int\sum_{Uy=z}\varphi(y) h_{4k}(z)\,dm(z)
    =2^{-16k}\int\varphi(y) h_{4k}(Uy)\,dm(y).
$$
Hence $g_\sigma\ge2^{-16k-1}$ first almost everywhere and
then everywhere by continuity. The argument proves existence
of a positive constant without computing an efficient k.

## 4. Finite local limits and two-copy norms

Let $\tau(a/2^n)$ be the image of $(a/2^n,a/2^n)$ on S.
For three independent n-bit samples with counts $\mathbf Q$
and numerators $C_i$, put $p(\mathbf j)=\prod_{i=1}^3 p_n(j_i)$.
Use (1)–(2) with $p=3$ in the telescoping and inversion argument
of ALL_COUNTS §5. It gives for some absolute $c>0$
$$
 \boxed{\displaystyle
 \sum_{\mathbf j}\max_{z\bmod2^n}
    \left|2^n\Pr\{\mathbf Q=\mathbf j,\ \sum_i\sigma_i C_i
                          \equiv z\bmod2^n\}
         -p(\mathbf j)g_\sigma(\tau(z/2^n))\right|\ll n^{-c}.}     \tag{7}
$$
In particular **every** residue has between $c_1 2^{2n}$ and
$C_1 2^{2n}$ ordered representations for large n, for each sign
choice. The law of the three counts conditional on any one residue
is within $O(n^{-c})$ in total variation of three independent
fair binomials by (6). As before the placement of the maximum
permits a different target for every count triple, with the
limiting density evaluated at that target.

For arbitrary prescribed $\psi_i\in S$, use the representatives
$Z_{i,j}$ of $3^{-j}\psi_i$ in $[0,1)\times\mathbb Z_3$ and the
projected variables $P_i$ of ALL_COUNTS §6. On the fibre
$2^n y=\sum_i\sigma_i\psi_i$, the same estimate holds with
$\sum_i\sigma_i P_i=y$ and density $g_\sigma(y)$ in (7).
Indeed the deterministic shift at each central count has
exponentially small real part and ternary valuation at least
$.45n-1$, so characters of height $\le n^{.58}$ have uniformly
exponentially small change. Bound the rest by (2), and the
noncentral binomial mass by the binomial tail.

Finally, for any fixed $q>2$ take $p=2q/(q-1)>2$. The
normalized counting density $2^n\Pr(C_1\pm C_2\equiv a\bmod2^n)$
differs in normalized $L^q$ by $O_q(n^{-c_q})$ from the
truncated Fourier series on the grid of the corresponding
stationary density. The truncation is at $H(r)\le n^{.58}$.
Indeed the Fourier error for the product is small in
$\ell^{p/2}$ by (1) and Hölder, and Hausdorff–Young applies.
The full series on S converges in $L^q$ with the analogous
power tail by (2). All smaller finite norms follow by monotonicity.
These results give no uniform pointwise estimate for two
summands and do not permit identifying the three independent
words with a single fixed itinerary.
