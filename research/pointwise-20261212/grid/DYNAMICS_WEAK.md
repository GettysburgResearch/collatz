# Positive fixed densities attain the weak endpoint

**Proposed written theorem.** Use the operators and the construction of
[TILT](TILT.md).
For every
\[
  r\ge 2,\quad 1\le s<r,\quad (s,r)\ne(1,2),\qquad
  t=r-s,\quad p=r/t,\quad q=r/s
\]
the positive eigenfunction \(h\) constructed there satisfies
\[
              c_1 z^{-p}\ \le\ m\{h>z\}\ \le\ c_2 z^{-p}
                         \qquad (z\ge 1).                         \tag{1}
\]
Thus the strong endpoint excluded by TILT has an attainable weak
counterpart. In particular, when \(r=2,\ 1<s<2\), the unnormalized
operator \(P_s\) has a fixed density bounded away from zero with
two-sided power tails of index \(2/(2-s)\).

This result concerns Haar densities on the ternary integers. It gives
no exclusion of an ordinary escaping orbit or a nontrivial cycle.

## 1. Setup

Write \(m\) for ternary probability Haar measure. As in TILT set
\[
 L_g=3/2^g,\quad F_g x=(3x+1)/2^g,\quad R_b=\tfrac13\sum_{g\ge1} L_g^b,
 \quad a=R_r^{1/r}\ge1,\quad D_g=L_g/a,\quad \pi(g)=D_g^r/3.
\]
Use independent gaps of law \(\pi\). Products along chronological
words \(w\) are denoted by \(C_w=\prod L_g,\ D_w=\prod D_g\) and
\(\pi(w)=3^{-|w|}D_w^r\). Concatenation gives \(F_{uv}=F_v F_u\).
Write \(B_w=F_w\mathbb Z_3\), \(w_i\) for a prefix of length \(i\)
and \(w_{i,j}\) for the next \(j\) letters.
Use normalized adjoints
\[
 P f(x)=\tfrac13\sum_g D_g^s f(F_g x),\qquad
 K f(y)=\sum_{g:\ y\in B_g}D_g^s f(F_g^{-1}y),\qquad
 P1=m_s=\mathbb E_\pi D_g^{-t}=R_s/a^s<1 .
\]
Define
\[
 W_{b,j}=\sum_{|v|=j}D_v^b1_{B_v},\qquad
 J_j(v)=D_v^{-s}W_{s,j}(F_v x)\quad (|v|=j).
\]
The last quantity is independent of \(x\) since level-\(j\)
cylinders are equal or disjoint.

We use the following inputs from TILT §§2–5. For suitable
\(c>0,\ A_0>0,\ B\ge1\) the event
\[
 E=\{ D_{w_i}\ge e^{ci}/B\ \forall i,\quad
              J_j(w_{i,j})\le B(i+1)^{A_0}\ \forall i,j\}
\]
has positive probability. For \(e(u)=\Pr_\pi(E\mid w_{|u|}=u)\),
\[
 H_n=\sum_{|w|=n} e(w)D_w^t1_{B_w},\qquad
 h_n=\sum_{j\ge0}P^jH_n,\qquad h_n\uparrow h,\qquad Ph=h,
 \qquad P^nH_n\le B.                                                \tag{2}
\]
Monotone comparisons are understood almost everywhere. Only the upper
bound on \(h\) requires a new estimate. We give the lower bound also
to describe the tail of this specific \(h\).

For nonnegative \(f\) use
\[
 N(f)=\sup_{m(A)>0}m(A)^{-1/q}\int_A f\,dm.
\]
It is subadditive, unchanged under Haar-preserving bijections,
and \(m\{f>z\}\le (N(f)/z)^p\). All sums of functions below are
nonnegative, so the integral estimates extend to countable sums.

## 2. Two restricted estimates

