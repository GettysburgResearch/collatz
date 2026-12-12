# A uniform multiplicity law on every dyadic fibre

**Proposed written theorem.** Use the physical affine walk of
[MAXWELL](MAXWELL.md). Put
\[
  \mathcal S=(\mathbb R\times\mathbb Q_3)/\Delta\mathbb Z[1/3],
         \qquad \pi:\mathbb R\times\mathbb Q_3\longrightarrow\mathcal S,
\]
where the lattice is diagonal. The domain
\(D=[0,1)\times\mathbb Z_3\) supplies a unique representative of
each point. Indeed remove the negative trits by diagonal translation
and then remove an integer to choose the real representative.
Tripling is invertible on the quotient, and \(2^n\) has kernel
\(\{\pi(j/2^n,j/2^n):0\le j<2^n\}\). For a chronological word w
of n physical bits, with q ones and integer numerator \(c_w\), put
\[
      f_w(X)=(3^q X+c_w)/2^n.
\]
For any prescribed \(\psi\in\mathcal S\), take \(X_q\in D\)
representing \(3^{-q}\psi\). Record the point
\(P_w=\pi(f_w(X_q))\) in the \(2^n\)-element fibre
\(\mathcal B_n(\psi)=\{P:2^nP=\psi\}\). Write
\[
     L(P)=\#\{w:P_w=P\},\qquad
     \mathcal A_n(\psi)=\{P\in\mathcal B_n(\psi):L(P)>0\}.
\]
Uniform w is the canonical conditional law in this experiment,
since a uniform seed in D projects to Haar measure and
\(2^nP_w=3^q\pi(X_q)\). The finite table makes sense at every
\(\psi\), including null fibres of Haar measure.

For **every sequence of prescribed fibres**, \(L(P_w)/\sqrt n\)
converges in law under uniform w to the density
\(4x^2e^{-x^2}/\sqrt\pi\) on \(x>0\), with all moments of real
orders greater than \(-3\). In particular
\[
 \boxed{\displaystyle
       \frac{n^{(1-p)/2}}{2^n}\sum_{P\in\mathcal A_n(\psi)}L(P)^p
                    \longrightarrow \frac{2\Gamma((p+2)/2)}
                                                {\sqrt\pi}}
                         \qquad (p>-2).                            \tag{1}
\]
There is divergence to infinity at and below the excluded endpoint.
For example the number of **distinct** outputs on each fibre is
asymptotic to \(2^{n+1}/\sqrt{\pi n}\), uniformly. For \(\psi=0\)
this gives the distribution of representation counts for the
integers \(c_w\bmod 2^n\).

