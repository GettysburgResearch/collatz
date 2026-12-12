# The whole weak endpoint eigenspace

**Proposed written theorem.** For the ternary operators of [TILT](TILT.md),
take \(0<s<r\), and put
\[
 t=r-s,\qquad p=r/t,\qquad q=r/s,\qquad
 R_b=\frac{3^{b-1}}{2^b-1},\qquad a=R_r^{1/r},\qquad P=P_s/a^s.
\]
Assume
\[
              R_s<a^s,\qquad c=r-(q-1)>0,\qquad R_c<R_r.           \tag{H}
\]
This includes the entire range of TILT and also
\(d_0\le s<r<2\) where \(d_0=-\log_2(1-\log_3 2)\).
For each \(|\zeta|=1\)
there is an explicit linear isomorphism with bounded inverse
\[
 L^p(\mathcal B,\lambda)\ \longrightarrow\
       \{h\in L^{p,\infty}(\mathbb Z_3,m): Ph=\zeta h\}.              \tag{1}
\]
Here \(\lambda\) is a nonzero finite nonatomic measure on a set of
representatives of coalescing forward paths. For \(\zeta=1\) the
map and its inverse preserve positivity. Every nonzero function in
the target satisfies
\[
                    m\{|h|>z\}\asymp_h z^{-p}
                         \qquad(z\to\infty).                        \tag{2}
\]
This gives a second proof of weak endpoint existence, independent
of the positive set \(E\) used in [DYNAMICS_WEAK](DYNAMICS_WEAK.md).
It also describes the exact martingale boundary of **every** weak
endpoint eigenfunction. For \(r=2\) the unnormalized eigenvalues
here have modulus one.

The argument uses product Haar and independent gap laws. A specified
ordinary orbit is null for those laws, and its fate remains open.

## 1. Paths and overlap

To check the ranges, \(\log R_b\) is strictly convex with its
minimum at \(d_0\), and \(R_1=R_2=1\). For \(s>1\) we have
\(s<c<r\), so \(R_s\le R_r\) suffices for the last inequality in
(H). For \(s=1,\ r>2\) use \(c=1\). The first inequality in (H)
in the TILT range follows as there by strict convexity, while for
\(d_0\le s<r<2\) one has \(R_s<R_r<R_r^{s/r}\).
Also \(D_1=3/(2a)<2\) for every \(r>0\), since
\(D_1^r=3(1-2^{-r})<2^r\).

We recall the needed notation. Let \(m\) be ternary probability
Haar measure, and set
\[
 F_g x=(3x+1)/2^g,\quad L_g=3/2^g,\quad
 R_b=\tfrac13\sum_{g\ge1}L_g^b,\quad
 D_g=L_g/a,\quad \pi(g)=D_g^r/3.
\]
Products over words use the same symbols \(D,\pi\). Letters act
chronologically, \(F_{uv}=F_v F_u\), and \(B_v=F_v\mathbb Z_3\)
has mass \(3^{-|v|}\). Let \(\Omega\) carry independent
\(\pi\)-gaps, with law denoted also by \(\pi\). We use
\[
 X=\mathbb Z_3\times\Omega,\quad \rho=m\times\pi,\qquad
 T(x,g\omega)=(F_g x,\omega).
\]
Write \(\omega_i\) for the prefix of length \(i\), and \(\sigma\)
for deletion of the first gap. In particular
\[
 P f(x)=\tfrac13\sum_g D_g^s f(F_g x),\quad
             m_s=P1=\mathbb E_\pi D_g^{-t}<1 .
\]

Define
\[
 W_{b,j}=\sum_{|v|=j}D_v^b1_{B_v},\qquad
 J(\omega)=\sup_{j\ge0}
       D_{\omega_j}^{-s}W_{s,j}(F_{\omega_j}x),\qquad
 U(\omega)=\sum_{k\ge0}D_{\omega_k}^{-s}J(\sigma^k\omega).
\]
The expression defining \(J\) is independent of \(x\) since level-\(j\)
cylinders are equal or disjoint. Its terms increase with \(j\),
by appending the same last letter to every legal comparison word.