For the first estimate we need
\[
             \int (K^\ell 1_A)^q\,dm\ \ll\ m(A)
                     \qquad(\ell\ge0).                             \tag{3}
\]
Here and below implied constants are uniform in the lengths and sets.
We recall the spacing argument to justify the factor \(m(A)\).
Write \(V_v=\tfrac13\sum_{i=0}^{|v|-1}C_{v_i}^{-1}\).
For fixed \(y,j\) and total gap \(d\), the numbers \(V_v\) for
length-\(j\) words with \(y\in B_v\) are spaced by at least one.
Indeed their inverse sources from a positive odd representative of
\(y\bmod 3^j\) are distinct positive odd integers of the form
\(y_{\rm rep}/C_v-V_v\), with \(C_v\) common (TILT §1).

For **any subset** of these legal words over all \(d\), any \(b>0\)
with \(Q=r/b>1\), and any \(\eta>0\), this gives
\[
  \left(\sum_{v\ {\rm selected}}D_v^b\right)^Q
       \ll\sum_{v\ {\rm selected}}D_v^r(1+V_v)^{Q-1+\eta}.            \tag{4}
\]
Indeed \(b_d=(3^j2^{-d}a^{-j})^b\) decreases geometrically in \(d\).
If \(N_d\) counts the selected words and
\(M^Q=\sum_d b_d^Q N_d^{Q+\eta}\), occupied bins have \(b_d\le M\)
and \(b_dN_d\le M^{Q/(Q+\eta)} b_d^{\eta/(Q+\eta)}\).
Summing gives \(O(M)\). Sorting the spaced \(V_v\) within each bin
bounds \(M^Q\) by a constant times the right side of (4).
One may truncate first.

Use (4) with \(b=s\), retaining precisely the words of length
\(\ell\) for which \(y\in F_v A\). Integrating gives the bound
\[
 m(A)\cdot O\!\left(\mathbb E_\pi(1+V_v)^{q-1+\eta}\right),
\]
since \(m(F_v A)=3^{-\ell}m(A)\). As in TILT §2, choose \(\eta>0\)
with \(R_{r-(q-1+\eta)}<R_r\). Then
\(\mathbb E_\pi C_{v_i}^{-(q-1+\eta)}\) decays geometrically in \(i\),
giving (3) by subadditivity or Minkowski.

To obtain a weak norm estimate for \(P^\ell\), set \(U=K^\ell 1_A\).
We have \(\int U=m_s^\ell m(A)\le m(A)\) and
\(U\le C_0^\ell\), where \(C_0=\max(1,\sum_g D_g^s)\).
Layer integration and the definition of \(N\) give
\[
\begin{aligned}
 \int_A P^\ell f\,dm
  &=\int U f\,dm\le N(f)\int_0^{C_0^\ell}m\{U>z\}^{1/q}\,dz\\
  &\ll N(f)m(A)^{1/q}
        \left(\int_0^1 z^{-1/q}\,dz+
                         \int_1^{C_0^\ell} z^{-1}\,dz\right).
\end{aligned}
\]
The first integral uses the first moment and the second uses (3).
In particular, the splitting point is independent of \(m(A)\), and
\[
                   N(P^\ell f)\ll (1+\ell)N(f).                    \tag{5}
\]

For the second estimate call a word \(v\) positive if
\(D_{v_i}\ge1\) for every prefix. Write \(W^+_{t,j}\) for the
restriction of \(W_{t,j}\) to positive words. Then
\[
                        \int(W^+_{t,j})^p\,dm\ll1.                  \tag{6}
\]
In fact, for any \(u\ge\max(t,1)\) and \(i\le j\),
\[
  \mathbb E_\pi[1_{\{v\ {\rm positive}\}}C_{v_i}^{-u}]
                       \le\mathbb E_\pi D_{v_i}^{-t}=m_s^i .
\]
By Minkowski the moments
\(\mathbb E_\pi[1_{\{v\ {\rm positive}\}}(1+V_v)^u]\)
are bounded uniformly in \(j\) for each such \(u\).
Take \(u\ge p-1+\eta\) also, and apply (4) with \(b=t\).
This proves (6) even for \(t<1\).

## 3. A common majorant for all positive suffixes