The solenoid and the identity for multiplication by \(2^n\) are as
in [Weaver 19](https://rstation.ai/problems/collatz/papers/19/v2)
and [PR226, stationary decoder](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/STATIONARY_SOLENOID_DECODER.md).
The issue here is that fixing \(\psi\) makes the seed depend on
the entire parity count. We use an early comparison under Haar
measure to handle that dependence.

## 1. Same grade versus full fusion

Let U be Haar on \(\mathbb Z_2\), let w be its n-step parity
word and \(Q=Q_0(n)\) its number of ones. Use the arm construction
in MAXWELL §1 with seed \(X_Q\). Then
\[
                    L(P_w)=\#\{d:G_d(n)=Q\}.                       \tag{2}
\]
These arms use the seed selected by w. Each possible alternate q'
specifies \(d=Q-q'\) and has seed
\(X_{q'}=\sigma_d(X_Q)\) by uniqueness of the representative.
Agreement in the quotient is equivalent to
\[
                f_{w'}\sigma_d-f_w\in\Delta\mathbb Z
\]
as a constant affine difference, since the slopes agree and the
two ternary outputs are integral. In that case
\(f_{w'}(U_d)\in\mathbb Z_2\), giving the true parity word on
that arm by dyadic inversion. Conversely, if an arm has
\(G_d(n)=Q\), the corresponding affine difference is a constant
in \(\mathbb Z[1/6]\), integral at 2 by the true parity words and
at 3 by the seed condition. It is an integer. This proves (2)
including uniqueness at each q'. In particular, for each fixed d
the map from a word to its partner of count \(Q-d\), when that
partner exists, is injective by reversing the roles.

It follows as in MAXWELL (6) that
\[
                    \Pr\{G_d(n)=Q\}\le 4e^{-d^2/(2n)}.             \tag{3}
\]
In fact one of the two counts must deviate by at least
\(|d|/2\) from \(n/2\), and the injection bounds both tails
by the ordinary binomial ones.

## 2. Replacing the seed on the diffusive scale

For any fixed \(A<\infty\), \(|d|\le A\sqrt n\), compare the
d-arm for a **fixed** seed X with the d-arm for seed zero,
using the same U. With probability \(1-o_A(1)\) they have
equal state and count by \(t=\lfloor n/2\rfloor\), uniformly
in the fixed seed. Here is a check for the possible ternary
denominator in the displacement.

The two inputs can be written \(V,V+h\), V Haar,
\(h=h_d\in\mathbb Z[1/3]\) of denominator dividing
\(3^{|d|}\), with \(|h|\le1+3^{|d|}\). Expose
\(m=\lfloor n^{3/4}\rfloor\) low bits of V. The two counts
are \(m/2+o_{\Pr}(\sqrt n)\) and both exceed \(|d|\) with
probability tending to one by the single-arm binomial estimates.
On that event the current lifts as functions of the common
fresh tail are \(3^{q_i}v+b_i\) with **integer** \(b_i\):
the count powers have cleared the ternary denominator and
the true parity word clears the dyadic one. Their absolute
values are at most \(\exp(O_A(m))\), directly from the
affine formula at the lift \(v=0\). Normalize by taking
\(3^{\min q_i}v\) as the new Haar variable. The grade
difference is \(o_{\Pr}(\sqrt n)\), the log offsets are \(o(n)\),
and the equal-start case of
[PR212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
on the remaining \(t-m\) dates proves the comparison. The
uniform assertion follows by applying that theorem along
any countersequence with the stated deterministic bounds,
using a slowly decreasing tolerance on the normalized count
difference.

To transfer the claim to \(X_Q\), let \(B_q\) be failure by
time t in the comparison with fixed \(X_q\). Each \(B_q\)
is known given the first t bits of U since the multipliers
\(3^d\) are dyadic units. Hence
\[
       \Pr(B_q,\ Q=q)\le C n^{-1/2}\Pr(B_q)
\]
by the largest binomial point mass in the independent suffix.
Sum over \(|q-n/2|\le D\sqrt n\) at fixed D. The remaining
probability is at most \(2e^{-2D^2}\). Sending D to infinity
proves the comparison for the chosen seed.

For any fixed number of arms on the scale \(\sqrt n\), (2)
therefore has the same joint membership limits as the terminal
grade equalities for the zero seed. The latter have the full
fusion limits of MAXWELL §2. Indeed for each pair the probability
of grade equality is bounded below by its fusion probability,
and its limsup is bounded above by the mass at zero of the
limiting scaled grade difference by closed-set convergence.
These coincide by the coalescing limit. A finite union suffices.
Expanding the moments as in MAXWELL §2, with (3) for domination,
proves the asserted weak limit and positive moments.

## 3. Uniform small classes on all fibres

If \(L(P_w)<s\), the fully fused class at \(t=\lfloor n/2\rfloor\)
with seed \(X_Q\) also has size less than s. The estimate
MAXWELL (7) at time t is uniform over fixed seeds. Using
the same prefix calculation as above, for \(0<p'<3\),
\(1\le s\le\sqrt n\), \(D\ge1\),
\[
     \Pr\{L(P_w)<s\}\le
             C_{p'}(D+1)(s/\sqrt n)^{p'}+2e^{-2D^2}.
\]
Take \(D^2=1+2\log(\sqrt n/s)\). This gives a bound by
\(C_p(s/\sqrt n)^p\) for every \(0<p<p'\). Thus all the
claims in (1), including the support constant, follow exactly
as in MAXWELL §5.
