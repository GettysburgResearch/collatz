# At what eigenvalues does a positive density exist?

**Proposed written theorem.** We determine the entire positive
eigenvalue range on the Haar spaces, including the **lower**
endpoint, for all tilts above the zero real-drift tilt. We also
give the complex point spectrum there. In particular at the
example \(s=3/2\) of [TILT](TILT.md) the lower positive endpoint
is strictly below the eigenvalue of the constant function. It is
attained by a bounded strictly positive function.

We use the upper endpoint classification in
[DYNAMICS_BOUNDARY](DYNAMICS_BOUNDARY.md), and adapt the
positive-drift comparison of
[PR 231, BRIDGE_TRACE §3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/BRIDGE_TRACE.md).
Only the exclusion below the lower endpoint imports the
[PR 231 inverse multiplicity theorem](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md).
For comparison [PR 231, SPECTRUM](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/SPECTRUM.md)
treats the different regime \(s=1\). We do not resolve its remaining
point-spectrum question.

## 1. Statements

Let m be probability Haar on the ternary integers. Put
\[
 F_g x=(3x+1)/2^g,\quad L_g=3/2^g,\qquad
 P_s f(x)=\tfrac13\sum_{g\ge1}L_g^s f(F_g x),\qquad
 R_b=\frac{3^{b-1}}{2^b-1},\quad \psi(b)=\log R_b .
\]
Use \(K_s\) for the Haar adjoint of \(P_s\), as in TILT. Define d
by \(\psi'(d)=0\) and b by \(b\psi'(b)=\psi(b)\).
They are unique, \(1<b<d<2\), by strict convexity, the signs
of the derivatives at one and two, and \(R_1=R_2=1\). Numerically
\(b\simeq1.35509\) and \(d\simeq1.43803\).
For
\[
                   \boxed{s>d}
\]
define
\[
 \kappa_s=R_b^{s/b},\qquad
 \Lambda_p=\begin{cases}
       (3/2)^s &p=1,\\
       R_{sp'}^{1/p'} &1<p<\infty,\quad p'=p/(p-1),\\
       R_s &p=\infty .
       \end{cases}
\]
For every \(1\le p\le\infty\) the spectrum on \(L^p(m)\) is
the closed disk of radius \(\Lambda_p\). The eigenvalues are

| Space | Complex point spectrum | Positive real eigenvalues admitting nonzero nonnegative functions |
|---|---|---|
| \(1\le p<\infty\) | Open disk | \([\kappa_s,\Lambda_p)\) |
| \(p=\infty\) | Closed disk | \([\kappa_s,R_s]\) |

Every complex eigenvalue has infinite geometric multiplicity.
Every entry of the last column admits an eigenfunction positive
almost everywhere. The separate eigenvalue zero even admits
nonnegative functions supported on \(3\mathbb Z_3\).
The lower endpoint does not depend on p. Its attainment follows
from a bound on a sum over **all possible inverse lengths** at
the critical pressure. We give this part first.

