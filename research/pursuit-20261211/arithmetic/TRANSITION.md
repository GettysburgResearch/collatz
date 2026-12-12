# The transition at the last denominator factor

**Proposed written theorem.** Start with an odd p in \([P,2P)\),
uniformly. Apply the next-odd map r times to \(p/3^r\), keeping
the assigned powers of three even after accidental cancellation.
At a remaining exponent \(j\ge1\) the exact update is
\[
     a=v_2(p+3^{j-1}),\qquad p\gets(p+3^{j-1})/2^a,\qquad j\gets j-1.
\]
Let \(\mu_{r,P}\) denote the law of the final positive odd integer.
Put \(L=\log_2 P\), \(\sigma=\sqrt{2r}\), and consider the window
\[
                 (L-2r)/\sigma\longrightarrow z\in\mathbb R .
\]
Write \(\phi,\Phi\) for the standard normal density and distribution
function. Let \(S_r\) be a sum of r independent geometric gaps
with \(\Pr(G=a)=2^{-a}\) for integers \(a\ge1\). Write
\(b_r(s)=\Pr(S_r=s)\) and \(v_s=(s-2r)/\sigma\).
For \(s<L\) let \(J_s\) be uniform on the odd integers of
\([P2^{-s},2P2^{-s})\), taking any probability if empty.
Let \(\pi(y)=2f(y)\) on the odd integers, with f the
[real density](DENSITY.md). It is a probability by
[the diagonal calculation](DIAGONAL.md).

With errors in the **sum of absolute values** over odd y,
\[
 \begin{aligned}
 \mu_{r,P}
    &=(1-\Phi(z))\pi+\sum_{s<L} b_r(s)J_s+o(1),\\
 \sigma(\mu_{r,2P}-\mu_{r,P})
    &=-\phi(z)\pi-\sum_{s<L} v_s b_r(s)J_s+o(1).                 \tag{1}
 \end{aligned}
\]
Thus the mass splitting off to infinity is \(\Phi(z)\). In
particular for any bounded test b having mean h on growing
odd octaves, put \(\alpha=\sum_y\pi(y)b(y)\). Then
\[
 \begin{aligned}
  \mu_{r,P}(b)&\longrightarrow (1-\Phi(z))\alpha+\Phi(z)h,\\
  \sigma(\mu_{r,2P}(b)-\mu_{r,P}(b))&\longrightarrow
                                      \phi(z)(h-\alpha).          \tag{2}
 \end{aligned}
\]
The change across a factor two has its own asymptotic. It does
not follow just by subtracting two limits of the first kind.

Moreover, let \(\mu^1,\mu^2\) denote the output laws conditioned
on the first gap being one and at least two, respectively.
These are the two odd classes modulo four, with their roles
chosen by the parity of r. Then
\[
 \begin{aligned}
     \sigma(\mu^1-\mu^2)&=
          -2\phi(z)\pi-2\sum_{s<L}v_s b_r(s)J_s+o(1),\\
     \sigma\|\mu^1-\mu^2\|_1
         &\longrightarrow 2\left(\phi(z)+
                       \int_{-\infty}^z |v|\phi(v)\,dv\right).
                                                                    \tag{3}
 \end{aligned}
\]
Hence a single low binary digit remains detectable at the
inverse square-root scale in this window, even if the complete
integer at the last assigned odd departure is the only observation.

## 1. A prefix with an exact integer endpoint

For k prescribed consecutive gaps \(a_1,\ldots,a_k\), put
\(s_i=\sum_{j\le i}a_j,\ s_0=0,\ s=s_k\). Repeated substitution
gives the identity for the odd label u at level \(\ell=r-k\):
\[
          u=2^{-s}p+3^\ell Z,\qquad
       Z=\sum_{j=1}^k3^{k-j}2^{s_{j-1}-s}.                        \tag{4}
\]
Conversely every positive odd u in the interval on the right
as p ranges through \([P,2P)\) gives one admissible input p,
by reversing the displayed integer equation. Distinct words of
fixed length give disjoint sets of p. [Lean](Transition.lean)
checks realization and disjointness. For independent geometric
gaps \(\mathbb E Z=k/3\), since the real forward update is
\((3Z+1)/2^a\) starting from zero and \(\mathbb E2^{-a}=1/3\).

Use
\[
       \ell=\lfloor r^{0.505}\rfloor,\quad k=r-\ell,\qquad
             D=r^{0.497}.
\]
For the moment restrict to \(|s-2k|\le r^{0.503}\). On this
range \(P2^{-s}=2^{2\ell+o(\ell)}\).
We may first sample the prefix independently, then use the uniform
odd law on the **unshifted** interval
\([P2^{-s},2P2^{-s})\), with an error smaller than any negative
power of r in the joint law of prefix and u.

Indeed each word in the range above has weight \(2^{-s}\)
times \(1+O(2^s/P)\) in the original experiment, by counting
odd labels. Conditional on the word, shifting the interval back
has sum cost \(O((1+3^\ell Z)2^s/P)\). Take expectations and
use \(\log_2 3<2\). The omitted independent probability is
\(O(\exp(-c r^{0.006}))\) by the exponential moment near zero.
The same bound up to negligible error for actual omitted mass
follows by subtraction from one. This comparison also holds with
\(2P\) and with a restriction on the first gap, since both first
classes have probability \(1/2+O(1/P)\).