For some \(\eta>0\),
\[
                        \mathbb E_\pi U^{q-1+\eta}<\infty .         \tag{3}
\]
Indeed for \(b=s\) and all \(b\) sufficiently near \(s\) we have
\(\int W_{b,j}^{r/b}\,dm\ll_b1\) uniformly in \(j\).
This follows from the proof of TILT §2, or §2 of DYNAMICS_WEAK.
The required strict condition
\(R_{r-(r/b-1+\epsilon)}<R_r\) with positive subscript holds for
small \(\epsilon>0\) and \(b\) near \(s\) by (H). At \(s=1,\ r>2\) use
\(R_1=1<R_r\), so the argument includes a neighborhood below one.
Set \(\beta=q-1+\eta,\ b=r-s\beta=s-s\eta>0\). For \(\eta\) small,
\[
 \mathbb E_\pi\!\left[
       (D_{\omega_j}^{-s}W_{s,j}(F_{\omega_j}x))^\beta\right]
         =\int W_{b,j} W_{s,j}^{\beta}\,dm\ll1
\]
by Hölder with exponents \(r/b,\ r/(s\beta)\). Thus \(J\) has
finite \(\beta\)-moment. Also \(\mathbb E_\pi D_g^{-s\beta}<1\)
by continuity from \(m_s<1\) at \(\eta=0\). Independence of prefix
and suffix, followed by subadditivity for \(\beta\le1\) or Minkowski
otherwise, gives (3).

## 2. A measurable set of representatives

For paths \(\xi,\chi\in X\), write \(\xi\sim\chi\) if
\(T^n\xi=T^j\chi\) for some \(n,j\ge0\). Each class is countable.
Discard the invariant null set of eventually periodic gap sequences.
If the merging prefixes are \(w,v\), respectively, define
\[
          k(\xi,\chi)=n-j,\qquad d(\xi,\chi)=D_w/D_v .
\]
Every other meeting is obtained from the earliest one by extending
both prefixes with the same word. Indeed two distinct offsets
would force eventual periodicity. Hence \(k,d\) are well defined.
Passing to a common later meeting shows additivity of \(k\) and
multiplicativity of \(d\) along triples.

For almost every \(\xi=(x,\omega)\),
\[
 R(\xi)=\sum_{\chi\sim\xi} d(\xi,\chi)^{-s}<\infty,\qquad
 \sum_{\substack{\chi\sim\xi\\k(\xi,\chi)\ge0}}d(\xi,\chi)^{-s}
                           =U(\omega).                             \tag{4}
\]
For a fixed offset \(k\ge0\), the paths with a meeting at
\(n=k+j\) have the form
\[
      \chi=(F_v^{-1}F_{\omega_{k+j}}x,\ \text{the word }v
                          \text{ followed by }\sigma^{k+j}\omega)
\]
where \(v\) has length \(j\) and its cylinder equals that of the
\(j\) letters following \(\omega_k\). This list increases as a set
of paths when \(j\) grows. The sum of \(d^{-s}\) tends to
\(D_{\omega_k}^{-s}J(\sigma^k\omega)\). This proves the equality.

At offset \(-l<0\), take a meeting at \(n\) on the first path and
\(n+l\) on the other. Write the other prefix as \(uv\) with
\(|u|=l,\ |v|=n\). We need \(B_v=B_{\omega_n}\), then
\(F_v^{-1}F_{\omega_n}x\in B_u\). The sum for this meeting equals
\[
    \sum_{v:\ |v|=n,\ B_v=B_{\omega_n}}
       (D_v/D_{\omega_n})^s W_{s,l}(F_v^{-1}F_{\omega_n}x).
\]
Every displayed argument map preserves \(m\). Thus the integral
in \(x\) is bounded by \(m_s^l J(\omega)\).
The sets of paths again increase in \(n\), so the estimate holds
for the entire offset. Summing in \(l\) proves (4).

