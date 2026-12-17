# Three offsets and the projective curve of their ratios

**Proposed written theorem.** Assume rational-point Vojta as in
[Triples](../offsets/TRIPLES.md). Take three dates \(0<i<j<l\to\infty\)
on positive odd trajectories of distinct states, with launch X fixed
or varying subject to \(\log X=o(l)\). Use binary logs and write
\[
        Y_n=\frac{2^{A_n}x_n}{3^n X},\qquad
        f_n=Y_n-1=\frac{C_n}{3^n X}.
\]
Suppose the triple is generic on an irreducible surface over the
rationals and all pairs are generic in the plane. If the projective
point
\[
                             [f_i:f_j:f_l]                       \tag{1}
\]
lies on a fixed algebraic curve, then its irreducible projective
locus is a line and
\[
                        l-i=O(1),\qquad A_j-A_i=O(1).           \tag{2}
\]
In particular \(f_i/f_j,\ f_l/f_j\) are algebraically independent
on the surface unless (2) holds. This test applies to any projected
triple, regardless of how many other coordinates are present. The
proof needs no hypothesis about repeated primes.

## 1. The ruled surface

Pass to limits with height scale \(H=\gamma l\), where
\(\gamma=\log_2 3\). Use
\[
 L_n=\lim n/l,\quad K_n=\lim A_n/H,\quad H_n=\lim\log x_n/H,\quad
 M=\lim-\log(Y_l-Y_i)/H,\quad d=1-1/\gamma<1/2 .
\]
By [Torus §1](TORUS.md) the real \(f_n\) have log absolute value
\(o(H)\), \(H_n+K_n=L_n\), \(K_l\ge1-d\), and
\[
                           H_i+H_l-M\le d .                     \tag{3}
\]
For the common divisor let
\[
             g=\lim\log\gcd(C_i,C_j,C_l)/H .
\]
The pair estimate in [Torus (2)](TORUS.md) gives \(g\le d\).
Indeed the gcd of the pair divides the excess over the radical
of the pair. All subsequential limits used here exist after
restriction, with nonnegative values.

Let \(\Gamma\) be the smooth projective normalization of the image
curve in (1). The image has positive dimension by pair genericity.
The pullback of the hyperplane bundle is a line bundle \(\mathcal L\)
of positive degree b. Write \(a_i,a_j,a_l\) for its three generating
sections. Over \(\Gamma\) take the smooth ruled surface W obtained
by compactifying each fiber of \(\mathcal L^{-1}\) to a projective
line. Write \(\pi:W\to\Gamma\) and let Z and I be its zero and
infinity sections. The three functions on W are
\[
                             f_n=u a_n
\]
with u in the dual line. They define a birational map from W to
the closure of the affine cone over the projective image curve.
The triple's affine locus is this cone, by dimension and
irreducibility. In particular the points lift generically to W.

The map to \(\mathbb P^3\) with affine coordinates \(f_i,f_j,f_l\)
is a morphism with inverse hyperplane at infinity I. The sections
\(a_n\) have no common zero. If S denotes the graph \(1+u a_l=0\),
then
\[
         S\sim I,\qquad I-Z\sim\pi^*\mathcal L,\qquad
                       K_W+Z+I\sim\pi^*K_\Gamma.                \tag{4}
\]
The first two relations follow from the divisors of \(1+f_l\)
and \(f_l\). For the third, wedge the pullback of a rational
differential on the base with \(du/u\) in a local trivialization.
The change of trivialization adds a base differential to the
second factor and hence does not affect the wedge.

The heights at the lifted points satisfy
\[
   h_I=H+o(H),\qquad h_{\pi^*\mathcal L}=(1-g)H+o(H),\qquad
   h_Z=gH+o(H).
\]
Indeed the projective triple has integer representative
\((3^{l-i}C_i,3^{l-j}C_j,C_l)\), whose gcd is exactly the stated
common divisor since \(3\nmid C_l\). Its maximum has log
\(H+o(H)\). The affine height adds \(3^l X\) to this list,
reducing the log gcd to at most \(\log X=o(H)\). Also
\[
                    h_{\pi^*K_\Gamma}\ge -2(1-g)H/b-o(H).
\]
For genus zero, \(b K_\Gamma+2\mathcal L\) in additive notation
is trivial by Riemann–Roch. In positive genus the canonical
divisor has an effective representative.