Let \(K_s\) denote the output law at the end of the remaining
\(\ell\) deterministic steps from that unshifted odd interval.
Use any probability if the interval is empty. We have obtained,
in sum norm for arbitrary fixed A,
\[
 \begin{aligned}
 \mu_{r,P}&=\sum_s b_k(s) K_s+O_A(r^{-A}),\\
 \mu_{r,2P}-\mu_{r,P}&=\sum_s (b_k(s+1)-b_k(s))K_s+O_A(r^{-A}).
                                                                    \tag{5}
 \end{aligned}
\]
Here the index runs through all integers and the mass functions
are extended by zero. For the second identity the interval for
\(2P\) at index \(s+1\) is exactly that for P at s. This comparison
precedes any treatment of the final \(\ell\) steps.

## 2. The two sides of the transition

On the retained range with \(s+2\ell\ge L+D\), the input size
is between \(3^\ell\) and \(2^{2\ell-\ell^{0.98}}\), because
\(0.505\cdot0.98<0.497\). By
[Meshes, (3)](../symbolic/Symbolic63Meshes.md) we may replace
\(K_s\) by \(\pi\) with a superpolynomially small error.
This is the key analytic input.

When \(s+2\ell\le L-D\), use independent gaps again, now for
the last \(\ell\) steps. Restrict their total t by
\(|t-2\ell|\le D/2\). The omitted probability is exponentially
small in a positive power of r. With \(\ell\) replaced by zero
in the shift of (4) and output interval length at least \(2^{D/2}\),
the same counting argument applies, using the expected offset
\(\ell/3\). Thus
\[
           K_s=\sum_t b_\ell(t) J_{s+t}+O_A(r^{-A}),               \tag{6}
\]
where the unused \(J_{s+t}\) for \(s+t\ge L\) can be arbitrary.
Between the two ranges there is total probability \(o(1)\)
by the central limit theorem, since \(D=o(\sqrt r)\).

For the difference in (5) we need the elementary score estimate
\[
 \sum_s\left|\sigma(b_k(s+1)-b_k(s))+
                      \frac{s-2k}{\sigma} b_k(s)\right|=o(1).     \tag{7}
\]
Indeed for \(s\ge k\) the ratio \(b_k(s+1)/b_k(s)\) is
\(s/[2(s-k+1)]\) by counting compositions. On the retained
range the denominator is \(2r(1+o(1))\) uniformly, and the
centered count divided by \(\sigma\) has bounded second moment.
The tails, including \(s=k-1\), cost \(o(1)\) even after
multiplication by \(\sigma\). Thus the middle range also costs
\(o(1)\) in the scaled difference.

For independent s and t of the indicated laws we have
\(\mathbb E|t-2\ell|/\sigma=o(1)\). In (6) we can therefore
replace the signed weight \((s-2k)/\sigma\) by \(v_{s+t}\).
On either side the cutoff \(s+2\ell<L\) can be replaced by
\(s+t<L\), since the changed probability is \(o(1)\) and the
weights have bounded second moments. The upper-side probability
and first centered moment tend respectively to \(1-\Phi(z)\)
and \(\int_z^\infty v\phi(v)\,dv=\phi(z)\). Convolution gives
\(b_r\) on the other side. This proves (1). To obtain (2), the
octaves in this sum can be taken to start above \(2^{D/2}\)
up to \(o(1)\) cost. Their b-means tend uniformly to h there,
and \(\int_{-\infty}^z v\phi(v)\,dv=-\phi(z)\).

## 3. A test with the lowest two bits

In the independent experiment the first gap, given that it is
at least two, is one plus a fresh geometric gap. Its excess over
the first gap in the other class thus has mean two.
More explicitly (5) gives
\[
       \mu^1-\mu^2=\sum_s(b_{k-1}(s-1)-b_k(s-1))K_s+O_A(r^{-A}).
\]
For \(s\ge k\) the coefficient is
\[
     b_k(s)\left(\frac{2(k-1)}{s-1}
                      -\frac{2(s-k)}{s-1}\right).
\]
After scaling this equals \(-2(s-2k)b_k(s)/\sigma\) up to a
total \(o(1)\) error, by the same estimate as in (7).
This proves the first assertion of (3). The contributing
large odd intervals in (1) are disjoint. The part of \(\pi\)
on their union after removing the negligible boundary tends to
zero. The sum norm thus adds asymptotically, giving the second
assertion.

## 4. What the discrepancy would measure for Collatz

Use b equal to one on positive odd starts which never hit 1,
and zero otherwise. By [the diagonal formula](DIAGONAL.md),
\(\alpha=1-2L_*\), where \(L_*\) denotes the normalized limit
in (2) of that note. Here h is the natural density of the
missing basin, which is also its odd-relative density by
invariance under doubling. One may use the basin density input
in [the terminal parity test](ONEBIT.md) together with natural
density of the basin of 1 as in [the adjacent clock test](JUMPS.md).
If \(h\ne\alpha\), the signed difference between the two
modulo-four classes is asymptotic to
\(2(h-\alpha)\phi(z)/\sqrt{2r}\).
Showing that this difference is smaller would force \(h=\alpha\).
We do not establish that equality or claim that equality alone
settles the conjecture. Equations (1) and (3) concern rational
starts with a prescribed denominator. The estimates beyond
[the gap identities](Transition.lean) are written arguments.
