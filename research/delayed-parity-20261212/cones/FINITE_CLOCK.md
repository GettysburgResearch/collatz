# A finite ballot clock with an explicit contribution from convergent starts

**PROPOSED, source-qualified written proof.** This uses
[SMALL_DRIFT](SMALL_DRIFT.md) and [PARITY_GAP](PARITY_GAP.md), hence
the specified inputs of PRs 231 and 225. Write \(T(2x)=x,\ T(2x+1)=3x+2\)
on the positive integers. Use natural logarithms. Put
\[
 \nu=\tfrac12\log(4/3),\quad Q_t(x)=\sum_{0\le i<t}(T^i x\bmod 2),
 \quad Z_t=t-2Q_t,\quad S_t=Z_t+\phi t ,
\]
where \(\phi>0\) tends to zero. For each fixed \(c>1\) set
\[
 {\cal B}_\phi(c)=\bigg\{x\ge3:
        S_t(x)\le0\quad(1\le t\le\lfloor c\log x/\nu\rfloor)\bigg\}.
\]
Every decision in this set uses a finite prefix. Let \(d_1\) denote
the natural density of positive starts reaching 1, and
\(d_{\rm fail}=1-d_1\). With the cited inputs these densities exist,
and a single failure forces \(d_{\rm fail}>0\). We obtain
\[
 \boxed{\displaystyle
    \lim_{\phi\downarrow0}\frac{2\phi}{\nu}
                    \sum_{x\in{\cal B}_\phi(c)}\frac1x
      =d_{\rm fail}+d_1\left(\frac2c-\frac1{c^2}\right)
      =1-d_1(1-1/c)^2.}                                          \tag{1}
\]
The two terms on the right count the indicated populations
separately. At \(c=2\), a sharp upper bound of **\(3/4\)**
on the lower limit would prove universal convergence. The first
unsupported step is that upper bound. In particular, even under
universal convergence the expression does **not** tend to zero
at any fixed c. The obstruction comes from actual ordinary paths
after their first visit to 4.

A fully finite sum is obtained by taking \(\phi=1/m\) through
large positive integers m and retaining only
\[
                        m\le \log_2 x\le m^3.                       \tag{2}
\]
Indeed the discarded low part is \(O(m^{-1/2})\) after normalization,
and the high part is exponentially small, by the first-bit ballot bound
in PARITY_GAP §1 on successive octaves. For \(c=2\) even the clock
comparison can use only integers, since \(t\le 2\log x/\nu\)
is equivalent to \(4^t\le 3^t x^4\). This is a theoretical
criterion, not a recommendation for direct exhaustive computation.

## 1. Stop before any standard laps

For \(x\ge3\) let \(b(x)=\inf\{t\ge0:T^t x=4\}\), possibly infinite.
The only edge into \(\{1,2\}\) from outside it starts at 4. Thus
a start under consideration converges exactly when \(b<\infty\).
Write \(\sigma(x)=\inf\{t\ge1:S_t(x)>0\}\). Define the stopped roots
\[
 C_\phi=\{y\ge3:S_j(y)\le0\text{ for every }1\le j\le b(y)\}.
\]
At an infinite horizon this means all finite j. Use C without
subscript for the same test with \(D_t=22t-35Q_t\).
In particular \(4\in C\cap C_\phi\) by the empty test.

