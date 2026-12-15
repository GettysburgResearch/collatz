# A signed reciprocal row with two independent lags

**Proposed theorem with the inputs of [ADJACENT](ADJACENT.md).** There is a finite source observable at each date with a limiting profile in **sum norm** after alignment on ordinary trajectories. Its correlations at two dates and two grades admit a common approximation uniformly in both lags. In the limiting spectrum, the part from any escape is equivalent to two-dimensional area, with a strictly positive lower bound on its geometric mean. Extra cycles give singular parts on lines. Neither type of part is proved absent.

[PR 215, SIGNED_RECIPROCAL_HEAT][H] already gives the signed source on escaping components, including its absolute summability and total. We use the opposite first coordinate. Here we include all extra cycles, recover the source by finite rows at an actual date, and study arbitrary lags and their spectrum. For a related corrected single-clock test see [PR 237, INCREMENTS][I]. [ADJACENT](ADJACENT.md) gives the ordinary synchronization masses and an energy of their adjacent-grade differences.

## 1. Observable and results

Use $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. Write $Q_t$ for the number of odd departures before date t. Put
$$
 R_t(y,k)=\sum_{T^t x=y,\ Q_t(x)=k}\frac1x,\qquad
 D_t(y,k)=R_t(y,k)-\tfrac12(R_{t-1}(y,k)+R_{t-1}(y,k-1))
$$
for $y\ge3$, with $R_{-1}=0$. Write $D_t^\circ$ for the restriction $y\le(3/2)^t$, extended by zero. It suffices to observe this finite row of rationals. For $t\ge1$ it is also a push of one elementary function,
$$
 D_t(y,k)=
   \sum_{\substack{T^{t-1}x=y\\ Q_{t-1}(x)=k-1}} b(x),\qquad
 b(x)=\frac{3\mathbf1_{x\equiv2\bmod3}}{2x-1}-\frac1{2x}.          \tag{1}
$$
This follows by splitting off the very first step.

