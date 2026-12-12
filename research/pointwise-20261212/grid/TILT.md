# The sharp strong integrability threshold for positive fixed densities

**PROPOSED written theorem.** On the 3-adic integers with probability
Haar measure m let
\[
 F_g(x)=(3x+1)/2^g,\quad L_g=3/2^g,\quad
 R_t=\frac13\sum_{g\ge1} L_g^t=\frac{3^{t-1}}{2^t-1}.
\]
Define two adjoint operators on functions by
\[
 K_s f(y)=\sum_{g:\ y\in F_g\mathbb Z_3} L_g^s f(F_g^{-1}y),
 \qquad P_s h(x)=\tfrac13\sum_{g\ge1} L_g^s h(F_g x).
\]
Thus \(K_s^*(h\,m)=(P_sh)\,m\). Adjoint on measures always means
the adjoint of K. For \(1<s<2\), the operator \(P_s\) takes the
constant one to \(R_s<1\), yet it has positive fixed densities.

**Main result.** For every \(1<s<2\) there is a single nonzero
\(h\ge0\), bounded below by a positive constant almost everywhere,
such that
\[
       P_s h=h,\qquad h\in L^p(m)\quad
                        (1\le p<2/(2-s)).                          \tag{1}
\]
At \(p=2/(2-s)\) there is **no nonzero fixed function**, even signed
or complex. In particular, for \(s=3/2\) one can take all \(p<4\)
simultaneously and 4 is impossible.

The conclusion concerns density with respect to ternary Haar measure.
An escaping component would require the same fixed-measure equation
with mass concentrated on the **ordinary positive odd integers**.
That identification is the missing step. In §6 we construct purely
atomic examples with irrational support as well and identify the
extra condition for a specified ordinary path.

**General form.** Let \(r\ge2,\ 1\le s<r,\ (s,r)\ne(1,2)\). Then
\[
          \lambda=R_r^{s/r},\qquad p_*=\frac r{r-s}                \tag{2}
\]
give the same assertion with \(P_s h=\lambda h\) and \(p_*\)
as threshold. In fact there is no nonzero \(L^{p_*}\) eigenfunction
even at any eigenvalue of modulus \(\lambda\). The companion [tail proof](DYNAMICS_WEAK.md)
gives two-sided bounds of order \(z^{-p_*}\) on \(m\{h>z\}\)
for these same positive examples.

### Prior work