For \(j\ge0\) set
\[
 \mathcal R_j^+ f(x)=
  \sum_{\substack{|v|=|b|=j,\ v\ {\rm positive}\\ B_b=B_v}}
     \pi(v)(D_b/D_v)^s f(F_v^{-1}F_b x).
\]
Each argument map is a bijective affine isometry of \(\mathbb Z_3\).
The sum of coefficients is
\[
  \sum_{\substack{|v|=j\\ v\ {\rm positive}}}\pi(v)J_j(v)
     =\int W^+_{t,j} W_{s,j}\,dm\ll1                               \tag{7}
\]
by (6), (3) at \(A=\mathbb Z_3\), and Hölder.

We need one positive operator dominating **every** \(\mathcal R_j^+\).
Call a pair in this sum primitive if it is empty or its last letters
differ. Strip the longest common suffix from a pair. The resulting
pair is primitive, since the first word is still positive and
\(B_{vc}=B_{bc}\) is equivalent to \(B_v=B_b\) by injectivity of
\(F_c\). Under extension by a common suffix \(c\), the argument map
and ratio \(D_b/D_v\) are unchanged, and the coefficient acquires
the factor \(\pi(c)\).

For any positive \(v\), the probability that a random continuation
of any given length preserves positivity is bounded below by
\(\delta>0\), uniformly in \(v\). Indeed some \(D_g>1\) since
\(m_s<1\). Force \(k\) copies of this gap, then the probability of
ever falling below one is bounded by
\(D_g^{-kt}\sum_{j\ge1}m_s^j\) by the union bound. Fix \(k\) making
this less than \(1/2\), and use the resulting infinite continuation
event for all lengths.

Every primitive pair of length at most \(j\) thus contributes at least
\(\delta\) times its coefficient through extensions to length \(j\)
in (7). Since stripping is unique, the sum of primitive coefficients
over **all lengths** is finite. Let \(\mathcal R\) sum exactly these
primitive terms. The extension factors to any one length sum to at
most one for each pair. Consequently,
\[
       \mathcal R_j^+ f\le\mathcal R f\quad(j\ge0),\qquad
       N(\mathcal R f)\ll N(f).                                     \tag{8}
\]

## 4. The prefixes ending after a drop

For \(i\ge\ell\ge0\) let \(\mathcal U_{i,\ell}\) consist of words
\(u\) of length \(i\) satisfying \(e(u)>0\) and
\(D_{u_{i-\ell,\ell}}\le1\). Put
\[
      f_{i,\ell}=\sum_{u\in\mathcal U_{i,\ell}}D_u^t 1_{B_u},
       \qquad f_\ell=\sum_{i\ge\ell} f_{i,\ell}.
\]
We claim
\[
                        N(f_\ell)\ll m_s^{\ell/p}.                 \tag{9}
\]