Finiteness of \(R\) is invariant by multiplicativity of \(d\).
Restrict to the resulting conull invariant Borel set. In each class
choose \(\xi_*\) minimizing \(d(\xi,\cdot)\), breaking ties by a
fixed Borel linear order, for instance lexicographic order on
digit and gap sequences. This minimum exists with finitely many
ties by (4) and is independent of \(\xi\) in the class.
Write \(\mathcal B\) for the selected paths and
\(\lambda=\rho|_{\mathcal B}\).
These choices are measurable since the paths of a class are listed
by countably many words and meeting times, with Borel tests for
admissibility, equality and comparison.

On the cylinder of prefix \(w\), the injective map \(T^{|w|}\)
multiplies \(\rho\)-mass by \(3^{-|w|}/\pi(w)=D_w^{-r}\).
Consequently the partial bijection replacing a prefix \(w\) by
\(v\) at a common meeting multiplies mass by \(d^{-r}\).
It follows for every nonnegative measurable \(f\) that
\[
       \int_X f\,d\rho=
        \int_{\mathcal B}\sum_{\chi\sim\xi_*}
          d(\xi_*,\chi)^{-r} f(\chi)\,d\lambda(\xi_*).              \tag{5}
\]
To see this directly, enumerate the pairs of prefixes and restrict
each partial bijection on \(\mathcal B\) to the Borel domain where
its image path has not already been listed. The images partition
the conull set. In particular \(\lambda\) is nonzero. It is finite
and nonatomic as a restriction of \(\rho\).

## 3. Projecting functions from the representatives

For \(G\in L^p(\lambda)\) extend it by
\[
 \mathcal F(\chi)=\zeta^{k(\xi_*,\chi)}d(\xi_*,\chi)^t G(\xi_*),
         \qquad h(x)=\mathbb E_\pi\mathcal F(x,\omega).              \tag{6}
\]
We show first that \(\mathcal F\) is integrable and
\[
       N(h)=\sup_{m(A)>0}m(A)^{-1/q}\int_A|h|\,dm
                        \ll\|G\|_{L^p(\lambda)} .                  \tag{7}
\]
For measurable \(A\subset\mathbb Z_3\) set
\[
   S_A(\xi_*)=\sum_{\chi\sim\xi_*}d(\xi_*,\chi)^{-s}1_A(x_\chi),
\]
where \(x_\chi\) is the first coordinate. Then
\[
              m(A)\le\int_{\mathcal B} S_A^q\,d\lambda
                         \le q\,m(A)\,\mathbb E_\pi U^{q-1}.        \tag{8}
\]
The lower bound follows from (5) by dropping cross terms, since
\(sq=r\). For the upper bound, take any finite list of paths in a
class ordered by increasing \(k(\xi_*,\chi)\). For their summands
\(a_i\ge0\) use
\[
                    (\sum_i a_i)^q\le
                       q\sum_i a_i(\sum_{j\ge i}a_j)^{q-1}.
\]
This follows by telescoping powers of the tail sums. Every term
in the tail has nonnegative offset relative to the current path
\(\chi\). By (4) the tail is at most
\(d(\xi_*,\chi)^{-s}U(\omega_\chi)\). Thus the right side is bounded
by \(q\sum_{\chi\sim\xi_*}d(\xi_*,\chi)^{-r}1_A(x_\chi)
U(\omega_\chi)^{q-1}\). Increase the finite lists to the whole
class and use (5) and product measure to obtain (8).

Now (5) gives
\(\int_{x\in A}|\mathcal F|\,d\rho=\int_{\mathcal B}|G|S_A\,d\lambda\).
This proves integrability and (7) by Hölder. The extension satisfies
\(\mathcal F(T(x,g\omega))=\zeta D_g^t\mathcal F(x,g\omega)\).
Taking conditional expectation in the first gap proves
\(P h=\zeta h\). More generally, with \(x\) and the first \(n\)
gaps observed,
\[
          \mathbb E[\mathcal F\mid x,\omega_n]
          =\zeta^{-n}D_{\omega_n}^{-t}h(F_{\omega_n}x)
          =:M_n(x,\omega).                                         \tag{9}
\]
Thus the projection is injective, since these conditional
expectations converge to \(\mathcal F\) almost surely and in \(L^1\).