Under \(s>d\) write
\[
 \pi(g)=L_g^s/(3R_s),\qquad
 \delta=b/s,\quad
 \pi_b(g)=L_g^b/(3R_b).
\]
These are geometric laws of success probabilities \(1-2^{-s}\)
and \(1-2^{-b}\). In particular
\(\mathbb E_\pi\log L_g=\psi'(s)>0\). Use independent gaps,
chronological words w, products \(C_w=\prod L_g\), masses
\(\pi(w),\pi_b(w)\), and \(B_w=F_w\mathbb Z_3\). Write
\[
       W_{a,n}=\sum_{|v|=n} C_v^a 1_{B_v}=K_a^n1 .
\]
Here the weights are **unnormalized** throughout.
Cylinder masses are \(3^{-n}\). For a word w put
\[
       J_a(w)=\sum_{\substack{|v|=|w|\\B_v=B_w}}(C_v/C_w)^a .
\]
This quantity increases when the same suffix is appended to
every pair. Write \(J_a(\omega)=\sup_n J_a(\omega_n)\) for an
infinite sequence with prefixes \(\omega_n\).

## 2. Synchronous competitors

We need \(J_b(\omega)<\infty\) for \(\pi\)-almost all paths. We
include a direct proof which works for any fixed \(b>1\).
For a chronological word v define
\[
  F_v(x)=C_v(x+V_v)=C_v x+\beta_v,\qquad
  V_v=\tfrac13\sum_{i<|v|} C_{v_i}^{-1}.
\]
At fixed length, clock (sum of gaps) and cylinder the \(V_v\)
are spaced by at least one, by the integer inverse argument
of TILT §1.

Fix n. Except on an event of probability \(O(e^{-cD})\),
\(\log C_{\omega_i}\ge K\log(i+1)-D\) for all i, for a sufficiently
large fixed K and \(D\ge1\). Indeed a sufficiently small negative
power of \(L_g\) has expectation strictly below one. Apply Markov's
inequality and sum over i.

For \(0\le k<n\) let w be the segment of \(\omega\) after k
through n. Except with probability \(O(e^{-c'D})\) on the preceding
event, **all** competitors of this suffix satisfy
\[
            C_v\le e^{4D} C_{\omega_n}(1+k)^{-2}.                  \tag{1}
\]
To check this let \(2^h=C_v/C_w\) for a violation. Then
\[
 h\log 2>3D+(K-2)\log(1+k),\qquad
 V_w\ll e^D C_{\omega_k}\ll 2^h(1+k)^2.
\]
For each fixed v and h the clock of w is fixed. Spacing allows
\(O(2^h(1+k)^2)\) possibilities. Each has probability
\(2^{-sh}\pi(v)\). Sum over v, then h above the given bound and
then k. Choosing \((s-1)(K-2)>4\) suffices. All constants are
uniform in n.

For a full competitor v, every suffix shares its cylinder with
the corresponding suffix of \(\omega_n\) by nesting and equal
depth. As \(3\beta_v\) is the sum of the products of all nonempty
suffixes, (1) gives \(\beta_v\ll e^{4D}C_{\omega_n}\).
At a ratio \(c=C_v/C_{\omega_n}\) there are therefore
\(O(1+e^{4D}/c)\) competitors, with \(c\le e^{4D}\). Sum \(c^b\)
over these dyadic bins to get \(J_b(\omega_n)\ll e^{4bD}\).
Pass to the limit by monotonicity. In fact \(J_b\) has some
positive moment.

Call a pair w,v of equal length and cylinder primitive if
it is empty or its last letters differ. With
\(r=\pi(v)/\pi(w)\) the following useful estimate includes
**all lengths**:
\[
       \sum_{\substack{w,v\ {\rm primitive}\\J_b(w)\le B}}
                         \pi(w)\,r^\delta\le B .                   \tag{2}
\]
Indeed at fixed w the sum of \(r^\delta\) over primitive rivals
is the increment of \(J_b\) at that date, with initial increment
one at the empty word. The other rivals are precisely the ones
obtained by extending a shorter pair. Sum along \(\omega\) until
the bound B is exceeded and take expectations.

## 3. Good paths and the critical sum

Write \(\Omega\) for gap sequences with law \(\pi\), \(X=\mathbb Z_3
\times\Omega\), \(\rho=m\times\pi\) and
\(T(x,g\omega)=(F_g x,\omega)\) on X. A synchronous variant of
\(\xi=(x,\omega)\) is obtained by replacing a prefix w by a
competitor v, starting at \(z=F_v^{-1}F_w x\) to reach the same
point at the same time. Use only the primitive pairs, so each
variant occurs once. The starting-point change is a bijective
affine isometry. Use again \(r=\pi(v)/\pi(w)\), including \(r=1\)
for the unchanged sequence.

For \(B\ge1\) call \(\xi\) good when \(J_b(\omega)\le B\)
and for **every** synchronous variant and every \(l\ge0\),
\[
                    r^\delta W_{b,l}(z)/R_b^l\le B.                \tag{3}
\]
These sets increase to full measure. Indeed for fixed \(\omega\)
with \(J_b(\omega)<\infty\), the sum of \(r^\delta\) over its
variants equals \(J_b(\omega)\). The functions \(W_{b,l}/R_b^l\)
form a nonnegative mean-one martingale in the ternary digits,
since deleting the innermost gap gives the coarser projection.
Doob's maximal inequality for each variant and the union bound
give a probability at most \(J_b(\omega)/B\) for failure of (3).

Here is the critical bound. Write \(Z_u=C_u^b/R_b^{|u|}\).
For \(A>0\), let the sum range over words u such that
\(Z_v\le A\) at every suffix v, including the empty one. Then
\[
      \sum_u 3^{-|u|} C_u^s \kappa_s^{-|u|}
                     \ll_s A^{s/b-1}.                             \tag{4}
\]
Indeed under \(\pi_b\) generate the word in reverse order.
The summand is exactly \(\pi_b(u) Z_u^{s/b-1}\).
The process \(Y_j=Z_{u_j}^{s/b-1}\) read in this reverse order
has one-step conditional mean \(M Y_j\), where
\(M=R_s/\kappa_s>1\). Stop at the first crossing of
\(A^{s/b-1}\), truncated at any fixed length N. The stopped value
is bounded by a constant times \(A^{s/b-1}\) when \(A\ge1\),
since the upward factor is bounded. Telescoping expectations
gives
\[
   (M-1)\sum_{j<N}\mathbb E[Y_j1_{\{\text{no crossing through }j\}}]
                  \ll_s A^{s/b-1}.
\]
Let N grow. The sum is empty when \(A<1\). This argument avoids a
loss depending on the length of the surviving prefix.

## 4. Bounded positive eigenfunctions, including the minimum

Use the meeting relation of [DYNAMICS_BOUNDARY §2](DYNAMICS_BOUNDARY.md).
Discard eventually periodic gap sequences. Two paths \(\xi,\chi\)
are equivalent when \(T^n\xi=T^j\chi\) for some \(n,j\ge0\).
Then \(k(\xi,\chi)=n-j\) is independent of the meeting chosen,
since a different offset would imply eventual periodicity.
Fix a real \(\lambda\in[\kappa_s,R_s]\) and set \(\gamma=\lambda/R_s\).
Define the nonnegative measurable field
\[
       H_B(\chi)=\sup_{\substack{\xi\sim\chi\\\xi\ {\rm good}}}
                                 \gamma^{k(\xi,\chi)}
\]
with empty supremum zero. The supremum is over a countable list
of possible word replacements with measurable tests. We have
\(H_B(T\chi)=\gamma H_B(\chi)\) because T increases the offset
by one. Thus \(h_B(y)=\mathbb E_\pi H_B(y,\omega)\) satisfies
\(P_s h_B=\lambda h_B\) by conditioning on the first gap.

We verify that \(h_B\) is bounded uniformly in y. Nonnegative
offsets cost at most one. At a negative offset \(-l\), write
the prefixes of \(\xi,\chi\) as w and \(uv\), where \(|u|=l\)
and w,v are primitive competitors after stripping any common
suffix. Then \(z=F_u y\) starts a synchronous variant of \(\xi\).
For every suffix a of u, \(z\in B_a\), so (3) implies
\(Z_a\le B r^{-\delta}\). Hence by the union bound and (4)
the total contribution of negative offsets is at most
\[
 \begin{aligned}
 &\sum_{\substack{w,v\ {\rm primitive}\\J_b(w)\le B}}
   \pi(v)\sum_{u:\ Z_a\le B r^{-\delta}
                       \forall\,a\ {\rm suffix\ of}\ u}
                     \pi(u)\,\gamma^{-|u|}\\
 &\hspace{15pt}\ll_s B^{s/b-1}\sum_{\substack{w,v\ {\rm primitive}\\
                                       J_b(w)\le B}}
                   \pi(v)\,r^{-(1-\delta)}
       \ \le\ B^{s/b}.
 \end{aligned}
\]
Indeed \(\pi(v)r^{-(1-\delta)}=\pi(w)r^\delta\), exactly the
weight required in (2). This proves the uniform bound. Since
\(H_B\ge1\) on the good set, a positive mixture over integral
B with sufficiently fast decaying coefficients gives a bounded
eigenfunction strictly positive almost everywhere.

Conversely take a nonzero nonnegative integrable function with
\(P_s h=\lambda h\), \(\lambda>0\). It must have positive integral
on the units, as all gap images are units. Set
\(\theta=1-2^{-b}\). The equation defining b gives
\(H_2(\theta)=\theta\log_2 3\), with binary entropy in bits,
and \(\log3-(\log 2)/\theta=\psi(b)/b\).
By [PR 231, MULTIPLICITY (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md),
for every \(a>1/\theta\) every unit has an inverse word of n
gaps and clock at most an, for all sufficiently large n.
Consequently
\[
    \lambda^n\int h\,dm=\int W_{s,n}h\,dm
                  \ge (3/2^a)^{sn}\int_{\rm units} h\,dm .
\]
Take roots and then \(a\downarrow1/\theta\) to get
\(\lambda\ge\kappa_s\). This proves the necessity of the lower
endpoint with the stated input.

## 5. The entire circle on bounded functions

Normalize \(P=P_s/R_s\). On \(X\) from §3 write
\(D_g=L_g/R_s^{1/s}\). For a meeting with prefixes w,v
put \(d(\xi,\chi)=D_w/D_v\). The ratio is independent of the
meeting, as both products extend by the same factors.
For almost all \(\xi\),
\[
                      \sum_{\chi\sim\xi} d(\xi,\chi)^{-s}<\infty .  \tag{5}
\]
Here the normalized operator fixes constants, so the negative
offset estimate from DYNAMICS_BOUNDARY §2 needs a modification.

For the nonnegative offsets the sum is exactly
\(\sum_{k\ge0}D_{\omega_k}^{-s}J_s(\sigma^k\omega)\),
where \(\sigma\) shifts the gap sequence. This follows by
matching synchronous variants after k initial gaps.
The drift of \(\log D_g\) is \(\psi'(s)-\psi(s)/s>0\).
Section 2 gives a positive moment of \(J_s\), so the sum is
finite almost surely by the strong law and Borel–Cantelli.
For negative offset \(-l\), using the synchronous variants
from §3, the contribution is
\[
                \sum_{\rm variants} r\,W_{s,l}(z)/R_s^l .
\]
Indeed one prepends any l-gap word reaching z, gaining the
corresponding normalized weight. Raise the sum over all \(l\ge1\)
to power \(\delta<1\), drop cross terms by subadditivity,
and integrate in x for fixed \(\omega\). The result is at most
\[
                     J_b(\omega)\sum_{l\ge1}
                             (R_b/R_s^\delta)^l<\infty
\]
since all changes \(x\mapsto z\) preserve Haar, and
\(W_{s,l}^\delta\le W_{b,l}\). This proves (5).

As in DYNAMICS_BOUNDARY §2, take a measurable representative
in every such class by maximizing \(d^{-s}\), using a fixed
Borel order for the finitely many ties. This choice is consistent
by multiplicativity. The restriction of \(\rho\) to the set of
representatives is nonatomic and nonzero, since countably many
nonsingular prefix changes recover a conull set.

For \(|\zeta|=1\) prescribe any bounded function G on the
representatives and extend it to the class by
\[
           \mathcal F(\chi)=\zeta^{k(\xi_*,\chi)} G(\xi_*).
\]
As in §4, \(h(x)=\mathbb E_\pi\mathcal F(x,\omega)\) is bounded
and \(P h=\zeta h\). This identifies the **whole** bounded
eigenspace isometrically. Indeed the conditional expectations
of the extension given x and the first n gaps are
\(\zeta^{-n}h(F_{\omega_n}x)\), recovering \(\mathcal F\)
almost surely in the limit. Conversely these expressions for
any bounded eigenfunction are a bounded martingale. Its limit
has the required transformation rule, by discarding the first
gap, and hence comes from the displayed extension. Countable
nonsingular changes allow the identities throughout a conull
union of classes. This gives infinite multiplicity on the circle.

## 6. The other radii

For \(1<p<\infty\) put \(q=p'\), \(r=sq\). The power norm is
\(\|P_s^n\|_{p\to p}=\|W_{s,n}\|_q\). Indeed pointwise Hölder
gives
\[
    |K_s^n f|^q\le W_{s,n}^{q-1}K_s^n|f|^q .
\]
The function \(P_s^n W_{s,n}^{q-1}\) is constant by depth n,
with value \(\int W_{s,n}^q\). Integrate, and use f equal to
one for the opposite inequality. By the moment proof of TILT §2,
\[
                \|W_{s,n}\|_q\ll\Lambda_p^n .
\]
Indeed \(r-(q-1)>s>d\), so the strict inequality on R needed
there holds. Also \(R_s<\Lambda_p\) since \(\psi(t)/t\) is
strictly increasing above b. For \(p=1\) use the same norm
formula at \(q=\infty\). A word of clock \(n+k\) has
\(V_v\le2^k\) by the geometric sum over its prefix reciprocals.
Spacing thus gives at most \(1+2^k\) words at fixed cylinder
and k. Summation with weight \((3/2)^{sn}2^{-sk}\) gives
the same power bound. At all finite p, an eigenfunction of
modulus \(\Lambda_p\) satisfies
\[
                \int |h|\,dm\le
                   \Lambda_p^{-n}\int W_{s,n}|h|\,dm\to0 .
\]
First truncate h using the power bound, then use
\(\int W_{s,n}=R_s^n\). At infinity the power norm is simply
\(R_s^n\).

For positive eigenvalues between \(R_s\) and \(\Lambda_p\)
choose \(r>s\) with \(R_r^{s/r}=\lambda\). Then
\(p_r=r/(r-s)>p\) since \(R_r^{1/r}\to3/2\).
[DYNAMICS_BOUNDARY](DYNAMICS_BOUNDARY.md) applies because
\(r-(r/s-1)>s>d\). It gives a positive weak \(L^{p_r}\)
eigenfunction in strong \(L^p\). Taking representative value one
in that proof gives strict positivity almost everywhere.

Finally take any complex \(z\ne0\) of modulus below \(\Lambda_p\).
Use the depth martingale differences \(\Delta_j=E_j-E_{j-1}\)
for \(j\ge1\). As in PR 231, SPECTRUM §2, one has
\(P_s E_{j+1}=E_j P_s\), by the affine cylinder changes of variables.
For finite p choose \(r>s\) with \(p_r>p\) and
\(\lambda=R_r^{s/r}>|z|\). In the infinite-dimensional eigenspace
just constructed at \(\lambda\), restrict to mean-zero functions h.
Then
\[
                       \sum_{j\ge1}(z/\lambda)^{j-1}\Delta_j h
\]
converges in \(L^p\), depends injectively on h and is an
eigenfunction of eigenvalue z. In fact
\(P_s\Delta_1 h=0\) and
\(P_s\Delta_{j+1}h=\lambda\Delta_j h\) for \(j\ge1\).
For \(p=\infty\) use the same argument with \(\lambda=R_s\)
and the bounded space in §5. Injection follows from the
martingale differences also in this case, using almost sure
convergence of \(E_j h\). At zero the subspace supported on
nonunits supplies infinite multiplicity. Taking closures and
using the power bounds gives the stated spectra.

## 7. The unresolved integer condition

In particular the lower endpoint is supplied by paths whose
starting trit is sampled with Haar measure. The eigenfunctions
in §§3–5 are insensitive to changing countably many trit values.
They cannot be evaluated on a proposed positive integer orbit
without more information. [Dyadic eigenmeasures](DYADIC_LIFT.md)
addresses a complementary question by concentrating all mass
on a countable set and taking the limit towards eigenvalue one.


## 8. Lean scope

[CriticalSum.lean](CriticalSum.lean) proves the uniform upper
bound in §3 on every finite alphabet at every finite horizon,
including subprobabilities, and the real-power weight identity
used after stopping. To pass to the countable alphabet, fix any
strict lower bound on the one-step mean between one and M,
use all sufficiently large finite truncations, and apply monotone
convergence. The passage to the limit, the path constructions and
the spectral classification are written arguments.