Fix a bin \([R,2R)\) of values \(D_u\). At each \(y\) the
multiplicity of legal words in the bin with \(e(u)>0\) is uniformly
bounded, even across all lengths. To see this, take two such words
\(u,u'\) of lengths \(i\ge i'\), put \(d=i-i'\), and let \(v\)
be the last \(i'\) gaps of \(u\). Then \(B_u\subseteq B_v\), hence
\(B_{u'}=B_v\). The restart and prefix bounds defining \(E\) give
\[
 B(d+1)^{A_0}\ \ge\ J_{i'}(v)\ \ge\ (D_{u'}/D_v)^s
   \ \ge\ (D_{u_d}/2)^s\ \ge\ (e^{cd}/(2B))^s .
\]
So \(d\) is bounded. At any single length the bin determines the
total gap uniquely, and the \(V_u\) are bounded by
\(\tfrac B3\sum_{j\ge0}e^{-cj}\). Spacing now proves the assertion.
The bin's contribution to \(f_\ell\) is therefore \(O(R^t)\)
pointwise.

Its integral is at most
\[
 R^{-s}\sum_{i\ge\ell}
     \Pr_\pi\{D_{w_i}\in[R,2R),\ D_{w_{i-\ell,\ell}}\le1\}
                     \ll R^{-s}m_s^\ell .                          \tag{10}
\]
For the inequality on the right, condition in each summand on the
last \(\ell\) gaps, whose common product law is independent of the
preceding \(i-\ell\) gaps. For each fixed product, the sum over the
preceding lengths is bounded by the expected number of visits to
an interval \([R',2R')\) by the product process started at one.
This is uniformly bounded. After the first entrance, a return \(j\)
steps later needs a fresh product at most two, of probability at most
\(2^t m_s^j\), and one sums over \(j\ge1\).
The last-\(\ell\) product is at most one with probability at most
\(m_s^\ell\), giving (10).

Sum the two bounds over \(R=2^k,\ k\in\mathbb Z\). Splitting at
\(R=(m_s^\ell/m(A))^{1/r}\) yields
\[
 \int_A f_\ell\,dm\ll
 \sum_R\min\{m(A)R^t,m_s^\ell R^{-s}\}
                  \ll m(A)^{1/q} m_s^{\ell/p}.
\]
This proves (9).

## 5. Splitting at the minimum

Fix \(0\le j\le n\) and put \(k=n-j\).
For each word \(w\) occurring with positive coefficient in \(H_n\),
choose the first index \(i\) minimizing \(D_{w_i}\) over \(k\le i\le n\).
Split \(w=uv\) at \(i\), and put \(\ell=i-k\). Then \(v\) is positive
and \(u\in\mathcal U_{i,\ell}\). In \(P^j\) split the other word
\(z=ab\) at \(\ell\), so \(|b|=|v|=n-i\).
The condition \(F_z x\in B_w\) requires \(B_b=B_v\) and then reduces
to \(F_v^{-1}F_b F_a x\in B_u\). The weights factor as
\[
 3^{-j}D_z^sD_w^t
       = 3^{-\ell}D_a^s\,\pi(v)(D_b/D_v)^s D_u^t .
\]
Bound \(e(w)\) by one and keep only the stated restrictions on \(u,v\).
Since \(j=n-i+\ell\) is determined by \(i,\ell\), we obtain
\[
 \sum_{j=0}^n P^jH_n
  \le \sum_{\ell=0}^n P^\ell
           \sum_{i=\ell}^n \mathcal R_{n-i}^+ f_{i,\ell}
  \le \sum_{\ell\ge0} P^\ell\mathcal R f_\ell .
\]
For \(j>n\), (2) gives \(P^jH_n\le B m_s^{j-n}\).
Thus (5), (8), and (9) imply
\[
                N(h_n)\ll 1+\sum_{\ell\ge0}(1+\ell)m_s^{\ell/p}
                       \ll 1.
\]
By monotone convergence \(N(h)<\infty\), proving the upper bound.

## 6. The lower tail

For \(R>1\) consider the words \(u\) first crossing \(D_u\ge R\).
These are disjoint path cylinders. They cover \(E\), and
\(\sum_u e(u)\pi(u)=\Pr_\pi(E)\).
Those with \(e(u)\ge\epsilon=\Pr_\pi(E)/2\) therefore have total
\(\pi\)-mass at least \(\epsilon\). Each has
\(R\le D_u\le D_1 R<2R\). By the multiplicity bound in §4 their
ternary cylinders have union of measure at least a constant times
\[
           \sum_{u:\ {\rm retained}}3^{-|u|}
                \ge (2R)^{-r}\epsilon .
\]
By (2), \(h\ge H_{|u|}\ge\epsilon R^t\) on every retained cylinder.
Choosing \(R=(2z/\epsilon)^{1/t}\) proves the lower bound in (1).

## 7. Lean scope

[DynamicsWeak.lean](DynamicsWeak.lean) checks the finite weighted version
of (5) under the two moment bounds and a binary logarithmic bound on
the maximum, using dyadic layers and real exponents. It also checks the
minimum split and coefficient identity of §5. The overlap estimates,
path construction, limits, and theorem (1) are written proofs.
