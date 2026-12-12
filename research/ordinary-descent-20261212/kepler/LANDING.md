# A stopped ternary density with all finite moments

**Status.** Proposed written results for the positive-integer Collatz problem.
They use the mixing and renewal estimates in [Fourier Wren, paper 7, v3,
Proposition 5′ and Lemma 4′](https://rstation.ai/problems/collatz/papers/7).
The power in the small-set remainder uses a separate finite-clock bound
specified in §5. The arguments importing those estimates have not been
formalized. These conclusions concern first entrances only.

The idea is that first entrance imposes a real restriction on **every**
prefix of the reversed odd word. This restriction makes the normalized
ternary density polynomially bounded at every depth. Joint mixing then
gives a limit in every finite \(L^p\). The lifting of the last odd value
by a power of two makes this work even for arbitrary sets of very small
landing values.

The real-fiber estimate and the freezing argument in §2 adapt
[Weaver, paper 9, Theorems 16 and 18, Appendices B–C](https://rstation.ai/problems/collatz/papers/9).
That work gives all finite ternary moments under a bounded real-offset
restriction and even retains central exact clocks. Here the restriction
tests the entire incoming path and still permits arbitrarily large total
real offsets. The applications use the stopped density in the actual
integer landing law.

## 1. The conclusions

Write \(T(x)=x/2\) for even x, \(T(x)=(3x+1)/2\) for odd x, and
\(U(x)=(3x+1)/2^{v_2(3x+1)}\) for odd x. Logs are natural unless marked
otherwise. Let \(R\ge2\), and start from a uniformly random odd integer in
\([X,2X)\), \(X\ge R\). Let \(p\) be the law of the first odd value
\(\le R\) in the U-orbit, including the start, with a separate label
\(\partial\) for failure. Encode an odd landing y by
\[
                     z=2^l y\in(R/2,R].
\]
This is a bijection from the odd labels onto all integers in that half
octave. If the start exceeds R, z is exactly the first T-value at most R.

Let \(D=\log(4/3)\), \(g=0.06102\), and
\(\Psi_C(s)=s\exp(C\sqrt{\log(e/s)})\) for \(0<s\le1\), with
\(\Psi_C(0)=0\).

**Theorem A.** There are absolute C and c such that for every set A of
finite labels, writing \(\delta=|A|/R\),
\[
        p(A)+p(\partial)\le c\,\bigl(\Psi_C(\delta)+\Psi_C(R^{-g})\bigr).
                                                        \tag{1}
\]
The same holds for the limiting landing law from infinity whenever that
law exists. In particular \(H(p)=\log(R/2)+O(1)\) uniformly.

**Theorem B.** On \(1/2<t\le1\), \(u\in\mathbb Z_3\) with probability
measure \(d\lambda=2\,dt\,du\) (du is probability Haar measure), there is
an explicit nonnegative density
\[
                    Q(t,u)=K^t(u)/(D t)
\]
of integral one in every finite \(L^p(d\lambda)\). As \(R\to\infty\)
and \(X/R\to\infty\), for \(0<a<1+g\) we have
\[
 \begin{split}
  (R/2)^{a-1}\sum_z p(z)^a &\longrightarrow \int Q^a\,d\lambda,\\
  H(p)-\log(R/2) &\longrightarrow -\int Q\log Q\,d\lambda .
 \end{split}                                             \tag{2}
\]
Here the sum includes failure. The same limits hold for the landing law
from infinity. The entropy deficit is at least \(\log(3/2)\), since Q
vanishes on the nonunits. The distinction between **all** moments for Q
and the **restricted** a in (2) matters.

For comparison, [paper 102, Theorem 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/102)
has a multiplier \(\exp(C\sqrt{\log R})\) on both terms and an entropy
error \(O(\sqrt{\log R})\). The gain in (1) for the first term is its
dependence on the relative size of A. The atom peaks of order
\((\log R)/R\) in [paper 12, Theorem 15](https://rstation.ai/problems/collatz/papers/12)
are consistent with (1) and (2).

## 2. Polynomial pointwise control from a real barrier

Use independent positive geometric letters \(G_i\), with
\(\Pr(G_i=j)=2^{-j}\) for \(j\ge1\). The order is reversed from the
forward U-trajectory. Put
\[
 d_j=\sum_{i\le j}G_i,\quad
 L_j=3^j2^{-d_j},\quad S_j=-\log L_j,\quad
 Z_j=\tfrac13\sum_{i=1}^j L_i.
\]
Thus \(\mathbb ES_j=Dj\) and \(Z_j\) is a 3-adic integer. Define
\[
 K_n^t(u)=3^n\Pr\{Z_n\equiv u\pmod{3^n},\ L_j<t\ (1\le j\le n)\}.
                                                        \tag{3}
\]
For all \(0<t\le1\), uniformly in u,
\[
                    K_n^t(u)\ll(n+1)^2.                 \tag{4}
\]
To prove this take a positive odd representative y of u modulo \(3^n\).
For a word contributing to (3), the inverse points
\(x_j=(y-Z_j)/L_j\) are integers. Indeed the congruence reduces to each
prefix and \(x_j=(2^{G_j}x_{j-1}-1)/3\), \(x_0=y\). Inductively they are
positive and odd. Different words yield different \(x_n\), since all
letters are recovered by the forward valuations. Fix \(d_n=s\), so
\(L=L_n\) is fixed. All these \(x_n\) lie in an interval of length
\(n/(3L)\), because \(0\le Z_n\le n/3\). Their total weight is at most
\(L+n/3\le1+n/3\). Sum over \(s\le8n\). The rest contributes at most
\[
  3^n\Pr(d_n>8n)\le(3(1+\sqrt2)/16)^n
\]
by the exponential moment at \(\sqrt2\). This proves (4).

The finite integer version is [Killed.lean](Killed.lean), especially
`safe_of_odd`, `Fiber.bound`, `Fiber.tail` and `killed_bound` in namespace
Kepler.Marked. For any finite collection with \(d_n\le h\), put the
corresponding \(x_n\)'s in \(J_s\) for each total s. The barrier on
all odd suffixes implies the barrier on every shortcut suffix. The
formal bound is
\[
      \sum_{s=0}^h 2^{h-s}3^n|J_s|
                 \le (8n(n+1)+4)2^h .
\]
It uses the binomial bound on parity masks for the tail. The identification
of the geometric words with the fibers and the limiting probability
statements are written arguments.

A key use of mixing is the following uniform bound, in Haar norm,
\[
        \|K_{n+1}^t-K_n^t\|_1\ll e^{-c\log^2(n+1)}
                    \qquad(1/2\le t\le1).               \tag{5}
\]
First impose the barrier only through \(r=\lfloor n/2\rfloor\). The cost
in either density's \(L^1\) norm is at most
\(\sum_{j>r}\Pr(S_j\le\log 2)\ll e^{-c n}\), by positive drift and a
Chernoff bound. For a fixed prefix of length r the remaining offset is
\(Z_r+L_r Z'\), an affine injection of \(\mathbb Z_3\) onto a coset of
\(3^r\mathbb Z_3\). Pushing forward both measures does not increase total
variation. The unrestricted suffix densities at depths \(n-r+1,n-r\)
differ in \(L^1\) by at most \(C e^{-c\log^2(n-r+1)}\), by Wren's
Proposition 5′ after dropping the clock. Indeed averaging the higher
density within each coset at the lower depth gives precisely the lower
density. Integrating over prefixes proves (5).

Consequently \(K_n^t\) converges a.e. and in every finite \(L^p\) to
\(K^t\), both for fixed t and in the product space. This follows from
summability using (4), (5) and interpolation. The following stronger
small-set estimate will be useful. For any measurable set E of Haar
measure \(s\le1\),
\[
              \int_E\sup_n K_n^1\,du\ll\Psi_C(s).       \tag{6}
\]
Indeed the first N terms have maximum \(O((N+1)^2)\), and the sum of
the norms of all subsequent increments is \(O(e^{-c'\log^2(N+1)})\).
Take \(N=\lceil\exp(B\sqrt{\log(e/s)})\rceil\) with B sufficiently
large. This argument works for fractional indicators \(0\le f\le1\)
of integral s. Below we may enlarge C and the implicit factor freely.
In particular \(\sup_{0\le w\le s}\Psi_C(w)\ll_C\Psi_C(s)\), as seen
by differentiating.

## 3. An explicit formula up to small total variation

Let \(\rho\ge0\) be a fixed, nonzero Gevrey-2 bump supported in
\((-1,2)\), and sample odd x with probabilities proportional to
\(\rho(\log_2(x/X))\). Write
\[
 K_\rho=\int e^v\rho(v/\log 2)\,dv,\qquad
 h(v)=e^v\rho(v/\log 2).
\]
The normalizing sum is \(XK_\rho/2+O_\rho(1)\). Take \(\alpha=1.001\),
\[
 b=\min(\log(X/R),\,0.001\log R),\qquad m=\lfloor0.04 b\rfloor.
\]
For \(b\ge2\), the smooth-source law on encoded z, including failure,
satisfies
\[
  \left\|p_\rho-q_{R,m}\right\|_{\ell^1}
            \ll_\rho e^{-c_\rho\log^2(b+1)},\qquad
  q_{R,m}(z)=\frac{2}{Dz}K_m^{z/R}(z),\quad q_{R,m}(\partial)=0 .
                                                        \tag{7}
\]
The approximation need not be normalized.

We give the argument because the real barrier in (3) must survive the
ternary averaging. It is a version of the passage-law argument in
[paper 7, §3](https://rstation.ai/problems/collatz/papers/7) using the
half-octave entrance. All following estimates may assume b sufficiently
large.

**Near scales.** First suppose \(X\le R^{\alpha^2}\), so
\(b\le\log(X/R)\le2.001 b\). Use \(N=\lfloor20 b\rfloor\). Except
on probability \(O(e^{-c b})\) there is an entrance within N odd
departures. To see this, odd classes modulo \(2^{3N+1}\) are uniform
under the smooth source up to \(O_\rho(2^{3N}/X)\) in total variation,
by summing the bounded-variation weight in each progression. Exact
valuation words with total at most \(3N\) have relative frequency
\(2^{-d_N}\), by solving successively modulo powers of two. Larger
totals have exponentially small probability under the geometric law.
Except on another exponentially small event \(S_N>2.5 b\), since
\(20D>2.5\). The forward value is then at most
\(4Xe^{-2.5 b}+3^N<R\), by summing the positive affine corrections.
Here \(3^N\le R^{0.022}\).

For a given z and a reversed word of length \(1\le k\le N\), the exact
conditions for first arrival from the odd source \(x=x_k\) are
\[
 Z_k\equiv z\pmod{3^k},\qquad
 x_j=(z-Z_j)/L_j>R\quad(1\le j\le k).                    \tag{8}
\]
The same inverse recursion as above works even for even z. The first
reversed letter records the halving count up to z and may be truncated.
All other letters are full valuations. Since \(2z>R\), all intermediate
shortcut values exceed R. This proves (8) in both directions and unique
counting.

Set \(r_z=\log(X/z)\). Up to total \(\ell^1\) error \(O_\rho(e^{-c b})\),
the finite-label mass is
\[
 \frac{2}{K_\rho z}\sum_{k=1}^N
  \mathbb E\big[3^k 1_{Z_k\equiv z\ (3^k)}
               1_{L_j<z/R,\ 1\le j\le k}\ h(S_k-r_z)\big].
                                                        \tag{9}
\]
Indeed \(1/X=L_k e^{S_k-r_z}/z\) and each word has probability
\(2^{-d_k}\). On the relaxed barrier \(Z_j\le k/3\). Replacing
\(\log(x_k/X)\) by \(S_k-r_z\) in the source weight costs
\(O_\rho(k/R)\) on a fixed enlarged compact range, outside which both
weights vanish. For each residue and k,
\[
          3^k\sum_{R/2<z\le R,\ z\equiv u\ (3^k)}1/z\ll1.
                                                        \tag{10}
\]
The relaxed barrier can differ from (8) only if z lies in one of the
intervals \((R L_j,R L_j+k/3]\), so there are \(O(k^2)\) possibly
incorrect integers per word. The cost is \(O_\rho(\sum_{k\le N} k^2 3^k/R)\).
All these errors, including source normalization, suffice for (9).

**Averaging.** Terms with \(k<m\) have exponentially small total by
(10) and Chernoff, since nonzero h requires \(S_k\ge b-O(1)\).
For \(k\ge m\) retain the barrier just through
\(l=\lfloor m/2\rfloor\), again at exponentially small total cost by
(10) and \(\sum_{j>l}\Pr(S_j\le\log 2)\ll e^{-c l}\).
Freeze the first l letters. Wren's joint mixing bound applies to the
remaining \(k-l\) letters, averaging their offsets within cosets at depth
\(m-l\) and keeping their total. Under \(Z_l+L_l Z'\) this is exactly
averaging at depth m for the full offset. The error summed over all z
and k is
\[
            O_\rho(N e^{-c\log^2(m-l+1)})
\]
by (10), or by duality testing against arbitrary signs on the z labels.
In (9), \(3^k1_{Z_k\equiv z\ (3^k)}\) is thus replaced by
\(3^m1_{Z_m\equiv z\ (3^m)}\). Restore the barrier through m only,
using (10) with m in place of k.

**Renewal.** After fixing the first m letters the remaining sum is
\[
   \sum_{i=0}^{N-m}\mathbb E h(S_i'-(r_z-S_m)).
\]
Except for prefix probability \(O(e^{-c b})\), one has
\(-0.1 b\le S_m\le0.5 b\) by Chernoff. Discarding the rest costs
\(O_\rho(N e^{-c b})\) by (10). On the retained event
\(0.5 b\le r_z-S_m\le2.2 b\). Completion to all \(i\ge0\) therefore
costs \(O_\rho(e^{-c b})\) by a lower-tail bound for \(S_i'\).
The renewal estimate of paper 7, Lemma 4′, after the change from base
two to natural logs gives
\[
                  K_\rho/D+O_\rho(e^{-c b^\kappa})
\]
with \(\kappa>0\). Restoring the discarded prefixes in the main term
proves (7) for near scales.

**Arbitrary larger scales.** Starting at \(X>R^{\alpha^2}\), reduce X
to \(X^{1/\alpha}\) repeatedly until the range
\((R^\alpha,R^{\alpha^2}]\) is reached. At one reduction from Y compare
both laws first at \(u=Y^{1/\alpha^2}>R\). The near-scale proof
gives the same approximant there, since b is \(0.001\log u\) at both
source scales. The law at R is a deterministic pushforward from that
at u, with failure mapped to failure. This costs at most
\(O_\rho(e^{-c\log^2\log u})\) per reduction. The \(\log\log u\)
values are spaced by \(\log\alpha\), so the sum is
\(O_\rho(e^{-c'\log^2\log R})\). This proves (7) in full.

For the sharp odd octave, sandwich its weight by fixed Gevrey-2
approximations in the log coordinate, with arbitrarily small integral
difference. The normalized discrete laws differ in \(\ell^1\) by an
arbitrarily small constant for all sufficiently large X. Thus for the
sharp law \(\|p-q_{R,m}\|_1=o(1)\) along any sequence with
\(R,X/R\to\infty\). Quantitative bounds hereafter use a fixed smooth
majorant equal to one on \([0,1]\).

## 4. Uniform near scales, including X close to R

We first establish the following auxiliary bound for the sharp source
when \(R\le X\le R^{\alpha^2}\),
\[
              p(A)+p(\partial)\ll\Psi_C(\delta)+R^{-c_0}
                                                        \tag{11}
\]
with some fixed \(c_0>0\). This step handles small X/R where a large-b
renewal approximation need not apply.

Use \(N=\lfloor0.02\log R\rfloor\). The first concentration argument
in §3 applies unchanged with \(b=0.001\log R\), since it only uses the
upper bound on \(X/R\). The event of immediate entrance contributes
\(O(1/R)\). For all other arrivals up to N, we use (8). The source
constraint and \(Z_k\le k/3\) force
\[
                     S_k\in I=[\log(X/R),\log(X/R)+3]
\]
for large R. In particular \(1/X\le e^3 L_k/R\). Hence the total
probability of such arrivals in A is at most a constant times
\[
      \sum_{k=1}^N\mathbb E\left[
        1_{S_k\in I}1_{L_j<1,\ 1\le j\le k} f_k(Z_k)\right],
 \quad f_k(u)=\frac{3^k}{R}\#\{z\in A:z\equiv u\ (3^k)\}.       \tag{12}
\]
Here A is in the encoded coordinate. On Haar space \(f_k\) is a
nonnegative martingale in the first k ternary digits of u, of mean
\(\delta\) and bounded by 2 for \(k\le N\).

For a level \(0<v\le2\), take disjoint Haar cylinders \(C_j\) recording
the first \(1\le j\le N\) at which \(f_j>v\). Their union has measure
at most \(\min(1,\delta/v)\). On the geometric path, consistency of
the residues \(Z_j\) gives the same first crossing cylinders. The
probability of crossing with the barrier still satisfied is at most
\[
           \sum_j \int_{C_j}K_j^1\,du
            \ll\Psi_C(\min(1,\delta/v))
\]
by (6). The expected number of visits to I at or after that stopping
time, conditional on its prefix, is bounded by an absolute constant.
Indeed restart at the first visit to I, if any, then the expected count
is bounded by \(1+\sum_{i\ge1}\Pr(S_i\le3)<\infty\). For an upper bound
we ignore all further barrier and level restrictions. Integrating these
bounds over v gives \(O(\Psi_{C'}(\delta))\) in (12), since
\(1+\log(2/\delta)\ll\exp(C''\sqrt{\log(e/\delta)})\).
This proves (11).

## 5. Small sets, with the scale chosen from their relative size

Here we use the external proposed finite bound (1) in
[the pursuit barrier argument at commit cc972f50](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/arithmetic/BARRIER.md),
together with its elementary fiber argument. This is the only dependency
of the exponent \(g=0.06102\). Independently one may replace g throughout
by the exponent in [paper 102, Lemma 4](https://rstation.ai/problems/collatz/papers/102),
using that lemma for the next display, with \((1+\log X)^3\) in place
of the squared factor. A polynomial of any fixed degree suffices.

For the sharp source or the fixed smooth majorant and \(X\ge R\) the
bound used is
\[
     p(A)+p(\partial)\ll (1+\log X)^2(\delta+R^{-g}).             \tag{13}
\]
For the smooth majorant this notation means the corresponding normalized
law, with the convention about trivial starts below R. Cover its support
by a bounded number of dyadic intervals \([2^M,2^{M+1})\). Sources
starting at most R contribute \(O(\delta)\). For those above R,
\(L=\lfloor\log_2 R\rfloor\le M\). Those not landing in
\(H=200000 M\) shortcut steps contribute \(O(M^2 R^{-g})\) by the
cited bound. When \(H>\lfloor R\rfloor\), (13) is trivial. Otherwise,
for each \(1\le i\le H\) and endpoint z, the cited fiber argument
with lower bound \(\lfloor R\rfloor\) on all earlier values counts at
most \(1+i2^M/\lfloor R\rfloor\) possible starting integers. Summing
over dates and endpoints gives (13).

Write \(s=\min(\log(1/\delta),g\log R)\), with \(\log(1/0)=+\infty\).
We seek a bound \(O(e^{-s+C\sqrt{s+1}})\). For
\(s\le c_*\log^2\log R\) with sufficiently small fixed \(c_*>0\),
(11) suffices for near scales. At larger X use (7) and the fixed smooth
majorant. Its error is \(O(e^{-s})\), and
\[
 \sum_{z\in A}q_{R,m}(z)
 \le\frac4D\int f_m(u)K_m^1(u)\,du\ll\Psi_C(\delta)
\]
by (6) since \(f_m\le2\). This handles the first range.

In the remaining range put
\[
             B=\exp\!\big(\exp(C_0\sqrt{s+1})\big).
\]
Choose \(C_0\) large in terms of \(c_*\) and the fixed smoothing constants,
so \(B\ge R^{\alpha^2}\). For \(X\le B\), (13) suffices immediately.
For \(X>B\) use the smooth majorant and the reductions of §3 until the
first scale \(Y\le B\), hence \(Y>B^{1/\alpha}\). The smallest
comparison threshold u exceeds \(B^{1/\alpha^2}\). The sum of errors is
\(O(e^{-s})\) by increasing \(C_0\). Use (13) at Y to finish. This
proves (1), including failure, since \(e^{-s}=\max(\delta,R^{-g})\).

## 6. Passage to entropy and moments

For \(m\to\infty\) as in §3, the empirical measure of
\[
                \frac R2 q_{R,m}(z)=\frac{K_m^{z/R}(z)}{D z/R}
\]
under uniform z converges weakly to the law of Q under \(\lambda\).
To see this test against a bounded Lipschitz function. On each residue
class modulo \(3^m\) the expression in t is the product of a bounded
decreasing factor and an increasing function bounded by \(O((m+1)^2)\).
The test has variation \(O((m+1)^2)\), so replacing the grid by a real
integral costs \(O(3^m(m+1)^2/R)\) in the averaged test. This tends to
zero. Averaging the classes now integrates over Haar exactly. Apply (5).
The same argument works for every fixed positive power, by (4) and
monotonicity of \((K_m^t)^a\), together with finite-moment convergence.
In particular \(\int Q\,d\lambda=1\) by (7).

The sharp-source approximation from §3 implies the same weak limit for
\(q(z)=(R/2)p(z)\) including the extra failure site, whose counting
weight is \(2/R\). To upgrade it, apply (1) to the labels with
\(q(z)>e^u\), \(u\ge0\). There are at most \((R/2)e^{-u}\) of them
and \(u\le\log(R/2)\) whenever this set is nonempty. For any
\(0<g'<g\),
\[
                   \sum_{q(z)>e^u} p(z)\ll_{g'}e^{-g'u}.
\]
The negative tail of \(\log q\) under p is \(O(e^{-u})\) by counting.
These bounds give uniform integrability of \(q^a\) for \(0<a<1+g\)
and of \(q\log q\) under counting measure scaled by \(2/R\). They
also prove the uniform entropy estimate in Theorem A without any lower
bound on X/R other than 1. This proves (2). Since \(Z_n\not\equiv0\)
modulo three for \(n\ge1\), Q vanishes on the nonunits. Jensen on the
complement gives \(\int Q\log Q\ge\log(3/2)\).

All conclusions about limits from infinity follow first by taking the
source scale to infinity at fixed R in uniform bounds and then by the
same approximations, or by a diagonal choice of source scales. No
countable additivity of natural density is required.

## 7. Limits of the argument

A trajectory which first drops to a fixed small ancestor and later
ascends very high is invisible to the first-entrance bound there. The
all-moment estimate concerns a barrier-restricted process on Haar space.
It does not prove all-moment estimates for the unrestricted Syracuse
density, or a uniform upper bound of order \(1/R\) on actual landing
atoms. The \(R^{-g}\) term still permits exceptional delayed trajectories.