## 4. Recovering the path limit of an arbitrary eigenfunction

Let \(h\) be any complex eigenfunction as in (1).
Its weak norm \(N(h)\) is finite by the usual integral of its
distribution function. The variables \(M_n\) in (9) are integrable
at every fixed \(n\) since \(W_{s,n}\) is bounded, and form a
martingale by the eigenfunction equation. We prove uniform
integrability. This step precludes any extra singular part in (1).

For a prefix-free collection \(\mathcal S\) of finite gap words put
\[
           W_{\mathcal S}=\sum_{w\in\mathcal S}D_w^s1_{B_w}.
\]
For every \(Q>1\) we have
\[
  \int W_{\mathcal S}^{Q}\,dm
    \le Q \sum_{w\in\mathcal S} \pi(w)D_w^{sQ-r}
                 \mathbb E_\pi[U^{Q-1}\mid w].                    \tag{10}
\]
Indeed at \(y\in B_w\) all legal words of length \(j\le n=|w|\)
share their cylinder with the length-\(j\) suffix of \(w\).
For any continuation \(\omega\) of \(w\), the sum of weights over
all such lengths is at most \(D_w^s U(\omega)\), by the definition
of \(J\). Order a finite subcollection by **decreasing** length and
use the same tail sum inequality as in §3. Integrate each leading
term on \(B_w\) and average the bound over continuations of \(w\).
This proves (10) by increasing limits.

For \(R>1\) let \(\tau_R\) be the first \(i\) with
\(D_{\omega_i}\ge R\), finite almost surely by
\(\Pr(D_{\omega_i}<R)\le R^t m_s^i\).
For \(\mathcal S_R\) the crossing words we have
\(R\le D_w\le D_1 R<2R\). With \(Q=q+\eta\) as in (3),
\[
          N_R=\sum_{w\in\mathcal S_R}1_{B_w},\qquad
           \int N_R\,dm\le R^{-r},\qquad
           \int N_R^{Q}\,dm\ll R^{-r}.                             \tag{11}
\]
The first bound follows by summing \(\pi(w)D_w^{-r}\). For the
second, divide (10) by \(R^{sQ}\) and use disjointness of the
path cylinders.

Choose \(1<u<p(1-1/Q)\), possible since \(Q>q\).
By (11),
\[
 \begin{aligned}
 \mathbb E_\rho |M_{\tau_R}|^u
   &=\int |h|^u\sum_{w\in\mathcal S_R}D_w^{r-tu}1_{B_w}\,dm\\
   &\ll R^{r-tu}\int |h|^u N_R\,dm
    \ll N(h)^u .                                                    \tag{12}
 \end{aligned}
\]
For detail, \(m\{|h|>z\}\le (N(h)/z)^p\), while
\(\int_A N_R\ll\min(R^{-r},R^{-r/Q}m(A)^{1-1/Q})\).
In the layer integral with weight \(u z^{u-1}\) split at
\(z=N(h)R^t\), taking the first bound below and the second above.
The exponent condition ensures convergence and the result is
\(O(N(h)^u R^{tu-r})\) before the factor \(R^{r-tu}\).
The case \(N(h)=0\) is immediate.

