# The sharp integrability threshold for ternary harmonic functions

**Status.** Proposed written results. The supercritical moment estimate
and the construction of signed solutions below use elementary arguments.
The endpoint uniqueness proof imports the linear energy bound of
[Weaver, paper 146, §7](https://rstation.ai/problems/collatz/papers/146).
For uniqueness among positive measures, including singular ones, we use
the separate proposed joint floor in [PR229, LOCAL, (2)](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/arithmetic/LOCAL.md).
We give an independent argument for positive densities. These results
describe a transfer operator. They do not classify ordinary integer
trajectories.

## 1. Results

Work on the 3-adic integers with probability Haar measure m. Write
\[
  F_g x=(3x+1)2^{-g},\qquad L_g=3\cdot2^{-g},\qquad g=1,2,\dots .
\]
Let \(P h(x)=\sum_g 2^{-g}h(F_g x)\). Its Haar adjoint is
\[
         K f(y)=\sum_{g:\ 2^g y\equiv1\ (3)} L_g f((2^g y-1)/3).
\]
These operators are bounded on each \(L^r(m)\), \(1\le r\le\infty\),
by the change of variables and interpolation. We use \(K^*\) on measures
in the sense \(\int f\,d(K^*\nu)=\int Kf\,d\nu\), so
\(K^*(h m)=(P h)m\). Put
\[
        W_n=K^n1,\qquad
        R_p=\tfrac13\sum_g L_g^p=\frac{3^{p-1}}{2^p-1}.
\]
In particular \(R_1=R_2=1\) and \(R_p>1\) for \(p>2\).

**Theorem 1 (uniform supercritical estimate).** For each \(p>2\), every
measurable A and every \(n\ge0\),
\[
      R_p^n m(A)\le\int (K^n1_A)^p\,dm\le C_p R_p^n m(A).        \tag{1}
\]
Moreover the sharp power norm on every \(L^p\), \(1<p<\infty\), is
\[
               \|K^n\|_{p\to p}=\|W_n\|_p .                 \tag{1a}
\]
In particular \(R_p^{-n}\int W_n^p\,dm\) increases to a finite nonzero
limit. This removes the polynomial factor in the upper estimate of
[Weaver, paper 9, Theorem 9](https://rstation.ai/problems/collatz/papers/9).
We adapt that proof. The key point is to spend a little extra exponent
on the real offset to sum over **all** clock levels at bounded cost.

**Theorem 2 (sharp signed threshold).** For \(2\le r\le\infty\), the
solutions of \(P h=h\) in \(L^r(m)\) are exactly the constants. For every
\(1\le r<2\), their real vector space is infinite-dimensional. In fact
there are nonnegative functions \(H\in L^r(m)\) with
\[
                              P H=H+1.                         \tag{2}
\]
Thus on this side of the threshold even the range of \(P-I\) contains
the constant 1.

**Theorem 3 (positive measures).** Every nonnegative integrable fixed
density is constant. More generally the only finite positive solutions
of \(K^*\nu=\nu\) are multiples of Haar. The latter assertion uses the
joint floor identified above.

The distinction between positive and signed is essential. Another
distinction concerns the reference measure. The contraction chain has
its own stationary law \(W\,dm\), where \(W_n\to W\) in \(L^1(m)\).
We state the threshold in Haar spaces. A nonnegative solution of (2)
cannot be integrable under the stationary law.

## 2. Proof of Theorem 1

For a word \(w=(g_1,\ldots,g_n)\) write
\[
 d_i=\sum_{j\le i}g_j,\qquad L_{[i]}=3^i2^{-d_i},\qquad
 L_w=L_{[n]},\qquad
 Z_w=\tfrac13\sum_{i=1}^n L_{[i]},\qquad V_w=Z_w/L_w .
\]
Then \(F_w=F_{g_1}\cdots F_{g_n}\) is \(x\mapsto Z_w+L_w x\).
Each word contributes \(L_w 1_{F_w A}\) to \(K^n1_A\) and
\(m(F_w A)=3^{-n}m(A)\). Dropping the cross terms gives the lower
bound in (1).

For fixed y let \(N_d\) count the words with \(y\in F_w A\) and total
\(d_n=d\). At this clock the \(V_w\)'s are spaced by at least one.
Indeed the differences are ordinary integers, by congruence of offsets
at depth n and the common denominator \(2^d\). For injectivity choose a
positive odd representative of y modulo \(3^n\). Every legal inverse
word then gives a positive odd starting integer, since the prefix
congruences give integral inversions and \((2^g z-1)/3\) is odd and
positive whenever integral for odd positive z. Equal offsets and clocks
give identical starting integers, hence the same forward valuations.
This spacing argument does not require A to contain any ordinary
integers.

Fix \(p>2\) and take \(0<\epsilon<1\) sufficiently small that
\(R_{1-\epsilon}<R_p\). Put \(q=p-1+\epsilon\). For the dyadic weights
\(b_d=3^n2^{-d}\) we have
\[
     \left(\sum_d b_d N_d\right)^p
                 \le C_{p,\epsilon}\sum_d b_d^p N_d^{p+\epsilon}.
                                                               \tag{3}
\]
To prove it denote the p-th root of the right-hand sum before its
constant by B. We may assume \(0<B<\infty\). Since the counts are
integers, \(N_d>0\) implies \(b_d\le B\), and
\[
          b_d N_d\le B^{p/(p+\epsilon)} b_d^{\epsilon/(p+\epsilon)}.
\]
Summing this geometric series where \(b_d\le B\) proves (3).
By the spacing and nonnegativity of \(V_w\),
\[
 N_d^{q+1}\le(q+1)\sum_{w:\ d_n=d,\ y\in F_w A}(1+V_w)^q .
\]
Thus integrating (3) gives
\[
    \int (K^n1_A)^p\,dm
         \le C_{p,\epsilon} R_p^n m(A)\ \mathbb E_p(1+V_w)^q,    \tag{4}
\]
where under \(\mathbb P_p\) the independent letters have probabilities
\(\pi_p(g)=L_g^p/(3R_p)\).
In reverse order \(3V_w\) is the sum of products of the first j
reciprocal multipliers, \(0\le j<n\). Each factor has q-th moment
\(R_{p-q}/R_p<1\). Minkowski now bounds the q-norm of this sum by a
geometric series uniformly in n. This proves (1). The monotonicity
claim follows from \(\int (Kf)^p\,dm\ge R_p\int f^p\,dm\) for
nonnegative f.

To obtain (1a), pointwise Hölder on the positive kernel gives
\[
              |K^n f|^p\le W_n^{p-1}K^n(|f|^p).
\]
Since \(W_n^{p-1}\) only depends on n ternary digits,
\(P^n(W_n^{p-1})\) is constant, with value \(\int W_n^p\,dm\) by
duality. Integration proves the upper bound, attained by the constant
input. See also [the spectrum calculation](SPECTRUM.md).

## 3. Uniqueness in the square-integrable class

Write \(\mathcal F_j\) for the first j ternary digits. If v is a bounded
\(\mathcal F_j\)-measurable function with
\(\mathbb E(v\mid\mathcal F_{j-1})=0\), \(j\ge1\), then Kv is the same
kind of difference at level \(j+1\). Indeed it is
\(\mathcal F_{j+1}\)-measurable, and for any test measurable at level j
its pairing is zero since P takes that test down to level \(j-1\).

Consequently \(K^n v\), \(n\ge0\), are mutually orthogonal.
The linear energy result in paper 146 gives
\[
           \|K^n v\|_2^2\le\|v\|_\infty^2\|W_n\|_2^2
                           \ll_v n+1.
\]
If \(h\in L^2(m)\) is fixed by P then
\(\langle h,K^n v\rangle=\langle h,v\rangle\) for every n. A nonzero
pairing would contradict Bessel's inequality by divergence of
\(\sum (n+1)^{-1}\). Thus h annihilates every ternary martingale
difference and is constant. The same proof rules out nonconstant
peripheral eigenfunctions in \(L^2\) for eigenvalues of modulus one.

## 4. Finite measures at the larger eigenvalue

To construct signed solutions below the threshold, put
\[
        p>2,\qquad t=p-1,\qquad p'=p/(p-1),\qquad
        B=R_p/R_t=3(2^{p-1}-1)/(2^p-1).
\]
Thus \(1<B<3/2\). Use the probability \(\sigma\) on \(\mathbb Z_3\)
obtained by the convergent address
\(\lim_n F_{g_1}\cdots F_{g_n}(0)\) with independent letters of law
\(\pi_t\). It satisfies
\(\sigma=\sum_g\pi_t(g)(F_g)_*\sigma\). On applying \(K^*\), the
matching inverse branch alone shows
\[
                     K^*\sigma\ge\sum_g L_g\pi_t(g)\sigma=B\sigma.
\]
In particular \(\tau_n=B^{-n}(K^*)^n\sigma\) increases as a measure.
Let \(V_j^{(t)}\) be the cylinder density of \(\sigma\) at depth j.
For all y,
\[
             V_j^{(t)}(y)=R_t^{-j}\sum_{w:\ y\in F_w\mathbb Z_3} L_w^t
                          \le R_t^{-j} W_j(y)^t,               \tag{5}
\]
with words of length j. Hence
\[
       \tau_n(\mathbb Z_3)=B^{-n}\int W_n V_n^{(t)}\,dm
                          \le R_p^{-n}\int W_n^p\,dm\ll_p1.
\]
The limit \(\tau\ge\sigma\) is a nonzero finite measure with
\(K^*\tau=B\tau\).

We need the **spatial regularity** of this eigenmeasure. In fact it
is a finite positive mixture of affine isometric images of \(\sigma\).
To see this, evaluate \((K^*)^n\sigma\) using the n-letter decomposition
of \(\sigma\). In each summand first apply a word map \(F_v\) of
length n, then a legal inverse \(F_w^{-1}\) of length n. Legality is
independent of the original point, since the maps have matching
3-adic depth. Every nonempty pair gives the isometry
\[
       x\longmapsto (L_v/L_w)x+(Z_v-Z_w)/L_w
\]
of \(\mathbb Z_3\). The coefficients of the images are positive and
constant. For \(\tau_n\) their sum is the total mass, uniformly bounded.
Thus the same mixture representation holds for \(\tau\) by weak
compactness on the compact group of affine isometries. The norm bounds
below also follow directly before taking the limit.

Write \(T_j(y)=3^j\tau(y+3^j\mathbb Z_3)\). A trit cylinder of depth
j maps bijectively onto another such cylinder under each isometry.
The mixture and \(\tau\ge\sigma\) give for every \(1\le r\le\infty\)
\[
          \|V_j^{(t)}\|_r\le\|T_j\|_r\le
          \tau(\mathbb Z_3)\|V_j^{(t)}\|_r .                 \tag{6}
\]
In particular (5) and (1) give
\[
       \|T_j\|_{p'}\ll_p R_t^{-j}\|W_j\|_p^t
             \ll_p A_0^j,\qquad A_0=R_p^{1/p'}/R_t .         \tag{7}
\]
Note the strict gain \(A_0/B=R_p^{-1/p}<1\).

## 5. A Poisson equation with a constant right side

The potential calculation adapts [PR224, negative poles and Riesz
transport, formula (8)](https://github.com/GettysburgResearch/collatz/blob/8f4a0f24d95d6e1ec60af733a19cac07363d79ca/research/astra-open-horizon-20261129/explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md).
The measure in §4 uses a biased random address, which permits the
integrability to approach the critical exponent.

Let \(\beta=1-\log_3 B\), so \(0<\beta<1\), and set
\[
  G_p(x)=\int |x-y|_3^{-\beta}\,d\tau(y)
      =\tau(\mathbb Z_3)+(1-3^{-\beta})\sum_{j\ge1} B^{-j} T_j(x).
                                                               \tag{8}
\]
This expansion follows by summing the geometric increments of the
kernel on nested cylinders. By (7), \(G_p\in L^{p'}(m)\).
For each legal g,
\(|F_g x-y|_3=3^{-1}|x-F_g^{-1}y|_3\), while the distance for an
illegal branch is one. Thus, using the positive series,
\[
             P G_p=3^{\beta-1} I_\beta(K^*\tau)+c_p
                   = G_p+c_p,                                \tag{9}
\]
where \(I_\beta\) denotes the integral kernel of (8) and
\(c_p=\sum_g 2^{-g}\tau\{y:2^g y\not\equiv1\ (3)\}\).
At each y at least one parity is illegal, so
\(c_p\ge\tau(\mathbb Z_3)/3>0\). Consequently \(H_p=G_p/c_p\)
solves (2).

For every \(s>1\), (8), \(\tau\ge\sigma\) and the diagonal terms in
(5) give, for all j,
\[
                 \|H_p\|_s^s\gg_{p,s}
                           \bigl(R_{ts}/R_p^s\bigr)^j .        \tag{10}
\]
In detail, raise \(B^{-j}V_j^{(t)}\) to s, keep the individual word
powers and use \(m(F_w\mathbb Z_3)=3^{-j}\). Since \(\log R_u\) is
strictly convex on \(u>0\), \(p=(2+2t)/2\) and \(R_2=1\), the ratio
in (10) is strictly above one at \(s=2\). It remains above one for
some \(s_p\in(p',2)\). Thus \(H_p\notin L^{s_p}\).

Given any \(1\le r<2\), choose \(p_1>2\) with \(p'_1>r\) and then
\(p_{i+1}>2\) so close to two that \(p'_{i+1}>s_{p_i}\).
All the differences \(H_{p_i}-H_{p_{i+1}}\) are fixed by P in
\(L^r(m)\). They are linearly independent. In a purported nonzero
finite relation the first index with a nonzero coefficient would force
\(H_{p_i}\in L^{s_{p_i}}\), because every later function belongs to
that space. This contradiction proves Theorem 2.

## 6. Positive fixed densities and measures

For nonnegative integrable densities one may use the following direct
argument. The known \(L^1\) convergence \(W_n\to W\) follows from
Tao's fine-scale theorem, or from the uniform \(L^s\) bound at any
\(1<s<2\) and martingale convergence. Moreover W is positive a.e. on
the units, as in [paper 9, proof of Theorem 8](https://rstation.ai/problems/collatz/papers/9).
For a bounded test h,
\[
                  P^n h\longrightarrow \int hW\,dm
                          \quad\text{in }L^1(m).
\]
For locally constant tests this holds exactly at sufficient depth.
Approximate a bounded test by bounded cylinder functions in \(L^s\)
for a sufficiently large finite s, using
\(\|P^n v\|_1\le\int |v|W_n\,dm\) and uniform boundedness of the
conjugate norms of \(W_n\).

If \(h\ge0\) is fixed and nonzero, it cannot vanish a.e. on the units
because P reads only those values. Hence \(\int(h\wedge1)W\,dm>0\).
Since \(h\ge P^n(h\wedge1)\), h has a positive essential lower bound.
Subtracting its essential infimum and repeating proves constancy. This
also explains why nonconstant solutions in §5 must change sign.

For a positive finite measure \(\nu=K^*\nu\), even if singular, use the
source-trit floor. Let A be one ternary cylinder of depth j and residue
r. For \(n\) sufficiently large relative to j, a fixed unit y and
\(|s-2n|\le\sqrt n\), a word of total s contributes to
\(K^n1_A(y)\) exactly when
\[
               Z_w\equiv y-3^n2^{-s}r\pmod{3^{n+j}}.
\]
This is a single unit class. By LOCAL (2) the sum of \(3^n2^{-s}\)
over these words is at least \(c3^{-j}/\sqrt n\), uniformly in y, s
and j within that range. We have only dropped a near-zero real window.
Summing over the central s gives \(K^n1_A\ge c' m(A)\) on the units.
Thus
\[
                   \nu(A)\ge c'\nu(\mathbb Z_3^\times)m(A).
\]
Finite unions and regularity extend the domination to all Borel sets.
If \(\nu\ne0\), its unit mass is positive because K vanishes on the
nonunits. Subtract the largest nonnegative multiple of m dominated by
\(\nu\). The remainder is positive and invariant and would dominate a
further positive multiple if nonzero. This proves Theorem 3.

## 7. Scope of the rigidity

The theorem concerns exactly the ordinary geometric transfer at exponent
one. A hypothetical escaping component naturally supplies atomic
weights proportional to reciprocal corrected height. Their sum over
the entire component need not be finite. A power greater than one makes
the atomic series summable but changes the operator. Thus the positive
uniqueness assertion alone supplies no exclusion of that component.