Recall the two strict-record cones \(A_z,A_y^\phi\) from SMALL_DRIFT.
Every positive integer at least 3 belongs to exactly one \(A_z\)
with \(z\in C\), according to the vertex at the first D maximum
through \(b(x)\). For a failure \(D_t\to-\infty\) by
[RC §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
Conversely a strict record arriving at \(z\ge3\) cannot have passed
4 earlier, because positive dates after that first visit stay in the
standard pair. The same partition holds for \(C_\phi,A_y^\phi\) as
\(35S_t=2D_t-(9-35\phi)t\) and we take \(\phi<9/35\).
On \([2^k,2^{k+1})\) we have \(b\ge k-2\). Thus for each fixed
positive drift the root reciprocal sums converge by the binomial tail
on the first \(k-2\) bits. Using the uniform \(O(X/y)\) cone count
and the densities in SMALL_DRIFT (1), both of the following are
probability measures (only units \(3\nmid y\) have mass):
\[
 \mathbb P_0(z)=\mathbf1_{z\in C}\frac{\lambda_z}{\nu z},
 \qquad
 \mathbb P_\phi(y)=\mathbf1_{y\in C_\phi}
                   \frac{\lambda_y p_\phi(y)}{\nu y}.             \tag{3}
\]
Each gives mass \(d_1\) to convergent roots, and \(d_{\rm fail}\)
to failures. This also follows by restricting each disjoint partition
to the corresponding components.

For fixed \(c>1\), all sufficiently small \(\phi>0\), and all
sufficiently large x, a positive S record at the **first** crossing
\(\sigma\le b\) necessarily has
\[
                  \sigma\le c\log x/\nu.                          \tag{4}
\]
Indeed the crossing is a strict D record ending at \(y\ge3\). By
RC §1, \(x\ge c_0y\,2^\sigma 3^{-Q_\sigma}\) for an absolute
\(c_0>0\), and
\[
 \log(2^\sigma 3^{-Q_\sigma})
      =\nu\sigma+\tfrac12(\log3)Z_\sigma
      \ge (\nu-\tfrac12\phi\log3)\sigma .
\]
As a result \({\cal B}_\phi(c)\) consists, up to a bounded initial
set, of the **failure** roots of \(C_\phi\) and the convergent roots
of \(C_\phi\) with \(\sigma>c\log x/\nu\). An analogous conclusion
at \(c=1\) does not follow from this inequality.

## 2. One chain for all slopes

Choose \(z\sim\mathbb P_0\) and follow the backward chain of
SMALL_DRIFT §1, starting at \(Y_0=z\). Its durations, signed increments
and partial sums there give \(L_n,W_n,B_n=W_n+\phi L_n\).
Let
\[
               K_\phi=\max\arg\min_{n\ge0} B_n .
\]
It is finite a.s. by (8) of SMALL_DRIFT. The choice of the **last**
minimum here accounts for ties. We claim the exact identity
\[
                           Y_{K_\phi}\sim\mathbb P_\phi.            \tag{5}
\]
Along the ordinary forward path starting at \(Y_k\), the score
at each subsequent D record \(Y_j\), \(j<k\), is \(B_k-B_j\).
Intermediate scores cannot exceed that at their preceding D record.
At z the subsequent S score relative to z is nonpositive through
the stopping date, by membership in C. Thus \(Y_k\in C_\phi\)
exactly when \(B_k\le B_j\) for all \(j<k\). The probability
of all **later** chain values being strictly above \(B_k\) given
the first k edges is \(p_\phi(Y_k)\).

Conversely, for each unit \(y\in C_\phi\), its ordinary forward
path determines its first global D maximum through \(b(y)\), the
corresponding z and the exact finite sequence of D records leading
to z. Every intervening state is a unit, since T preserves the
units. This finite chain starting at z and ending at y has weight
\((z/y)\lambda_y/\lambda_z\) by telescoping. Multiplying by
\(\mathbb P_0(z)\) and \(p_\phi(y)\) proves (5), including the case
\(k=0\). The chain never changes the component.

## 3. An invariance principle in elapsed time

For each initial unit z the process obtained by linearly interpolating
the points
\[
                    (\phi^2 L_n,\ \phi W_n)
\]
converges in law on compact time intervals to standard Brownian
motion G. We include the justification to specify the variance and
the random clock. In the notation of SMALL_DRIFT (7)–(8),
\(M_n=W_n+c_{Y_n}\) is a martingale with uniformly bounded
conditional moments of every fixed order for its differences. If
\(v_i\) is the conditional variance of its i-th difference and
\(a_y=d_y-c_y^2\), then
\[
      v_i=\mathbb E[l_i\mid{\cal F}_{i-1}]
           +a_{Y_{i-1}}-\mathbb E[a_{Y_i}\mid{\cal F}_{i-1}].
\]
This follows by subtracting \(c_{Y_{i-1}}^2\) from the conditional
second moment. Thus \(\sum_{i\le n}v_i-L_n\) is a bounded telescoping
difference plus a martingale with uniformly bounded conditional
second moments of differences. For any fixed \(D>0\),
\[
 \phi^2\max_{n\le D/\phi^2+2}
             \left|\sum_{i\le n}v_i-L_n\right|\to0
                   \quad\text{in probability},                   \tag{6}
\]
by Doob's inequality. The largest duration in that index range is
\(O_{\mathbb P}(\log(1/\phi))\) by the exponential tail.

For finite-dimensional convergence mark edges with weights
\(u_i=u(\phi^2 L_{i-1})\) for any bounded real step function u
on \([0,D)\) with finitely many jumps, extended by zero.
Use the first \(\lceil D/\phi^2\rceil+1\) edges, which suffice
since \(l_i\ge1\). Their conditional characteristic factors are
\[
 \chi_i=\mathbb E[e^{\mathrm i\phi u_i(M_i-M_{i-1})}
                         \mid{\cal F}_{i-1}]
       =1-\phi^2u_i^2 v_i/2+O_u(\phi^3).
\]
The quotient of the exponential of the summed imaginary arguments
by \(\prod_i\chi_i\) has mean one by successive conditioning and
is uniformly bounded in absolute value. By (6) and the largest
duration bound the product tends in probability to
\(\exp(-\tfrac12\int_0^D u^2)\). Hence the expected exponential
has that same limit. Replacing M by W at finitely many cut points
costs \(O_u(\phi)\) and interpolation costs \(o_{\mathbb P}(1)\).

For tightness use a mesh of spacing \(\eta\) on the time interval.
From the first index crossing each mesh point, the next mesh
point is at most \(\lceil\eta/\phi^2\rceil+1\) edges away.
The conditional fourth moment bound (8) and Doob's inequality bound
the probability of scaled oscillation above any fixed \(\epsilon>0\)
in such a block by \(O_\epsilon((\eta+\phi^2)^2)\). Endpoint
overshoots cost at most the largest scaled jump, which tends to
zero in probability. Summing over the mesh proves tightness by
letting \(\eta\downarrow0\).

Now \(\phi B_n\) adds exactly the elapsed time to the interpolated
ordinate. On the half-line put
\[
        T_*=\arg\min_{t\ge0}(G_t+t),\qquad A_*=-G_{T_*}-T_* .
\]
Both are finite and positive a.s. by Brownian drift and the
immediate oscillation at zero. The minimizing time is unique a.s.
For example, two minima in disjoint closed rational intervals
separated by a positive gap would impose an exact value on the
independent Gaussian increment across that gap. On compact
intervals uniform convergence at a continuous path with unique
minimum gives convergence of minimizing times and values.

To localize to compact intervals, for \(H\ge1\) the probability
of some \(n\ge H/\phi^2\) with \(B_n\le0\) is \(O(1/H)\).
On the dyadic block \([N,2N]\) such a visit requires
\(\max_{j\le2N}|M_j-M_0|\ge\phi N-O(1)\). Use (8) and
Doob's inequality, then sum over blocks. For earlier indices
\(\mathbb E L_{\lceil H/\phi^2\rceil}\ll H/\phi^2\) bounds the
elapsed clock in probability. Consequently
\[
             (\phi^2 L_{K_\phi},-\phi B_{K_\phi})
                          \ \Longrightarrow\ (T_*,A_*).            \tag{7}
\]
The minimum argument applies also to any fixed finite list of
positive multiples of the drift on this very same chain. In the
common time scale \(\phi^2 L_n\) the limiting paths are \(G_t+a t\)
for the respective multipliers a. There is no independence between
those tests.

## 4. Height, arrival and the extra wait

Write \(y=Y_{K_\phi}\) and \(k=K_\phi\). The whole path from y
to z is a strict D record, including the possible empty path.
By the same RC bound used in (4),
\[
          \log y=\log z+\nu L_k+\tfrac12(\log3)W_k+O(1).
\]
Since \(\phi W_k\) is tight by (7),
\(\phi^2\log y/\nu\) has limit law \(T_*\) for each fixed z.
On a convergent component \(b(y)=L_k+b(z)\) and the S score
on that arrival is \(B_k+S_{b(z)}(z)\le0\). After 4 the raw
increments of Z are \(+1,+1,-1,+1,-1,\ldots\) with bounded
partial sums. Thus
\[
           \sigma(y)=b(y)-B_k/\phi+O_z(1/\phi).
\]
Convergence in distribution, first at each z and then by bounded
testing over the probability \(\mathbb P_0\), proves under the
convergent part of (5)
\[
 \left(\phi^2\log y/\nu,\ \phi^2 b(y),\ \phi^2\sigma(y)\right)
                  \Longrightarrow (T_*,T_*,T_*+A_*).              \tag{8}
\]
Here the subprobability on the right is multiplied by \(d_1\).
On failures the analogous limit is the law of \(T_*\) in the
first coordinate with the other two infinite, multiplied by
\(d_{\rm fail}\).

## 5. Converting to unweighted harmonic counts

These distributional conclusions also hold for the finite measures
\[
             \frac{2\phi}{\nu}\sum_{y\in C_\phi}\frac1y\delta_y.   \tag{9}
\]
We give details since the cuts at 4 and at \(\sigma\) are physical
tests. The ballot through the first \(j-2\) steps on the octave
\([2^j,2^{j+1})\) gives
\(\phi\sum_{C_\phi}1/y=O(1)\) by PARITY_GAP §1.
SMALL_DRIFT (1)–(2) therefore replace (3) by (9) with an extra
factor \(g(y)\), in total variation with error \(O(\sqrt\phi)\).
To remove g, test first on rectangles in the three scaled
coordinates in (8), restricting to convergence or failure as
desired. The first coordinate restricts y to an ordinary interval.
The remaining two cuts at fixed thresholds, including infinite
values, can be retained in the proof of PARITY_GAP (1).

Indeed, on every subinterval of the j-th octave of length at least
\(2^{j/2}\), the parameter n of that proof is at most \(j/2\).
No visit to 4 is possible by n for large j. The barrier is therefore
required through n. At the end of the omitted gap the state and total
grade give the remaining test up to the first visit to 4, the date
of that visit if finite, and the date of the first subsequent
positive score if it occurs. On the true event there can have been
no positive score at or before the visit. On the modified event use
the positivity date computed ignoring the gap. If the omitted test
makes a difference, the argument of PARITY_GAP §2 bounds exactly
that error, since survival from the end of the gap through n is
still required. The mark of convergence is invariant.
Thus the harmonic replacement in PARITY_GAP §4 applies on every
rectangle. The continuous weight g has Haar mean one. This proves
(8) for (9) by testing continuity rectangles and using convergence
of the total mass. In particular this does not assert a small
total variation error when dropping g on individual atoms.

## 6. The ratio law and the finite criterion

The joint density of \((T_*,A_*)\) at \(t,a>0\) is
\[
                \frac{2a}{\sqrt{2\pi}\,t^{3/2}}
                         \exp(-(a+t)^2/(2t)).                     \tag{10}
\]
For detail, the first time the drifted Brownian path hits \(-a\)
has defective density \(a(\sqrt{2\pi}t^{3/2})^{-1}
e^{-(a+t)^2/(2t)}\) by reflection at zero drift and the Gaussian
drift change of measure (the likelihood ratio at the hit is
\(e^{-a-t/2}\)). The chance of ever reaching \(-a\) is \(e^{-2a}\)
by the Brownian exponential martingale stopped there. After the
first hit, the independent additional depth is exponential of rate
two. Partition depth into intervals \([j h,(j+1)h)\). On each
with \(j>0\), first hitting \(-jh\) and then going less than h
deeper gives the first-hit density times \(1-e^{-2h}\).
Along dyadic \(h\downarrow0\) the first hitting times of those
levels tend a.s. to the unique minimizing time. Riemann sums on
compact subsets of \(t,a>0\) now give (10).

The ratio \(r=(T_*+A_*)/T_*\) has density \(2(r-1)/r^3\)
on \(r>1\) by putting \(a=(r-1)t\) in (10) and integrating over t.
Hence
\[
              \Pr(T_*+A_*>cT_*)=2/c-1/c^2 \qquad(c>1).
\]
There is no mass on the comparison boundary. Equations (4),
(8) and (9) prove (1).

In particular, letting \(c=c(\phi)\) tend to infinity arbitrarily
slowly recovers \(d_{\rm fail}\) in (1) without any uniformity
assumption on the distributional error. The lower bound comes
from all-time failure roots by PARITY_GAP (4). For the upper bound
use any fixed c and then let it grow. For fixed c the task is
sharper than just a power of m in the finite sum (2). The
converging orbits themselves force a positive limiting contribution.