For fixed \(R\), the residual event \(\tau_R>n\) costs vanishing
first moment. Indeed its prefix set \(\mathcal S\) has probability
at most \(R^t m_s^n\). Apply (10) with \(Q=q\) and Hölder to (3)
to obtain
\[
 \int W_{\mathcal S}^q\,dm
        \ll (R^t m_s^n)^{\eta/(q-1+\eta)}.
\]
Moreover \(\int W_{\mathcal S}\,dm\le m_s^n\) and
\(W_{\mathcal S}\le C_0^n\) with \(C_0=\max(1,\sum_gD_g^s)\).
Layer integration as in DYNAMICS_WEAK §2 gives
\[
 \mathbb E_\rho[|M_n|1_{\tau_R>n}]
      =\int |h|W_{\mathcal S}\,dm
      \ll N(h)\left(m_s^{n/q}+n\|W_{\mathcal S}\|_q\right)\to0 .
\]
Hence \(M_{n\wedge\tau_R}\to M_{\tau_R}\) in \(L^1\) for fixed \(R\).
For each \(n\), take \(R>D_1^n\) so \(\tau_R>n\) surely. Conditional
expectation of \(M_{\tau_R}\) at date \(n\) gives \(M_n\).
Thus (12) bounds \(\sup_n\mathbb E_\rho|M_n|^u\). The martingale
converges almost surely and in \(L^1\) to a field \(\mathcal F\)
with \(h(x)=\mathbb E_\pi\mathcal F(x,\omega)\).

## 5. The inverse bound and lower tail

By (9) and passage to the limit,
\(\mathcal F(T(x,g\omega))=\zeta D_g^t\mathcal F(x,g\omega)\)
almost everywhere. All prefix replacements are nonsingular on
their domains, so we may remove the saturation of a null set and
have the identity and convergence throughout the remaining classes.
Thus \(\mathcal F\) has the form in (6) with \(G\) its restriction to
\(\mathcal B\). It remains to prove \(G\in L^p(\lambda)\).

For \(\xi_*=(x,\omega)\) with \(0<|G(\xi_*)|<z\), stop at the first
\(n\) such that
\[
                   D_{\omega_n}^t |G(\xi_*)|\ge 2z.
\]
This is finite for almost all representatives by the exponential
bound preceding (11). As \(z\to\infty\), the stopping index tends
to infinity for every such fixed nonzero representative with
unbounded products. By (9), eventually
\(|h(F_{\omega_n}x)|>z\), since \(|M_n|\to|G(\xi_*)|\).
Call a representative good at level \(z\) if the stated size
restrictions, finite stopping, and this strict inequality hold.
In (5) retain just the stopped image \(T^n\xi_*\) from each good
class. Since \(D_{\omega_n}^t |G|\le 2D_1^t z\),
\[
 z^p m\{|h|>z\}
       \ge (2D_1^t)^{-p}\int_{\mathcal B}
                    1_{\{\xi_*\ {\rm good\ at\ }z\}}\, |G|^p\,d\lambda .
\]
Fatou gives
\[
        (2D_1^t)^{-p}\|G\|_p^p
            \le\liminf_{z\to\infty} z^p m\{|h|>z\}
            \le N(h)^p .                                            \tag{13}
\]
This proves the remaining assertions of (1) and (2).
For \(\zeta=1\), positivity of \(h\) implies positivity of \(G\)
by the path limit, and the converse follows from (6).

## 6. Changing the tilt

As a consequence fix \(r\) and two admissible tilts \(s,b\).
At eigenvalue one for the normalized operators, there is a canonical
order isomorphism of the two nonnegative weak endpoint cones. In
terms of the martingale limit for \(h\) at tilt \(s\), it sends
\[
       h(x)\ \longmapsto\
        \mathbb E_\pi[\mathcal F(x,\omega)^{(r-b)/(r-s)}].
\]
Indeed use the common conull invariant set for the two exponents in
§2. The minimizing representative depends only on \(D\), and (6)
then gives exactly the power map on the two representative spaces.
This construction does not require choosing versions at any specified
ordinary integer.

## 7. Lean scope

[DynamicsBoundary.lean](DynamicsBoundary.lean) checks the real-power
ordered sum inequality behind (8) and (10) with arbitrary integer
ranks, including ties. The path decomposition, analytic estimates,
and classification are written proofs.