* [Ordinary pressure measures](https://github.com/GettysburgResearch/collatz/blob/6de3e304bb49a93a6c5ef0e5563137e75c7defb4/research/lean-exact-witness-global-20261121/HIGH_VARIANCE_ESCAPE.md)
  and [PR 223](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md)
  treat the positive integer atoms and the Green function.
* [Signed Riesz kernels](https://github.com/GettysburgResearch/collatz/blob/8f4a0f24d95d6e1ec60af733a19cac07363d79ca/research/astra-open-horizon-20261129/explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md)
  give positive densities from the negative basin of \(-1\).
  At eigenvalue one that construction reaches all strong exponents
  below \(1/(1-s\log_3(3/2))\), strictly smaller than \(2/(2-s)\).
* [PR 231, positive lifts](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/POSITIVE_LIFT.md)
  already supplies atomic examples away from integer support with
  additional real-height restrictions. Here we obtain examples
  charging a prescribed trit point for almost every such point,
  alongside the sharp integrability result for densities.
* We adapt the moment method of
  [PR 231, HARMONIC §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/HARMONIC.md)
  and the nondecreasing ratio of
  [BRIDGE_TRACE §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/BRIDGE_TRACE.md).
  The construction below averages complete inverse trees along
  forward paths. The key point is controlling the cost of the
  **remaining** word uniformly at every restart. We include the
  argument and use no unproved conjecture about the stationary law.

## 1. Normalization and legal words

Write \(a=R_r^{1/r}\ge1\), \(D_g=L_g/a\). Put
\[
      K=K_s/\lambda,\quad P=P_s/\lambda,\quad
      m_s=R_s/a^s<1,\quad \pi(g)=D_g^r/3 .
\]
Indeed \(R_1=R_2=1\), \(\log R_t\) is strictly convex with
positive derivative at 2, and \(\log R_t/t\) strictly increases
for \(t\ge2\) by the tangent inequality at 1. This proves the
strict inequality for all stated parameters.

Take a word w of n **gaps** in chronological order, so the last
gap acts outermost. Write \(C_w=\prod L_g,\ D_w=C_w/a^n\).
There is a real nonnegative number \(V_w\) such that
\[
     F_w(x)=C_w(x+V_w),\qquad
     V_w=\tfrac13\sum_{i=0}^{n-1}1/C_{w|i},
\]
where \(w|i\) denotes the first i gaps, with empty product one.
Let \(B_w=F_w\mathbb Z_3\), a single cylinder of mass \(3^{-n}\).
Call w legal at y when \(y\in B_w\). Define for \(t>0\)
\[
             W_{t,n}(y)=\sum_{|w|=n}D_w^t\,1_{B_w}(y).
\]
In particular \(W_{s,n}=K^n1\) and
\(\int W_{t,n}\,dm=(R_t/a^t)^n\).
The empty word supplies \(W_{t,0}=1\).

At a fixed y, n and total gap length d, the \(V_w\) for legal
words are spaced by at least one. Indeed take a positive odd
integer representative of y modulo \(3^n\). Successive integral
inverses always give positive odd integers. The inverse sources
are distinct because forward gaps on those sources are unique,
and have the form \(y_{\rm rep}/C_w-V_w\) with the same \(C_w\).

## 2. A uniform cylinder moment

For \(1\le t<r,\ (t,r)\ne(1,2)\),
\[
                        \sup_n\int W_{t,n}^{r/t}\,dm<\infty.        \tag{3}
\]
Set \(q=r/t\) and take \(\eta>0\) small enough that
\(R_{r-(q-1+\eta)}<R_r\). Indeed \(q-1\le r-1\), with strict
inequality if \(t>1\), so such an \(\eta\) exists by the same
strict convexity. Put \(b_d=(3^n 2^{-d}/a^n)^t\), and let
\(N_d\) count the legal words of total d. Then
\[
  \left(\sum b_dN_d\right)^q
       \ll\sum b_d^q N_d^{q+\eta}
       \ll\sum_{w:\ y\in B_w} D_w^r(1+V_w)^{q-1+\eta}.
\]
For the first step let B be the q-th root of the middle sum,
first truncating the list. Nonempty bins have \(b_d\le B\) and
\(b_d N_d\le B^{q/(q+\eta)} b_d^{\eta/(q+\eta)}\). Sum the
geometric progression. The second step follows by sorting the
spaced nonnegative \(V_w\) in each bin. Integrate and use monotone
convergence. The integral on the right is
\(\mathbb E_\pi(1+V_w)^{q-1+\eta}\) for independent gaps.
Each reciprocal multiplier has moment of order \(q-1+\eta\)
equal to \(R_{r-(q-1+\eta)}/R_r<1\).
Subadditivity below power one and Minkowski otherwise give a
uniform bound by summing the geometric moment estimates.

This proves the exclusion at \(p_*=(r/s)'\). If
\(P h=\zeta h,\ |\zeta|=1\), then
\(\int|h|\le\int W_{s,n}|h|\) for every n. The right side
goes to zero for bounded \(|h|\) since \(\int W_{s,n}=m_s^n\).
Truncation and (3) extend the conclusion to \(L^{p_*}\).

## 3. A positive set of forward paths

On independent \(\pi\)-gaps define
\[
   J_n(w)=D_w^{-s} W_{s,n}(F_w x)\quad (|w|=n).
\]
This is independent of x. The \(J_n\) along a path are nondecreasing,
by extending each legal word by the same last gap.
There is a small \(b>0\) with
\[
                  \mathbb E_\pi(\sup_n J_n)^b<\infty.              \tag{4}
\]
In fact choose \(t=r-sb>1\). Integrating over a Haar input x
gives exactly
\[
             \mathbb E_\pi J_n^b
              =\int W_{t,n} W_{s,n}^b\,dm\ll1.
\]
Use (3) twice with Hölder exponents \(r/t,r/(sb)\).
Monotone convergence gives (4).

Write \(w_{i,j}\) for the j gaps immediately following the
first i, and \(w_i=w_{0,i}\). There are constants \(c>0\), A
and \(B\ge1\) such that the event
\[
 E=\left\{ D_{w_i}\ge e^{ci}/B\ \text{for all i},\quad
           J_j(w_{i,j})\le B(i+1)^A\ \text{for all i,j}\right\}      \tag{5}
\]
has positive probability. Indeed the independent variables
\(\log D_g\) have positive mean, since
\(\mathbb E_\pi D_g^{s-r}=m_s<1\).
Use the strong law and then the union bound from (4) with
\(Ab>1\). No independence between restarts is needed.

## 4. Averaging inverse trees

For a trit input x and an infinite path let \(y_n=F_{w_n}x\).
Consider the nonnegative measures, initially allowing infinite mass,
\[
        \nu_n=D_{w_n}^{-s}\sum_{j\ge0}(K^*)^j\delta_{y_n}.          \tag{6}
\]
They increase setwise. Indeed \(K^*\delta_{y_{n+1}}\) includes
\(D_g^s\delta_{y_n}\) from the actual last gap g, and applying
all earlier inverse depths preserves the inequality.

Integrate against \(dm(x)\,1_E(w)d\Pr_\pi(w)\) without renormalizing.
Write \(H_n\) for the density obtained from the depth-zero
term of (6). It is a weighted cylinder sum
\[
       H_n=\sum_{|w|=n}\Pr_\pi(E\mid w_n=w)\,
                       D_w^{r-s}1_{B_w}.
\]
This follows from the constant density \(3^n\) on \(B_w\) of
the image of Haar measure. Consequently the averaged measure
in (6) has density \(h_n=\sum_{j\ge0}P^j H_n\), and the \(h_n\)
increase almost everywhere. Also \(h_0=\Pr(E)/(1-m_s)>0\).

We claim that for every \(1\le p<p_*\) there are constants
\(C_p<\infty,\ c_p>0\) such that
\[
 \begin{aligned}
    \|P^jH_n\|_p &\le C_p(1+n-j)^A e^{-c_p(n-j)}
                                             &&(0\le j\le n),\\
    \|P^jH_n\|_p &\le B\,m_s^{j-n}             &&(j>n).              \tag{7}
 \end{aligned}
\]
To prove this, put \(i=n-j\ge0\) and split the length-n word as
uv with respective lengths i and j. Drop all restrictions except
the following two:
* Every prefix of u satisfies the first bound in (5).
* \(J_j(v)\le B(i+1)^A\).

Let
\[
             f_i=\sum_{u\ {\rm retained}} D_u^{r-s}1_{B_u}.
\]
The first restriction gives \(V_u\ll1\), since \(C_{u|l}\ge
D_{u|l}\ge e^{cl}/B\) for all prefixes. Thus the number of
retained legal u in a fixed total-length bin is bounded by a
constant independent of i. Their weights vary geometrically
between bins. Bounding a geometric sum by a multiple of its
largest occupied weight gives
\[
 \int f_i^p\,dm
   \ll_p\sum_{u\ {\rm retained}}3^{-i}D_u^{(r-s)p}
   \ll_p e^{-ci(r-(r-s)p)}.                                       \tag{8}
\]
The last step uses \(\sum_{|u|=i}3^{-i}D_u^r=1\) and (5).

In \(P^j H_n\), let z be the gap word of length j from the
application of P. The condition \(F_z x\in B_{uv}\) first
requires \(B_z=B_v\). In this case \(F_v^{-1}F_z\) is a bijective
affine isometry of \(\mathbb Z_3\), since its slope is a power of
two and its translation is integral at three. The remaining
condition is \(F_v^{-1}F_z x\in B_u\). We obtain the pointwise bound
\[
 P^jH_n(x)\le
     \sum_{v\ {\rm retained}}\sum_{z:\ B_z=B_v}
            3^{-j} D_v^{r-s}D_z^s\, f_i(F_v^{-1}F_z x).
\]
The sum of the coefficients is exactly
\(\sum_{v\ {\rm retained}}\pi(v)J_j(v)\le B(i+1)^A\).
Minkowski and (8) prove the first line of (7), including \(i=0\)
with \(f_0=1\) and the pointwise bound \(P^nH_n\le B\).
Since \(P1=m_s\), the second line follows.

## 5. Passing to the limit

By (7), \(h=\lim h_n\) belongs to every \(L^p\) in (1) or (2).
As \(H_n\to0\) in \(L^1\) by (7), the identity \(h_n=H_n+P h_n\)
gives \(P h=h\) by monotone convergence. Its positive lower bound
comes from \(h_0\). The **same** E works for all \(p<p_*\).

The conjugate threshold for nonnegative supersolutions is sharp
too, with a short direct proof. For \(q\ge r/s\), no finite
\(L^q\) nonnegative f can satisfy \(K f\le f\) with strict
inequality on a set of positive Haar measure. Indeed dropping
cross terms gives
\[
                  \int (Kf)^{r/s}\,dm\ge\int f^{r/s}\,dm.
\]
The coefficient sum after integration is exactly
\(\sum D_g^r/3=1\). For \(1\le q<r/s\) the series
\(G=\sum_{j\ge0}W_{s,j}\) belongs to \(L^q\) and satisfies
\(G-KG=1\), by interpolating (3) with the exponentially decaying
first moment. For the related, finer **tail** question when
\(r=2\) see [the earlier pressure results](https://github.com/GettysburgResearch/collatz/blob/f74a7f3da305d2637906aea7a0027288ff168385/research/critical-orbit-mellin/PRESSURE_ENDPOINT.md).

## 6. Atomic measures and the ordinary restriction

Set \(r=2,\ 1<s<2\). Since \(\int h\,dm<\infty\), for almost
every x and almost every path in E, the increasing limit of (6)
is a finite **purely atomic** measure. It is concentrated on the
countable union of predecessor sets of the \(y_n\). It gives
mass at least one to x and satisfies \(K_s^*\nu=\nu\), since
\(\nu_n-K_s^*\nu_n=C_{w_n}^{-s}\delta_{y_n}\) tends to zero.
For irrational x every atom is irrational, as all the forward
and inverse maps are rational affine with nonzero slope.
This gives such a probability, after rescaling, charging a
specified x for Haar-almost every x. The exceptions may include
any prescribed ordinary input.

For contrast take a positive odd integer x and a **prescribed**
sequence of forward gaps. There is a finite nonzero limit of
(6) concentrated on positive odd integers if and only if the
gaps are the true successive valuations and the orbit escapes.
Indeed the limiting measure would put positive mass on each
\(y_n\), making all these states positive odd integers. Thus the gaps
are forced. On a cycle the lap multiplier is strictly less
than one by the strictly positive additions, making the masses
\(C_{w_n}^{-s}\) unbounded.

Conversely assume an actual escape. Write \(U_n(x)\) for the
product of \(3y_i/(3y_i+1)\) over the first n odd departures.
Then \(x C_{w_n}=y_n U_n(x)\) and \(U_n\to U>0\), by the
elementary simple-path count in [DYNAMICS_RIESZ §2](DYNAMICS_RIESZ.md).
Every inverse source z of \(y_n\) is positive odd and occurs
once across all depths, by forward determinism and nonrepetition
of the target. Its weight in (6) is at most
\((y_n/(zC_{w_n}))^s\le(x/(U z))^s\). Summing proves finiteness.
The limiting measure is exactly the ordinary component measure
of PR 223 scaled to give mass one to x.

Thus existence, full support of a density, positive lower bounds,
and even the existence of purely atomic solutions all occur
before the ordinary restriction. The unresolved step for escape is
to exclude finite mass for (6) on the true forward sequence from
even one hypothetical ordinary escaping input. Other positive
cycles require a separate test.

## 7. Lean scope

[Tilt.lean](Tilt.lean) checks the normalization in (4), the two
moment comparison by weighted AM–GM, monotonicity of the normalized
overlap under the one-step inequality, Jensen's inequality for
mixtures of permutation pullbacks on a finite quotient, and
the exponent split in (8) for the case \(r=2\).
The word estimates, construction of E, limiting measure, and
sharp integrability theorem are written proofs.
