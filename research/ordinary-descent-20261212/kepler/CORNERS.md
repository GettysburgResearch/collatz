# Dense derivative jumps in the whole-orbit avoidance phase

**Proposed written consequence of [BOUNDARY](../avoidance/BOUNDARY.md)
and [PHASE](../avoidance/PHASE.md).** With the hypotheses and notation
of those notes, the positive periodic coefficient \(\mathcal P\)
for whole-orbit survival is Lipschitz. Its left and right derivatives
exist at every point. They differ at a **countable dense set** of
phases, all lying in the image of \(\alpha\mathbb Z\) on the circle.
There is a derivative at every other phase. We describe the exact
derivative jumps and a lower bound along an irrational rotation.

## 1. Two prefix identities

For a finite bit word w in physical order write \(P(w)\) for its
probability under independent Bernoulli-\(\alpha\) sampling,
\(\alpha=\log_3 2\). Let
\[
   L_w=3^{Q(w)}2^{-|w|}=3^{S(w)},\qquad
   F_w(z)=L_w z+\beta_w
\]
for the affine map applying \(F_i(z)=(3^i z+i)/2\) in that order.
Thus \(F_{uv}=F_v\circ F_u\). A word w is legal at y when
\(y\in F_w\mathbb Z_3\).

For every measurable set H of infinite words,
\[
               \mu_+\{w e:e\in H\}=P(w)\,\mu_+(H).               \tag{1}
\]
To prove it, first restrict the left to paths with minimum above
\(-u\), with u large enough that w passes. Restrict H on the right
to paths with minimum above \(-u-S(w)\). Formula (1) of BOUNDARY
proves equality on cylinders, and both restrictions have finite
mass. Extend to measurable sets and let u increase to infinity.
The bounded-minimum support in BOUNDARY proves (1). This identity
does not assert independence under normalization on a fixed
bounded-minimum set.

Put \(D(y)=\sup_{v\ {\rm legal\ at}\ y}L_v\), allowing the empty
word. For \(z_i=F_{e_{[1,i]}}z\), PHASE's convention on inclusive
prefixes, we have
\[
 A(e,z)=\sup_{i\ge0}D(z_i)3^{-S_i(e)}
       =\lim_{i\to\infty}D(z_i)3^{-S_i(e)}.
\]
Indeed each legal inverse competitor at one date extends as a
forward word by the next actual bit to compete at the next date
with exactly the same normalized value. Taking the two increasing
cutoffs together yields the definition by \(A_L\) in PHASE.
Consequently
\[
                 A(w e,z)=L_w^{-1}A(e,F_w z).                    \tag{2}
\]
Both formulae apply at every finite prefix, and (2) also holds
for infinite values.

## 2. Replicating a phase atom

Take \(\theta=\log_3(\alpha/(1-\alpha))\) and the nonzero finite
measure \(\nu\) of PHASE §5. It is the image, under
\(\log_3(B/A)\bmod1\), of
\[
        1_{\{e_1=1\}} A^{-(1-\theta)} B^{-\theta}
                        \,d\mu_+(e)\,dm_3(z)\,d\mu_-(f)
\]
on the finite loci, with \(m_3\) probability Haar measure.
By attainment in that section the image is concentrated on the
countable subgroup \(\alpha\mathbb Z\bmod1\).

For \(m\ge0\) restrict this measure to the prefix \(1\,0^{2m}\)
before taking its image. The two maps \(F_1\) and \(F_{1\,0^{2m}}\)
both carry Haar to normalized Haar on \(2+3\mathbb Z_3\).
The latter image statement uses \(2^{2m}=1\bmod3\).
Their multipliers differ by a factor \(2^{-2m}\). Integrate first
over z, then use (1)–(2). Compared with the full prefix 1, the
restricted image is exactly
\[
      \left[(1-\alpha)2^{-(1-\theta)}\right]^{2m}
                        (R_{-2m\alpha})_*\nu ,                  \tag{3}
\]
where \(R_s(x)=x+s\bmod1\). In particular \(\nu\) dominates (3).
A single atom thus entails atoms along a dense forward irrational
rotation. Such an atom exists by concentration on the displayed
countable group and the nonzero mass.

## 3. Derivative formula

Let
\[
 \Psi(s)=\sum_{j\in\mathbb Z}\psi(j-s),\qquad
 \psi(y)=\min\{3^{-\theta y},3^{(1-\theta)y}\}.
\]
The function \(\Psi\) is Lipschitz. Indeed on any bounded interval
its tails have summably bounded Lipschitz constants by exponential
decay, and it is periodic. At every integer the right derivative
minus the left derivative is \(-\log 3\); all other points are
smooth. PHASE (2)–(4) give
\[
         \mathcal P(x)=c_\sigma\int\Psi(x+u)\,d\nu(u).
\]
Dominated convergence on the one-sided difference quotients gives
the claimed derivatives, with
\[
        \boxed{\displaystyle
        \mathcal P'_+(x)-\mathcal P'_-(x)
                   =-c_\sigma(\log3)\,\nu(\{-x\}).}              \tag{4}
\]
Equations (3)–(4) prove the assertions. In particular the phase
has no open interval of continuous differentiability. The proof
uses positivity of the survival weight. It does not give the
same jump set for the first-entry difference of two shifted phases.