## 2. Three places on the base curve

Let V be the reduced set of zeros of \(a_i\) or \(a_i-a_l\),
omitting the zeros of \(a_l\). At two, three and infinity the
local height of the zero divisor of \(a_l\) is \(o(H)\), since
\(\max |f_n|_v/|f_l|_v\) has log \(o(H)\) there. At two all the
\(f_n\) are units. At three their absolute values increase with n.
At infinity the positive \(f_n\) increase as well.
The local heights of the reduced V at the same places are bounded
below respectively by
\[
                    (K_i,\ 1-L_i,\ M)\,H/b-o(H).                \tag{5}
\]
Indeed at two use \(f_i-f_l=Y_i-Y_l\), of order exactly \(A_i\).
At three use \(|f_i/f_l|_3=3^{i-l}\), and at infinity use the
real gap. The local expressions for the unreduced hyperplane
sections use the maximum of the three projective coordinates.
Dividing by b bounds all multiplicities, and the omitted zeros
cost \(o(H)\) by the first observation.

Use the reduced boundary \(Z+I+S+\pi^*V\). The only possible
failure of normal crossings is over \(I\cap S\), above the zeros
of \(a_l\), away from V. Resolve just there, taking the full
reduced inverse boundary. Every exceptional component has height
\(o(H)\). To see this, it is bounded as an effective divisor by
the pullback of I and also by the pullback of the zero divisor
of \(a_l\) on the base. Away from two, three and infinity the
local heights of I sum to at most \(\log X+O(1)\), by the
denominators of the \(f_n\). At the three indicated places use
the second comparison and the local bound for \(a_l\) above.
These effective comparisons use standard model heights with
summable bounded errors. Thus all discrepancies in pulling back
the log canonical divisor cost \(o(H)\).

The truncated count at I is negligible. At Z it is at most
\(h_Z+O(1)\). At S it is at most \(h_S-K_l H+o(H)\), since
the graph is cut out in the affine chart by \(Y_l=0\) and
its local height at two is \(A_l+O(1)\). At \(\pi^*V\) the count
is at most its height less the three contributions in (5), up
to \(o(H)\). The count on the resolution is bounded by the sum
of these counts up to a fixed bad set of primes, by properness
and the images of the boundary components. Apply Vojta to the
resolved surface, using the generic lifts with ample height
\(O(H)\) by the rational inverse. Equations (4)–(5) give
\[
 \begin{aligned}
 K_l
    &\le g+\frac{2(1-g)-K_i-(1-L_i)-M}{b}\\
    &=g+\frac{1-2g+H_i-M}{b}.                                  \tag{6}
 \end{aligned}
\]

## 3. The degree

If \(b\ge2\), (3) and (6) imply
\[
       K_l\le\max\{g,(1+H_i-M)/2\}
             \le\max\{d,(K_l+d)/2\}.
\]
This contradicts \(K_l\ge1-d>d\). Thus \(b=1\) and the image
is a line. The point \([1:1:1]\) lies on this line since all
three \(f_n\) approach \(-1\) at two when i tends to infinity.
If i does not tend to infinity, simply restrict first to a
subsequence with i bounded. Then \(l-j\) is bounded whenever
the fixed linear relation of the line is evaluated at three,
because \(v_3(f_n)=-n-v_3(X)\) and every coefficient is nonzero
by pair genericity. The same relation at two and \(j\to\infty\)
would force \(f_i\) exponentially close to a fixed rational
constant. Since \(h(f_i)=o(H)\) this implies exact equality,
contrary to pair genericity. This excludes bounded i.

As the line contains \([1:1:1]\), all three nonzero differences
of coordinates are proportional by fixed nonzero rational factors.
At three the order of \(Y_v-Y_u\) for \(u<v\) is \(-v-v_3(X)\),
and at two it is \(A_u\). Hence \(l-j=O(1)\) and
\(A_j-A_i=O(1)\), proving (2) since \(j-i\le A_j-A_i\).

For such a triple, every pair of offsets has bounded gcd, because
the interval offset between them has bounded odd-step length and
all the halving counts before the final step are bounded. The
last halving count does not occur in the interval offset. Thus
even in this exceptional case the terminal offset has simple
private primes of positive linear total log weight, by the pair
estimate of Torus and \(2d<1\).