Let A range over the components disjoint from the basin of one. A component consists of paths meeting at possibly different dates. Choose an anchor z in each A, on its cycle if it has one. Write $G_A=\mathbb Z^2$ on escape and $G_A=\mathbb Z^2/\langle(L,-q)\rangle$ on an extra cycle with least period L and q odd departures per lap. The label $(l,b')$ of $x\in A$ means that for all large j
$$
    T^j x=T^{j+l}z,\qquad Q_j(x)=Q_{j+l}(z)+b'.
$$
This determines a single group element. Write $m_A(l,b')$ for the total reciprocal mass of the integers having that label. Each such mass is finite by ADJACENT §3. Define
$$
 \begin{split}
 W_A(l,b')&=m_A(l,b')-\tfrac12
          \big(m_A(l+1,b')+m_A(l+1,b'-1)\big)\\
           &=\sum_{\substack{x\in A\\\text{label }(l+1,b'-1)}}b(x).
 \end{split}                                                       \tag{2}
$$
The second equality again splits predecessors, using the labels of even and odd preimages. In the cycle quotient the first two coordinates in (2) are always shifted together when changing a representative.

With $\nu=\ln2-\tfrac12\ln3$ and $d_A$ the natural density, we have
$$
    \sum_A\|W_A\|_1<\infty,\qquad
    \sum_{g\in G_A}W_A(g)=w_A:=\nu d_A>0,\qquad
    \lim_t\|D_t^\circ\|_1=\sum_A\|W_A\|_1.                        \tag{3}
$$
The signed sum over all entries of $D_t^\circ$ tends to $\nu d_{\rm fail}$. Thus even the sum norm, without any signed cancellation between different entries, goes to zero exactly under full Collatz.

For two lags p and h, take
$$
       C_t(p,h)=\sum_{y\ge3,\ k\in\mathbb Z}
                     D_t^\circ(y,k)D_{t+p}^\circ(y,k+h).
$$
The following estimate is **uniform as $\min(t,t+p)\to\infty$**, with no restriction on either lag,
$$
 \boxed{\displaystyle
 C_t(p,h)=
     \sum_A\sum_{g\in G_A} W_A(g)W_A(g+(-p,h))+o(1).}            \tag{4}
$$
One can drop the upper y cutoffs in (4).

Writing the leading function in (4) as the Fourier coefficients at $(-p,h)$ of a positive measure on the angle torus, its singular part is supported on the countable union of the sets $L\phi-q\theta=0\bmod 2\pi$ for the extra cycles. Each such cycle has a positive contribution in every neighborhood of the origin. Its absolutely continuous part has a continuous density f against normalized area. If any component A escapes then
$$
     f(0,0)=\sum_{\rm escape} w_A^2,\qquad
           \exp\left(\int\ln f\right)\gg\frac1{(\min A)^2}.        \tag{5}
$$
In particular $f>0$ almost everywhere in that case, irrespective of escape speed. In the absence of escape $f=0$.

## 2. Sum norm at the physical date

Keep the admissibility inequality $22i-35Q_i\le0$ throughout the given duration, and E the set of $u\ge3$ admitting every duration. Write $V_u(s,k)$ for the reciprocal masses multiplied by u at a strict record of $22s-35Q_s$ at date s with grade k and endpoint u. All arrays vanish at negative dates. By [PR 231, RECORD_CONES (8)][R] with test one and [ADJACENT (4)](ADJACENT.md),
$$
 \begin{split}
  E_u(s,k)&=V_u(s,k)-\tfrac12\big(V_u(s-1,k)+V_u(s-1,k-1)\big),\\
  \sup_{u\ge3}\sum_{s,k}(1+s)^B|E_u(s,k)|&<\infty\quad(B>0),\\
  \sum_{s,k}E_u(s,k)&=\lambda_u,\qquad
  \sum_{u\in E\cap A}\lambda_u/u=w_A .
 \end{split}                                                       \tag{6}
$$
Cutting at the first maximum as in ADJACENT (5) then differencing gives exactly
$$
       D_t(y,k)=
         \sum_{u\ge3}\frac1u
          \sum_{\substack{0\le j\le t,\ j\ \mathrm{admissible}\\T^j u=y}}
                           E_u(t-j,k-Q_j(u)).                     \tag{7}
$$

Split at $j=\frac12\log_2u$ as in [RANKS §2](RANKS.md). Denote the short part $j<\frac12\log_2u$ by $D_t^s$ and the rest by $D_t^l$. For $Y\ge3$ and every B,
$$
  \sum_{3\le y\le Y,k}|D_t^s(y,k)|
        \ll_B (1+\ln Y)(1+t)^{-B},\qquad
  \|(D_t^l)^{u>U}\|_1\ll U^{-\delta}                             \tag{8}
$$
for some fixed $\delta>0$, uniformly in t. Indeed $u\le y^2$ for the short part. In each octave the sum of $1/u$ over the admissible u at a short date j is $O(e^{-cj})$ by the parity bijection. Convolving with $(1+t-j)^{-B}$ from (6) gives the claimed bound per octave. For the long part only an exponentially small fraction in the octave index can participate at all, since admissibility is needed through half the binary length up to rounding. Sum the absolute coefficients in (6) at each such u once. This gives the second estimate, even on all y. It also gives $\sum_{u\in E}1/u<\infty$. For later use, the short part over **all** y tends to zero in square norm. Indeed on $y\le(3/2)^t$ this follows already from (8). Elsewhere $u\gg y^{2/3}$, and each octave $U\le u<2U$ in the short part costs $O(U^{-1/4})$ in square norm by summing $O(2^{j/2}U^{-1/2})$ over $j<\frac12\log_2(2U)$ using inverse branching.

For a fixed u outside E there are finitely many admissible dates j, whose contribution therefore vanishes in sum norm by (6). For $u\in E$ write $(l_u,b_u)$ for its label. Formula (2) can equivalently be written
$$
   W_A=\sum_{u\in E\cap A}\frac1u\sum_{s,k}
                         E_u(s,k)\,\delta_{(l_u-s,b_u+k)}.        \tag{9}
$$
Indeed the same formula with $V_u$ gives $m_A$ by the disjoint strict record partition in [RECORD_CONES (5)][R], as explained in ADJACENT §3. The differences in (2) then give (9) pointwise, and the right side is absolutely convergent in sum norm by (6). This proves the first two assertions of (3).

To state the alignment precisely, define a map from a label g in component A to a cell at date t as follows,
$$
      g=(l,b')\quad\longmapsto\quad
      \big(T^{t+l}z,\ Q_{t+l}(z)+b'\big).                         \tag{10}
$$
On escape omit labels where $t+l<0$. On cycles choose a representative making $t+l\ge0$. The resulting map is independent of the representative, and is injective on its domain since two equal endpoints must be the same date on escape or differ by whole laps on a cycle. Domains for different components have disjoint images. Let $J_t$ put each label mass at its displayed cell, with no y cutoff. Then
$$
              \boxed{\quad
 \|D_t^\circ-J_t W\|_1\longrightarrow0,\qquad
 \|D_t-J_t W\|_2\longrightarrow0 .\quad}                         \tag{11}
$$
Here $W$ is the collection of all $W_A$. To prove (11), first keep finitely many u, then finitely many s in (7) and (9), using (8) and (6). For fixed $u\in E$, $j=t-s$ is eventually long and on the common tail. For this j the summand in (7) equals precisely the placement (10) of its term in (9). Also $T^j u=o((3/2)^t)$ as in RANKS §5, so the cutoff never loses such a term for large t. Removing the truncations proves both estimates without any uniform time of meeting or lower bound on escape speed.

The omitted mass of labels with $t+l<0$ on escape tends to zero. Thus (11) proves the rest of (3), including signed convergence. For (4) note that the matching cell at the new date is precisely the placement of $g+(-p,h)$. The absolute magnitude of all omitted correlations tends to zero by the sum-norm tails at the two dates. Cauchy–Schwarz with (11) handles both versions of the cutoff, uniformly in the shift.

## 3. A forced negative entry on each escape

For an escaping component define the corrected height
$$
       H(x)=x\prod_{j\ge0,\ T^j x\ \mathrm{odd}}
                                    (1+1/(3T^j x)).
$$
We use the simple-path bound $x\le H(x)\le Cx$ from [RECORD_CONES §1][R]. Choose z attaining the minimum of H in this component, which exists since $H(x)\ge x$. Thus $z\le C\min A$. Telescoping gives $H(x)=2^{-l}3^{-b'}H(z)$ at label $(l,b')$. In particular
$$
      m_A(l,b')=0\quad\text{if }l\ln2+b'\ln3>0,\qquad
                           m_A(0,0)\ge1/z .
$$
Equation (2) now gives
$$
   W_A(-1,1)=-\tfrac12 m_A(0,0),\qquad
   W_A(l,b')=0\quad\text{if } l\ln2+b'\ln3>\ln(3/2).             \tag{12}
$$
Thus the extreme coefficient has **negative** sign. The functional is injective on $\mathbb Z^2$ since 2 and 3 are multiplicatively independent. The negative mass of this component is at least $1/(2C\min A)$. In terms of actual finite rows, for $y=T^t z$ and $k=Q_t(z)$ the cell $D_{t+1}(y,k+1)$ is at most $-1/(2z)$ even before the limit. Indeed $R_{t+1}(y,k+1)=R_t(y,k+1)=0$ by the height bound, while $R_t(y,k)\ge1/z$.

## 4. The two-dimensional spectrum

Let $\widehat W_A(\phi,\theta)=\sum_g W_A(g)e^{\mathrm i(l\phi+b'\theta)}$ on the dual group, the full angle torus on escape and the closed subgroup $L\phi-q\theta=0\bmod 2\pi$ for a cycle. Use Haar probability on each such group. On a cycle this is uniform $\theta$ followed by equal weights for $\phi=(q\theta+2\pi j)/L$, $0\le j<L$. Direct integration gives orthogonality of the characters indexed by $G_A$. Thus the positive measure with coefficients in (4) is
$$
                    \sum_A|\widehat W_A|^2\,d\mathrm{Haar}_A .
$$
It is finite by (3). The escape densities sum uniformly and are continuous with value $\sum_{\rm escape}w_A^2$ at the origin. Each cycle contributes a singular measure with continuous density taking value $w_A^2$ at zero on its subgroup.

To prove (5), take a finite truncation F of $\widehat W_A$ on an escaping component retaining the coefficient in (12). There is an integer pair $(n_1,n_2)$ for which this coefficient is still the unique highest in the ordering by $n_1 l+n_2 b'$. Indeed approximate $(\ln2,\ln3)$ by rationals preserving the finitely many strict inequalities and clear denominators. On every line $(\phi+n_1 v,\theta+n_2 v)$ the Laurent polynomial in $e^{\mathrm i v}$ has that leading coefficient up to phase. The average of its log modulus over v is at least $\ln|W_A(-1,1)|$ by factoring the polynomial and integrating $\ln|e^{\mathrm i v}-a|$, of mean $\ln^+|a|$. Average in the two starting angles, using the finite upper bound on the log. Thus the torus mean of $\ln|F|$ is at least the same constant. Uniform convergence of the truncations and Fatou applied to an upper constant minus the log give the inequality for $\ln|\widehat W_A|$. Now $f\ge|\widehat W_A|^2$ and (12) prove (5).


## 5. Eliminating cycles with no cycle data

There is a finite least-squares test allowing **unbounded coefficients** and a growing number of lags. In the following sum use
$$
     \mathcal L_t=\{(p,h)\in\mathbb Z^2:
              |p|,|h|\le t/2,\quad 3^h>2^p\}.
$$
Define
$$
 U_t=\min_{a\in\mathbb R^{\mathcal L_t}}
      \sum_{y\ge3,k}
     \left|D_t^\circ(y,k)+
       \sum_{(p,h)\in\mathcal L_t}a_{p,h} D_{t+p}^\circ(y,k+h)\right|^2 .
$$
This is rational by projection in a finite-dimensional rational space. We have
$$
 \boxed{\quad \liminf_t U_t=0
              \quad\Longleftrightarrow\quad
                  \text{every positive orbit is bounded}.\quad}   \tag{13}
$$
In this case $U_t\to0$. In the opposite case
$$
     \liminf_t U_t\gg
                 \sum_{\rm escape}\frac1{(\min A)^2},\qquad
     \limsup_t U_t\le\exp\left(\int\ln f\right),                   \tag{14}
$$
with the exponential interpreted as zero for $f\equiv0$.

For the lower bound take in each escaping component the z of §3. At $y=T^{t-1}z$, $k=Q_{t-1}(z)+1$, the unshifted term is at most $-1/(2z)$ for large t, including the cutoff. Every shifted entry vanishes exactly. Indeed (1) would require an x of height $2^p3^{-h}H(z)<H(z)$. Take finitely many components first, then increase their number. This argument is independent of the conditioning of any linear system.

For the upper bound we give the exact fixed-polynomial formula
$$
 \inf_{P}\lim_{t\to\infty}
         \sum_{y\ge3,k}\left|D_t^\circ(y,k)
            +\sum_{(p,h)}a_{p,h}D_{t+p}^\circ(y,k+h)\right|^2
                   = \exp\left(\int\ln f\right),                 \tag{15}
$$
where $P=1+\sum a_{p,h}e^{\mathrm i(-p\phi+h\theta)}$ is any finite polynomial with $3^h>2^p$ on the nonconstant terms. Complex coefficients are harmless as taking real parts of the coefficients can only decrease the row norm. For fixed P the limit on the left is $\int |P|^2d\mu$ by (4), with $\mu$ the full spectral measure of §4. It is at least the right side by the arithmetic and geometric mean inequality on the area part. Here $\int\ln|P|\ge0$ by the one-variable line argument of §4 applied to the unique **lowest** coefficient.

To check the matching upper bound, let $\epsilon>0$ and start with the continuous weight $f+\epsilon$. Increase it to a continuous weight F having
$$
    \int\ln F\le\int\ln(f+\epsilon)+\epsilon,\qquad
    \int F^{-1}\,d\mu_{\rm singular}\le\epsilon .
$$
Indeed first keep a finite union of cycle subgroups outside which the singular mass is below $\epsilon^2/2$. On this closed area-zero union add a constant greater than $2\mu_{\rm singular}(\mathbb T^2)/\epsilon$, tapering continuously to zero in a sufficiently narrow neighborhood. Approximate $\ln F$ uniformly within $\epsilon$ by a real trigonometric polynomial
$B=b_0+2\operatorname{Re} B_+$ where $B_+$ uses only the displayed positive directions. Such an approximation follows by convolution with the product of the two one-dimensional Fejér kernels. These kernels have integral one and mass tending to zero off every neighborhood of zero. The direction split is possible since $\ln 2/\ln3$ is irrational. Then $e^{-B_+}$ is a uniform limit of admissible P by its power series, and
$$
      \int |e^{-B_+}|^2d\mu
        \le e^{b_0+\epsilon}\int F^{-1}\,d\mu
        \le (1+\epsilon)\exp\left(\int\ln(f+\epsilon)+3\epsilon\right).
$$
Let $\epsilon\downarrow0$ to obtain (15). Every fixed P is eventually allowed in the finite minimization, giving (14). We do not need convergence of the minima to the fixed-polynomial infimum, which would require controlling a different order of limits.

## 6. Detecting a prescribed rational cycle slope

For any rational $\rho\in[0,1]$, take the maximum of $C_t(p,h)$ over integers $t\le p\le2t$ with $h=\rho p$. Then
$$
     \lim_t\max_{\substack{t\le p\le2t\\h=\rho p}} C_t(p,h)
                     =\sum_{A:\ q/L=\rho}\|W_A\|_2^2             \tag{16}
$$
with the sum taken over extra cycles. Indeed in (4) the shifts go to infinity in the escape group and in every cycle group of different slope, so their correlations vanish. This follows first on finite support and then by approximation. On the selected slope each summand is at most the square norm and achieves it whenever p is divisible by L. Any finite number of periods has a simultaneous multiple in the indicated range for all large t. The absolute tail bound from (3) proves the claim. In particular a single collection of finite rows determines which rational slopes occur in any extra cycles, independently of unbounded components.

[Finite checks](source.py) compare (1), the strict split and the vanishing pattern in §5 on finite positive trees. They also check the shift direction of (4) on synthetic cycles. The limits above use the cited inputs.

[H]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/SIGNED_RECIPROCAL_HEAT.md
[I]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/INCREMENTS.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

