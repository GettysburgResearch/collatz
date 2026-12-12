# Convergence of collision increments and the critical distribution of sizes

**Status.** Proposed written results. We use the operators, definitions
and supercritical upper estimate in [HARMONIC](HARMONIC.md). We use
[Weaver, paper 146, §§7–8](https://rstation.ai/problems/collatz/papers/146)
for the linear bound and the limiting interaction formula. The latter
paper explicitly leaves open equality in its (21) and convergence of the
increments. We prove both. No claim of integer convergence follows from
these statements.

Use probability Haar measure m on the 3-adic integers, write
\(F_g x=(3x+1)/2^g\), \(L_g=3/2^g\), and define
\[
  b_g(f)(y)=L_g1_{F_g\mathbb Z_3}(y) f(F_g^{-1}y),\qquad
  K f=\sum_{g\ge1} b_g(f).
\]
Write \(W_n=K^n1\), \(W=\lim_n W_n\) in \(L^1\), and
\(E_n=\int W_n^2\,dm\). Thus \(W_n\) is the conditional expectation
of W at depth n, and \(K W=W\). Put
\[
 C_n=\sum_{g\ne h}b_g(W_n)b_h(W_n),\qquad
 C=\sum_{g\ne h}b_g(W)b_h(W),\qquad
 D=\int C\,dm .
\]
The imported results are \(E_n\ll n+1\), \(0<D<\infty\) and
\[
 D=2\kappa\mu,\qquad
 \kappa=\lim_{u\to\infty}u^2m\{W>u\},\qquad
 \mu=\log3-\tfrac43\log2>0.
\]
In fact finiteness of D also follows from the energy bound by Fatou
and \(\int C_n\,dm=E_{n+1}-E_n\).

## 1. Uniform integrability by two residual addresses

We claim
\[
         C_n\longrightarrow C\text{ in }L^1(m),\qquad
         E_{n+1}-E_n\longrightarrow D,\qquad E_n/n\longrightarrow D.
                                                               \tag{1}
\]
The key observation is an elementary comparison. There is \(a>0\)
such that
\[
                    m\{W\ge a\}=b>1/2,
\]
since W is positive almost everywhere on the units, a set of Haar mass
\(2/3\). See [paper 9, proof of Theorem 8](https://rstation.ai/problems/collatz/papers/9).
Let \(\mathcal F_j\) be the partition at depth j. For every ordered
pair of letters g and h we have
\[
  a^2(2b-1)b_g(W_n)b_h(W_n)
       \le \mathbb E_m[b_g(W)b_h(W)\mid\mathcal F_{n+1}].         \tag{2}
\]
To see this, work on one cylinder A of depth \(n+1\). Expand
\(b_g(K^n W)\) over words w of length \(n+1\) with first letter g.
Each word has image one cylinder. If that cylinder is A, the term is
\(L_w W(F_w^{-1}y)\), with \(L_w=\prod_i L_{w_i}\). Otherwise its
term vanishes throughout A. Do the same for h and a word v.
For each contributing pair, both inverse maps carry normalized Haar
on A to probability Haar on the whole space. Consequently the two
residual values of W are simultaneously at least a on a fraction
at least \(2b-1\) of A. Integrate there and sum the positive terms,
using \(KW=W\). Replacing both residual values by one gives exactly
\(b_g(W_n)b_h(W_n)\), proving (2). No independence of the addresses
is needed.

Sum (2) over \(g\ne h\). Since C is integrable, the conditional
expectations of C are uniformly integrable, and therefore so are the
\(C_n\). For each g the factor \(b_g(W_n)\to b_g(W)\) almost
everywhere, and the sums \(W_{n+1}\to W\) almost everywhere. Thus
the sequences of nonnegative factors converge in \(\ell^1\) at
almost every point, which gives \(C_n\to C\) there. Vitali convergence
gives the first limit in (1). The other two follow by integration
and averaging.

The same comparison bounds every nonnegative weighted sum of branch
pairs by the corresponding conditional expectation up to the fixed
factor \(1/(a^2(2b-1))\), whenever the latter is finite.

## 2. A joint spatial and size limit

Let \(R_p=3^{p-1}/(2^p-1)\), \(\pi_p(g)=L_g^p/(3R_p)\), and
\(\sigma_p\) be the law of the convergent 3-adic address
\(\lim_j F_{g_1}\cdots F_{g_j}(0)\) under independent letters with
probabilities \(\pi_p\). Under the probability
\(W_n(y)^2\,dm(y)/E_n\), the pair
\[
                     (y,\ n^{-1}\log W_n(y))
\]
converges in distribution to
\[
                    \sigma_2\otimes\mathrm{Unif}[0,\mu].       \tag{3}
\]
The logarithm on zero-density cylinders is irrelevant. More precisely,
for every real z and continuous f,
\[
 \lim_{n\to\infty}\frac1n\int f W_n^{2+z/n}\,dm
       =D\left(\int f\,d\sigma_2\right)\int_0^1 e^{\mu z t}\,dt .
                                                               \tag{4}
\]

Here are the details. For p near two put
\[
 C_{k,p}=W_{k+1}^p-\sum_g b_g(W_k)^p,\qquad
 S_p\nu=\sum_g\pi_p(g)(F_g)_*\nu.
\]
All the \(C_{k,p}\) are nonnegative. For \(p_n=2+z/n\) we have
\[
       \|C_{k,p_n}-C\|_1\longrightarrow0
                          \quad(k\to\infty,\ n\ge k).          \tag{5}
\]
Indeed \(C_{k,p_n}\to C\) almost everywhere by the pointwise
\(\ell^1\) convergence above and \(p_n\to2\). For a nonnegative
sequence of sum s with largest term m and normalized terms \(u_i\)
when \(s>0\), we have
\[
 1-\sum u_i^p\le1-(m/s)^p\le p(1-m/s)\le p(1-\sum u_i^2).
\]
Thus \(C_{k,p}\le p W_{k+1}^{p-2} C_k\) where \(W_{k+1}>0\).
On \(W_{k+1}\ge1\), for \(p=p_n\), the prefactor is uniformly
bounded since \(W_{k+1}\le3^{k+1}\). Below one use
\(C_{k,p_n}\le1\) for all large n. This proves (5) by uniform
integrability. For fixed k the norms stay bounded as well.

At each p we have the exact recurrence on measures
\[
           W_{k+1}^p m=R_p S_p(W_k^p m)+C_{k,p}m .              \tag{6}
\]
Use \(p=p_n\) throughout the n steps. Since
\(\log R_{p_n}=\mu z/n+O_z(n^{-2})\), after division by n the
initial term is negligible. By (5) the remaining terms can be replaced
in total variation, with error tending to zero, by
\[
               \frac1n\sum_{j=0}^{n-1}R_{p_n}^j S_{p_n}^j(C m).
\]
Against every depth-l test and every \(j\ge l\), the measure
\(S_{p_n}^j(Cm)\) gives exactly D times the \(\sigma_{p_n}\) average.
These averages converge to the corresponding \(\sigma_2\) averages,
by total variation continuity of the letter law. The scalar Riemann
sum now gives (4) for cylinder tests. Uniform approximation by
cylinders and bounded total mass give (4) for continuous f.
Taking f to be an indicator of each cylinder and using the ordinary
moment generating function convergence theorem proves (3).

The spatial distribution of each new martingale increment also
converges:
\[
              (W_{n+1}-W_n)^2 m\ \Rightarrow\ D\sigma_2.       \tag{7}
\]
Indeed for tests on \(\mathcal F_l\), \(n\ge l\), the left side
acts as \((W_{n+1}^2-W_n^2)m\) by conditional expectation. Iterate
(6) at two for l steps on each term. The first l interaction differences
tend to zero by (1), and the remaining measure acts as
\((E_{n+1-l}-E_{n-l})\sigma_2\). This proves (7) by the same
approximation argument.

## 3. Above the critical exponent

For each fixed \(p>2\), the same recurrence gives
\[
              R_p^{-n} W_n^p m\ \Rightarrow\ A_p\sigma_p,
   \qquad A_p=1+\sum_{k\ge0} R_p^{-k-1}\int C_{k,p}\,dm<\infty. \tag{8}
\]
Finiteness follows from HARMONIC (1), telescoping (6) in total mass.
For a fixed depth-l test, every term propagated at least l times
already acts as its total mass times \(\sigma_p\). The contribution
of younger terms tends to zero by summability. This proves (8).
