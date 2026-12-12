# Multiplicities, tripling gaps and reconstruction on dyadic fibres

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

The later sections use these estimates to recover ordinary dynamics.

* §§4–5 recover every grade through depth n from just the parities
  of the unmarked counts on one depth-\(n+O(\log n)\) zero fibre.
  The proof uses finite polynomial arithmetic.
* §§6–8 give a support-only reconstruction and sign formula,
  with its exact finite implication checked in Lean, and the
  limiting distribution of the available tripling gaps.
* §§9–10 prove a local coupling across arbitrary fibres. At depth
  \(N\ge256m^2+4m\) on **any** prescribed fibre, for all sufficiently
  large m even the unordered list of support rows of width \(4m\)
  bits, each shifted independently, recovers all m-step grades.
* §11 gives two convergence criteria using one sparse row of
  the zero fibre. The requisite bounds on those rows are open.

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

## 4. Reconstructing the ordinary signed harmonic trace

The **unmarked multiplicities** on \(n+1\) explicitly located
fibres determine all the n-step grade counts. Here unmarked means
only the integer \(L(P)\) at each point is used, without specifying
which words or grades contributed it.

Write \(M=2^n\). For \(a\in\mathbb Z\) choose the point
\(\psi_a=\pi(0,-a)\) and identify its fibre by
\[
           P_a(b)=\pi\left(\frac bM,\frac{b-a}M\right),
                      \qquad b\in\mathbb Z/M .                                  \tag{4}
\]
Changing b by M translates both coordinates by one. The \(M\)
points are distinct and exhaust the fibre. Write \(L^a_n(b)\)
for their multiplicities. If \(a_p\) is the residue of a in
\([0,3^p)\), then \(X_p=(a_p/3^p,(a_p-a)/3^p)\). Thus a
word of grade p lands at **label \(c_w+a_p\)** modulo M.
Let \(B_p(b)\) denote the number of n-words of grade p with
\(c_w=b\bmod M\). In particular \(L^0_n=\sum_p B_p\). By
the parity bijection each \(B_p\) is an indicator, and for
every integer t
\[
                        B_p(-3^p t)={\bf1}_{Q_n(t)=p},             \tag{5}
\]
where \(Q_n(t)\) is the ordinary number of odd departures in
n steps. This follows from \(2^nT^n t=3^p t+c_w\) and the
converse by dyadic inversion.

For \(0\le q<n\), the fibre \(a=3^q\) leaves all grades \(p\le q\)
in place and translates every higher grade by exactly \(3^q\).
Hence the quantities
\[
 \begin{split}
     H_q(t)&=\sum_{u=0}^{t-1}
         \left[L^{3^q}_n(-3^q u)-L^0_n(-3^q u)\right]\\
            &=\sum_{p>q} B_p(-3^q t),\qquad t\ge0                 \tag{6}
 \end{split}
\]
are computable just from the unmarked data. Indeed the
differences telescope, and \(B_p(0)=0\) for all \(p>0\)
since the zero residue has the all-even itinerary. Put
\(H_n=0\) in this construction. Recover the full grade by
\[
                  Q_n(t)=\sum_{q=1}^n q
                        \big(H_{q-1}(3t)-H_q(t)\big).              \tag{7}
\]
The difference in parentheses is exactly (5).

Consequently the collection of the same fibre parameters
\(a=0,3^0,\ldots,3^n\) at the two depths n and \(n+1\)
supplies the signed harmonic statistic of
[ONECLOCK](../pressure/ONECLOCK.md):
\[
      \frac1n\sum_{t=1}^{2^n}\frac{1-2(Q_{n+1}(t)-Q_n(t))}{t}.
                                                                    \tag{8}
\]
Formula (7) involves no test of an individual parity word.
A single zero fibre also controls an unmarked transport along
powers of three. Define \(F(k)=k+Q_n(3^kt)\), where for negative
k the argument is evaluated modulo \(2^n\) by the inverse of
three. Then
\[
                 \#\{k\in\mathbb Z:F(k)=j\}=L_n^0(-3^j t).
\]
Indeed substitute \(k=j-p\) in (5) and sum over p. For the
number of particles passing an index write
\(R(t)=\sum_{q=0}^{n-1}H_q(t)\). The same calculation gives
\(R(3t)-R(t)=1-L^0_n(-t)\), after including the grade-zero
term. These formulas alone do not assign each output particle
to its source. In particular the uniform distributional
estimates above do not control the weighted sign in (8).

## 5. One unmarked fibre suffices, even modulo two

In fact **one** deeper zero fibre recovers *all* the earlier grades.
Choose \(n\ge1,\ k\ge4\) such that
\[
                n+1\le 2^{k-2}-k+2.                              \tag{9}
\]
For example \(k=\max(5,3+\lceil\log_2 n\rceil)\) works.
From \(L_{n+k}^0\bmod 2\) alone one can reconstruct every
\(Q_j(t)\), \(0\le j\le n\), at every integer t. Only the rows
labelled \(3^i\bmod 2^k\) are needed, and one can select \(n+1\)
of these rows in advance. The other inputs to the algorithm are
the ordinary **k-bit** numerators, a table with \(O(n)\) entries
for the displayed choice of k. The theorem uses parity of each
multiplicity, not just the support indicator.

### Rank on one orbit

Let \(U_k=\langle 3\rangle\) inside the units modulo \(2^k\).
It has \(D_k=2^{k-2}\) elements for \(k\ge3\), and for
\(k\ge4\) the multiplier \(3^{D_k/2}\) interchanges the lifts
of each element of \(U_{k-1}\). This follows by squaring the
congruence \(3^{2^s}=1+2^{s+2}\pmod{2^{s+3}}\), starting at
\(s=1\). Use the vector
\[
 v_k(b)=L^0_k(b)\bmod 2,\quad b\in U_k,\qquad
 (Sv)(b)=v(3^{-1}b),\quad N=I+S
\]
over \(\mathbb F_2\). Since \(N^{D_k}=I+S^{D_k}=0\), there is
a least \(r_k\ge0\) with \(N^{r_k}v_k=0\). We claim
\[
                         r_k=D_k-k+2,\qquad k\ge4.                \tag{10}
\]
At k four the vector in orbit order \(1,3,9,11\) is \(0,1,0,1\)
by the recursion \(c_{u0}=c_u,\ c_{u1}=3c_u+2^{|u|}\), so
\(r_4=2\). For \(k\ge5\), summing the two lifts forgets the
highest bit of the label. The same recursion gives
\[
        N^{D_k/2}v_k=(I+S^{D_k/2})v_k
                               =\operatorname{lift}(N v_{k-1}).
\]
Here lift means pullback from \(U_{k-1}\), injective and
intertwining S. Thus if \(r_{k-1}>1\) then
\(r_k=D_k/2+r_{k-1}-1\), proving (10). In particular
\(v_k,Sv_k,\dots,S^n v_k\) are independent whenever (9)
holds. Indeed the N powers through \(N^n\) are independent
by applying \(N^{r_k-1-j}\) to a relation with lowest nonzero
coefficient at index j. Replacing N by \(S=I+N\) is a
triangular change of vectors with all diagonal entries one.

### Deconvolution

Keep \(M=2^n\) and work in the finite ring
\[
        \mathcal R=\mathbb F_2[X]/(X^M-1)
                       =\mathbb F_2[X]/((X+1)^M).
\]
Package the unknown grade indicators of §4 as
\(\mathcal B_p(X)=\sum_{c=0}^{M-1}B_p(c)X^c\) in this ring.
For \(b\in U_k\), taken in \([0,2^k)\), form the given row
and the known coefficients
\[
 \begin{split}
    A_b(X)&=\sum_{c=0}^{M-1} L^0_{n+k}(b+2^k c)X^c,\\
    J_{bp}(X)&=\sum_{\substack{|u|=k\\3^p c_u\equiv b\bmod 2^k}}
                                      X^{(3^p c_u-b)/2^k}.
 \end{split}
\]
Concatenating chronological prefix u and suffix w of grade p
gives \(c_{uw}=3^p c_u+2^k c_w\). Consequently
\[
                       A_b=\sum_{p=0}^n J_{bp}\mathcal B_p.        \tag{11}
\]
At \(X=1\), column p is \(S^p v_k\). Thus \(J(1)\) has an
invertible square minor of size \(n+1\). Take those same rows in
(11). The determinant has value one at \(X=1\), so is a unit in
\(\mathcal R\) since the ideal \((X+1)\) is nilpotent. This
proves unique recovery of the polynomials. Each grade layer
has only zero or one in each position, so there is no loss in
lifting the coefficients back to integers.

Use (5) to recover \(Q_n\). For \(j<n\) use
\[
          Q_j(t)=\min\big(Q_{j+1}(t),Q_{j+1}(t+2^j)\big).
\]
The inputs have the same first j bits of their parity word and
their j-step outputs differ by the odd number \(3^{Q_j(t)}\).
This proves the reconstruction. In particular applying it with
\(n+1\) in place of n suffices for the exact sign test (8).

The result identifies a specific feature of the dyadic point labels
that contains the entire ordinary trace. A bound on (8) still needs
information about how the odd multiplicities are distributed across
those labels. Formula (1) by itself is a statistic of the unordered
list of multiplicities.

The standard-library check
`python3 iris/solenoid_check.py --max-n 12` builds the parity table,
performs the cyclic elimination, and compares every recovered grade
at every earlier date with direct iteration through depth 12.

The prefix table also lets us trace the **same depth** \(N=n+k\)
from the one fibre at N. From each k-word u of grade r recover its
input residue \(a=-3^{-r}c_u\bmod 2^k\) and
\(y_a=(3^r a+c_u)/2^k\). This fills a table of pairs \((r_a,y_a)\)
with each index occurring once. For \(t=a+2^ks\),
\[
                Q_N(t)=r_a+Q_n(y_a+3^{r_a}s).
\]
Use the same formula with n replaced by any smaller nonnegative
integer for earlier grades through date k. Thus the final bit
at date \(N-1\) is given by a difference of two recovered
grades after a single table lookup.

## 6. A support-only reconstruction by local patterns

Write \(A_k=\{b\bmod 2^k:L_k^0(b)>0\}\). We now use **only**
membership in \(A_{k+n}\), with no multiplicities and no table of
prefix words. This version uses a longer prefix. Let \(k\to\infty\)
and \(1\le n=o(\sqrt k)\), allowing n to be fixed. An anchor is
a point \(b\in A_k\) with two properties.

* For every integer d with \(0<|d|\le n\), \(3^d b\notin A_k\).
* All length-k numerators congruent to b are the **same integer**.

Then all but \(o(|A_k|)\) members of \(A_k\) are anchors. They
also carry \(1-o(1)\) of the mass of \(L_k^0\).

For each anchor b, the row \(z=b\bmod 2^k\) of \(A_{k+n}\)
contains exactly one point z. At every \(0\le p\le n\) the
following identity holds **simultaneously** for all integers t:
\[
       \boxed{\displaystyle
       {\bf1}_{Q_n(t)=p}
         = {\bf1}_{A_{k+n}}\big(3^p(z-2^k t)\big).}               \tag{12}
\]
In particular the entire ordinary parity word up to n is available
from the shapes of these subsets of the root fibre. One can use
any b passing the following two finite tests on \(A_{k+n}\) alone.
First locate \(A_k\) by
\[
                 b\in A_k\quad\Longleftrightarrow\quad
                              2^n b\in A_{k+n}.                    \tag{13}
\]
Then check the first property, and require the low row b of
\(A_{k+n}\) to be a singleton. These two tests suffice for (12)
even if distinct integer lifts coincide modulo \(2^{k+n}\).

To see this, (13) follows because the 2-adic order of a nonzero
numerator is the position of its first one, starting at zero.
For a label with low row \(3^p b\), split the contributing word
into a k-prefix u and n-suffix w of grade q. Then
\(c_u=3^{p-q}b\bmod 2^k\). The first anchor property requires
\(q=p\). In row b this forces the suffix all even, so z is
exactly the common prefix numerator modulo \(2^{k+n}\).
In row \(3^p b\) the support consists of the residues
\(3^p z+2^k c_w\) as w runs over the suffixes of grade p. Now
use (5). In (12) one can recover the labels
\({\bf1}_{Q_n(t)=p}\) by testing the \(n+1\) successive tripling
iterates of a single point. Their sum is always one.

### Proof of the abundance of anchors

For the second property use the seed zero in MAXWELL §1. For a
uniform k-word its **exact integer** numerator multiplicity is
the fully fused class size, since \(\sigma_d(v)=3^d v\) and
full fusion is equivalent to equality of the two numerators
with the appropriate grade difference. Hence the number of
distinct integer numerators is \(2^k\) times the expectation
of the reciprocal of this class size. By MAXWELL §§2–5,
including the uniform negative-moment bound at that fixed seed,
this is asymptotic to \(2^{k+1}/\sqrt{\pi k}\). The same
asymptotic for \(|A_k|\) follows from (1). Their difference
bounds the number of failures of the second property.

We next control short gaps under tripling. Let U be dyadic Haar
and set \(F(a)=a+Q_k(3^a U)\), \(Q=F(0)\). If b is the numerator
label of the k-word of U, the transport identity after (8) gives
\[
 \begin{split}
 2^{-k}\sum_{b\in A_k} L_k^0(b)
       \sum_{0<|d|\le n}L_k^0(3^d b)
  &=\sum_{a\in\mathbb Z}\Pr(0<|F(a)-Q|\le n)\\
  &=o(\sqrt k).                                                    \tag{14}
 \end{split}
\]
In detail, if \(a/\sqrt k\) remains bounded, the summand tends
uniformly to zero. Along any subsequence with a limiting ratio,
the rescaled grade difference converges to a difference of two
coalescing Brownian motions. Its mass at zero is already
attained in the limit by true fusion, a subset of exact grade
equality. Use \(n=o(\sqrt k)\) and first bound the small
neighborhood probability by closed-set convergence, then let
the neighborhood shrink to zero. For \(|a|\ge2n\) the summand
is at most \(4\exp(-a^2/(8k))\) by the binomial tails on the
two arms. This proves (14) by truncation.

Fix \(\eta>0\) and call a label large if its multiplicity is
at least \(\eta\sqrt k\). Each ordered close pair of large labels,
including a short return to the **same** label, costs at least
\(\eta^2 k\) in the unnormalized sum on the left of (14).
There are thus \(o(|A_k|)\) such pairs. Among the large labels
with no large neighbor, a small label can be responsible for
at most two failures of isolation. Indeed on either side of
the small label's tripling orbit, two distinct large labels at
distances at most n would be neighbors of one another. This
argument works also on finite cyclic orbits. Finally under a
uniform label of \(A_k\) the normalized multiplicity tends to
the Rayleigh density \(2x e^{-x^2}\), by (1) or weighting the
Maxwell law by reciprocal multiplicity. The upper limiting
fraction of small labels goes to zero as \(\eta\downarrow0\).
This proves the claimed abundance. Passing from counting labels
to counting words uses Cauchy–Schwarz and (1) at \(p=2\).

The high-depth patterns in (12) are a way to read a trace from
unmarked support. Even a typical anchor contains the complete
arithmetic test, and typicality of the anchor by itself gives
no independence of the successive membership tests in (12).

## 7. Exact two-sided gap law in the support

There is a sharper version. Write \(E(x)=\operatorname{erfc}(x)\)
for \(x\ge0\). Given b uniformly chosen from \(A_k\), for fixed
\(r,s\ge0\) the probability that
\[
       3^j b\notin A_k\qquad
       (-r\sqrt k\le j\le s\sqrt k,\ j\in\mathbb Z\setminus\{0\})
\]
has limit
\[
       \boxed{\quad E(r)e^{-s^2}+E(s)e^{-r^2}-E(r+s).\quad}        \tag{15}
\]
This is strictly positive since \(E(r+s)\le E(r)e^{-s^2}\),
by translating the defining integral. In particular (12) holds
at an explicit positive limiting fraction
\(2E(r)e^{-r^2}-E(2r)\) of anchors among all occupied labels,
in the sense of the two anchor conditions, if \(n/\sqrt k\to r\).
The lift exceptions still have relative frequency \(o(1)\).
Thus for every fixed \(\epsilon>0\) a single zero-fibre support
at depth \(n+\lceil\epsilon n^2\rceil\) contains such complete
copies for all sufficiently large n. This argument gives no
effective threshold.

### From finite samples to the whole support

Use the same Haar U and F as in §6. The occupied process
\[
      \Xi_k=\left\{\frac{j-k/2}{\sqrt k}:
        -3^j U\bmod 2^k\in A_k,\quad j\in\mathbb Z\right\}
           =\left\{\frac{F(a)-k/2}{\sqrt k}:a\in\mathbb Z\right\}
\]
is stationary under mesh translations, since tripling U
preserves Haar measure. Its expected point count in any fixed
interval J tends to \(\lambda |J|\), \(\lambda=2/\sqrt\pi\),
by (1). For any fixed finite sample of starting points \(x_i\)
use \(a_i=\lfloor x_i\sqrt k\rfloor\) in F. The sample of
rescaled endpoints converges to the time-one endpoints of
coalescing Brownian motions of variance rate \(1/4\) started
at the \(x_i\), by PR212 as above. This includes convergence
of coincidences, so the expected number of **distinct** sample
points in J converges also. Fixed interval boundaries have zero
probability under each Brownian marginal.

Choose a grid \(x_i=ih+\theta\), h positive,
\(\theta\) uniform on \([0,h)\) independently, initially with
\(|i|\le R\). Integrate the finite-sample convergence over
\(\theta\). As R tends to infinity, the limiting expected count
in J tends to
\[
                   |J|\frac{1-E(h)}h .
\]
Indeed the endpoints are ordered. Count a point only if its
endpoint differs from that of the preceding starting point.
The leftmost endpoint contributes a probability tending to
zero as R tends to infinity. Summing the remaining probabilities
and integrating over \(\theta\) gives \(1/h\) times the
integral over all starting positions x of the probability that
the motion from x ends in J and has not joined the one from
\(x-h\). By translation invariance and Fubini this integral
is \(|J|(1-E(h))\), by reflection. Consistency for the pair
holds even in a larger sample, since the motions are independent
Brownian motions until meeting, then identical.

As \(h\downarrow0\), this expected count approaches
\(\lambda|J|\). The sample is a subset of \(\Xi_k\), so the
probability that an unsampled endpoint in J alters any void
test is at most the difference of the expected counts there.
Here an unsampled endpoint means a point missed by the sample.
Consequently void probabilities for a fixed finite union of
bounded intervals can be computed by the three successive limits
of these samples, first k, then R, then \(h\downarrow0\).

### The two void formulas

For the dense sample limit, the probability that the endpoints
avoid \((x_1,x_2)\), or both \((x_1,x_2)\) and \((x_3,x_4)\)
with \(x_1<x_2<x_3<x_4\), is respectively
\[
          E_{12},\qquad
          E_{12}E_{34}-E_{13}E_{24}+E_{14}E_{23},
               \qquad E_{ij}=E(x_j-x_i).                          \tag{16}
\]
Here is a derivation of the duality used in this formula. In
the lattice approximation place independent fair left/right
arrows on the vertices \((i,j)\) with \(i+j\) even, pointing
up by one time step and to \(i\pm1\). Forward paths coalesce.
From a gap y at the next time level, trace a dual path down by
one step to \(y-\xi\), where \(\xi=\pm1\) is the arrow at y at
the previous level. The points whose forward image lies to the
left of the gap are exactly the points to the left of this
predecessor gap. The dual paths themselves are coalescing
simple walks, since different gaps use independent arrows.
Reading membership in the intervals backwards therefore gives
the probability that no *starting* sample point lies between
the corresponding pairs of dual endpoints.

For finite point sets this identity passes to the coalescing
Brownian limit. More explicitly, use N steps of size
\(1/(2\sqrt N)\), rounding to the respective point or gap
lattices. Independent walks until first meeting converge by the
invariance principle, including their first meeting time
truncated at one. The lattice paths cannot cross without
meeting, and the independent Brownian difference crosses
immediately after hitting zero. There are almost surely no
simultaneous first meetings, by the polarity of a point for
two-dimensional nondegenerate Brownian motion, and no first
meeting exactly at the terminal time by reflection. Continuing
by merging a pair and using the independent future increments
gives the finite system by induction. Comparisons with the
fixed sample or gap boundaries pass to the limit by continuity
of individual marginals. Now let R grow and h decrease. A
positive-length dual interval must eventually contain a grid
point. A zero-length one is empty. The desired probability is
therefore that the dual paths from each designated pair have
coalesced by time one.

For a single pair this is reflection. For two pairs replace
each argument in the second formula of (16) by
\((x_j-x_i)/\sqrt t\), where t is the remaining time. The
result solves the backward expectation equation
\(\partial_t f=\frac18\sum_{i=1}^4\partial_{x_i}^2 f\)
before any meeting, since each product uses disjoint pairs
and each factor solves its pair equation. On the boundary
\(x_1=x_2\) it reduces to the meeting probability for 3,4,
and similarly on \(x_3=x_4\). On \(x_2=x_3\) it reduces to
the one for 1,4, since then every path between these two must
join them for both designated meetings to occur. At zero
remaining time it vanishes for distinct starts. Stopping the
bounded time-reversed heat solution at the first meeting or
just before the terminal date, then taking the limit, proves
(16).

### Conditioning on an occupied point

Assume \(r,s>0\). Look for a point in \([0,u]\) with no
neighbors within r on the left or s on the right, for small
\(0<u<\min(r,s)\). There is at most one such point. By mesh
stationarity its expected number equals
\[
     (\lfloor u\sqrt k\rfloor+O(1))\,\frac{|A_k|}{2^k}
                  \times\text{the probability in (15) at depth k}.
\]
This event requires no points in \((u-r,0)\cup(u,s)\), and
follows if the inner interval contains a unique point and
\((-r,0)\cup(u,s+u)\) is empty. Choices of open or closed
outer ends cost \(O(k^{-1/2})\) by stationarity. Replacing
uniqueness by nonemptiness for the lower bound has limiting
error at most
\(\lambda u-(1-E(u))=O(u^3)\), by the expected count and the
single void formula. For outer intervals \((-a,0)\cup(u,b)\)
the probability of the two voids and a nonempty inner interval
has limit
\[
    E(a)E(b-u)-E(a+u)E(b)+E(a+b)E(u)-E(a+b).
\]
At \(u=0\) this is identically zero for all positive a,b. Its
derivative with a,b fixed at r,s is \(\lambda\) times (15),
and the same derivative results under either \(O(u)\) adjustment
of the outside boundaries. Divide by \(\lambda u\) and let
\(u\downarrow0\) to obtain (15). Zero values of r or s follow
by squeezing, since the chance of a neighbor on either side
within \(\eta\) tends to zero as \(\eta\downarrow0\) by the
already proved symmetric formula. The same continuity argument
allows converging scaled cutoffs in place of fixed cutoffs.

## 8. A linear statistic of the single unmarked support

For a point z passing the two tests of §6 at suffix length
\(n+1\), put \(N=k+n+1\) and
\[
        D_z(t)=\sum_{p=0}^{n+1}p\,
            {\bf1}_{A_N}\big(3^p(z-2^k t)\big).
\]
Then
\[
   \boxed{\displaystyle
    D_z(t+2^n)-D_z(t)=(-1)^{T^n t},\qquad
    L_n=\frac1n\sum_{t=1}^{2^n}\frac{D_z(t+2^n)-D_z(t)}{t},}        \tag{17}
\]
where \(L_n\) on the right is the signed statistic (8) of
ONECLOCK. Indeed (12) gives \(D_z(t)=Q_{n+1}(t)\) and the two
inputs have the same first n bits and opposite next bits.
The row index in the second scan differs by half of the period
\(2^N\), independent of p. For a fixed z this is a linear
statistic with explicit coefficients. Passing from (17) to a
nonnegative limsup is open.

[Anchor.lean](Anchor.lean) checks (13), (12), and the pointwise
sign equality in (17) with Lean and Mathlib v4.36.0. In its tests
the short-gap condition is written without negative powers. For
all \(p,q\le n\) and \(a\in A_k\), the congruence
\(3^q a=3^p z\bmod 2^k\) must imply \(q=p\) and
\(a=z\bmod 2^k\). This is equivalent by invertibility of three.
The Lean result assumes the finite tests on z, with no analytic
hypotheses. The limit law guaranteeing an abundance of choices
for z is a written argument.

## 9. Coupling the whole local pattern across prescribed fibres

The gap law (15) actually holds from a uniform occupied P of
**any prescribed fibre** \(\psi\), with \(3^jP\) now tested
in the fibre \(3^j\psi\). The sequence of prescribed fibres
may be arbitrary. Here is a stronger statement.

Write \(L_k^\xi\) for the multiplicity function on
\(\mathcal B_k(\xi)\). Sample the **same uniform k-word w**
on the fibres \(\psi\) and zero, and denote the resulting points
by \(P^\psi,P^0\). For \(\xi=\psi,0\) put
\[
       M_j^\xi=L_k^{3^j\xi}(3^j P^\xi),\qquad j\in\mathbb Z.
\]
At each fixed \(A>0\),
\[
 \begin{split}
 \mathbb E\sum_{|j|\le A\sqrt k}
        |{\bf1}_{M_j^\psi>0}-{\bf1}_{M_j^0>0}|&\longrightarrow0,\\
 \frac1{\sqrt k}\mathbb E\sum_{|j|\le A\sqrt k}|M_j^\psi-M_j^0|
                                      &\longrightarrow0.          \tag{18}
 \end{split}
\]
In particular the **exact support patterns** agree with
probability tending to one. There is also a coupling with
agreement probability tending to one when both initial points
are sampled **uniformly on the occupied sets**.

### Counting all the arms

Use \(U\) dyadic Haar, w its word, \(Q=Q_k(U)\), and
\(X=X_Q\) the selected seed on \(\psi\). As in MAXWELL §1 put
\(U_d=\sigma_d(U)\). Define
\[
           J^\psi(d)=d+Q_k(U_d)-Q .
\]
Then
\[
                 M_j^\psi=\#\{d:J^\psi(d)=j\}.                    \tag{19}
\]
Indeed for arm word v of grade p, \(d+p=Q+j\) implies that
\(\sigma_d(X)\) is the representative of \(3^{-p}3^j\psi\).
The affine difference \(f_v\sigma_d-3^j f_w\) has zero slope
and constant in \(\mathbb Z[1/6]\). Evaluation on U shows this
constant is integral at two, hence in \(\mathbb Z[1/3]\).
This gives the required quotient equality. Conversely a word v
at \(3^jP^\psi\) of grade p specifies \(d=Q+j-p\). Now the
quotient equality puts the same constant in \(\mathbb Z[1/3]\),
so evaluating at U shows \(f_v(U_d)\) is dyadically integral.
It follows v is the true arm word.

There is a uniform bound
\[
             \mathbb E\big[(M^\psi_{J^\psi(d)})^{-2}\big]
                                  \ll 1/k                         \tag{20}
\]
for **every** d. Indeed, every arm fully fused with arm d by
\(t=\lfloor k/2\rfloor\) contributes to that multiplicity in (19).
For fixed seed \(X_q\), the fused class around d at t has the
distribution of the central class for seed \(\sigma_d(X_q)\)
and Haar input \(\sigma_d(U)\). This is because reindexing by d
composes the affine maps according to the unique representatives.
The estimate MAXWELL (7) is uniform in that new seed, with
no restriction on d. The class at t is a prefix event for the
first t digits of U. Transfer it to the selected seed exactly
as in §3, choosing a final small-class exponent strictly between
two and three. This gives (20).

### Gaussian tails with a selected seed

Uniformly in d, the selected arm satisfies
\[
        \Pr\{|Q_k(U_d)-k/2|>u\sqrt k\}\le C e^{-c u^2}
                       \qquad (u\ge1).                            \tag{21}
\]
Indeed restrict to \(|Q-k/2|\le u\sqrt k\), with a binomial
tail error. Partition the k dates using successive remaining
lengths \(m_i=\lfloor k2^{-i}\rfloor\), starting at \(m_0=k\).
For fixed \(X_q\) the count on block i of length
\(m_i-m_{i+1}\) is binomial by Haar invariance, and the event
that its centered deviation exceeds \(c_0 u\sqrt k\,2^{-i/4}\)
is known by the first \(k-m_{i+1}\) digits of U. Its probability
is at most \(2\exp(-c_1u^2 2^{i/2})\), since the length is at
most \(k2^{-i}\). Requiring \(Q=q\) costs a factor
\(C/\sqrt{m_{i+1}+1}\) by the unseen binomial tail's largest
point mass. Summing over the retained q values introduces a
combined factor at most \(Cu2^{i/2}\). Take
\(c_0=(\sum_{i\ge0}2^{-i/4})^{-1}\) and sum over the
nonempty blocks to obtain (21).

### Missing a whole point

For each fixed B and \(|d|\le B\sqrt k\), the comparison in
§2 gives
\[
                   \Pr(J^\psi(d)\ne J^0(d))=o_B(1)
\]
uniformly. By (21) and the tail for Q, for
\(|d|>(2A+4)\sqrt k\) we have
\[
                  \Pr(|J^\psi(d)|\le A\sqrt k)\ll e^{-c d^2/k}.
\]
These estimates summed over d prove the second part of (18)
by (19), counting only discordant arms whose index on one
of the two fibres lies in the desired window.

If a point j in the window is occupied only on the \(\psi\)
side, **every** arm arriving at j is discordant. Thus the count
of such points is at most
\[
       \sum_d
          \frac{{\bf1}_{|J^\psi(d)|\le A\sqrt k}
                {\bf1}_{J^\psi(d)\ne J^0(d)}}{M^\psi_{J^\psi(d)}} .
\]
Apply Cauchy–Schwarz in expectation on each summand, using (20).
The sum of the terms at \(|d|\le B\sqrt k\) is \(o_B(1)\) for
fixed B. The remainder is bounded by a Gaussian tail tending to
zero as B tends to infinity. Interchanging the two fibres proves
the first part of (18).

Finally weighting the word law by \(1/M_0^\xi\) and normalizing
makes the occupied label uniform on fibre \(\xi\).
The two weights \(\sqrt k/M_0^\xi\) are uniformly integrable
by §3 and their difference tends to zero in probability by (18)
and the positive Maxwell limit. Their expectations tend to the
same nonzero constant by (1). The normalized laws on words
therefore differ by \(o(1)\) in total variation. Couple them
by using the common mass on identical words, then use uniform
integrability again to transfer agreement of the support pattern.
This gives the claimed uniform-label coupling and proves (15)
on every prescribed fibre.

## 10. A single arbitrary fibre, with unordered and independently shifted rows

There is a reconstruction that needs no choice of an anchor and
no prescribed phase. Set
\[
                 n=4m,\qquad k\ge16n^2,\qquad N=k+n .
\]
Let \(\psi\) be **arbitrary**, and partition \(\mathcal A_N(\psi)\)
into rows by \(Y\mapsto 2^n Y\). A row is a subset of a torsor
for \(\mathbb Z/2^n\), with the coordinate identified by diagonal
translation by \(1/2^n\). Retain its shape up to cyclic translation.
Forget the row indices, the phase, and all multiplicities at the
points, keeping just the **multiset of the nonempty row shapes**.

For all sufficiently large m, uniformly over k and \(\psi\), these
data recover every \(Q_m(t)\), and hence all earlier grades and
signs. The recovery consists of modular counts, choosing the most
frequent shape passing a test, and a triangular recurrence. It
does not use any shorter support, matching of rows, or prefix-word
table.

### Rows from a single grade

Write
\[
     D_p=\{c_w\bmod 2^n:|w|=n,\ \#1(w)=p\},
         \qquad d_p=|D_p|=\binom np .
\]
For each p let the prefix fibre be \(\xi_p=3^{-p}\psi\). Each
prefix word u of length k and grade q has an actual lifted endpoint
\[
         \widehat P=f_u(X_{q+p}),\qquad
         X_{q+p}\in D\ \text{representing }3^{-(q+p)}\psi .
\]
Its projection P belongs to \(\mathcal A_k(\xi_p)\). Appending
all suffixes of grade p contributes a translate of \(D_p\) to the
row \(R=3^pP\). In fact their endpoints are the projections of
\((3^p\widehat P+\Delta c_w)/2^n\), where \(\Delta c_w\) denotes
the diagonal pair. Any two choices of origin in this row differ
by a cyclic translation. Every row is the union of precisely
such contributions, allowing overlaps.

Put \(H=2^{k+1}/\sqrt{\pi k}\). In each prefix fibre the number
of occupied P is \((1+o(1))H\), and the number of distinct
**actual lifts** is also \((1+o(1))H\), uniformly. To check the
second assertion, the multiplicity of an actual lift at a uniform
word is exactly the fully fused class for the selected seed,
as in (2) with zero constant affine difference required.
In fact if another word has the same actual lift, its grade
determines the other seed and gives an affine difference of
slope zero, hence identically zero, proving full fusion.
The converse follows by the same affine identity. The comparison
of §2 applies to the fully fused indicators themselves, since
the two d-arms being compared have equal grade and state by
half-time on success. The tail (3) applies by inclusion.
For the negative moments the prefix argument of §3 applies
unchanged, since fusion at half-time suffices for full fusion
at k. Thus the reciprocal expectation for the actual lift has
the same asymptotic as for its projection. Counting distinct
lifts by this reciprocal expectation proves the assertion.

Call a prefix point good at p if it has just one actual lift and
if every \(3^jP\) with \(0<|j|\le n\) is unoccupied in its
corresponding fibre \(3^j\xi_p\) at depth k. Its row consists
exactly of a translate of \(D_p\). Indeed any contribution of
another grade l would require the occupied prefix point
\(3^{p-l}P\) in \(\xi_l\). Different good points, across all
p, have different rows. By §§7 and 9 and the negligible lift
exceptions, there are at least \((g-o(1))H\) good points at
each p, where
\[
               g=2E(1/4)e^{-1/16}-E(1/2)>3/4 .
\]
Here \(n\le\sqrt k/4\). For the strict inequality put
\(\lambda=2/\sqrt\pi<4/3\) and use
\(E(1/4)\ge1-\lambda/4,\ e^{-1/16}\ge15/16\),
\(E(1/2)\le1-3\lambda/8\). The total number of actual lifts
at p belonging to nongood points is at most
\((1-g+o(1))H\), by subtracting the good points from the
actual lift count. All errors here are uniform in p.

### Identifying a most frequent shape

Only \(1\le p\le m\) are needed, and we set \(D_0=\{0\}\)
directly. For each such p, retain the rows of size \(d_p\) whose
histogram modulo four matches that of \(D_p\) up to translation.
The latter histogram is available without the word table. For
first two bits \(00,01,10,11\), in that order, the residues and
counts are
\[
 \begin{array}{c|c|c}
   &\text{residue modulo four}&\text{count}\\ \hline
 00&0&\binom{n-2}p\\
 01&2&\binom{n-2}{p-1}\\
 10&3^{p-1}&\binom{n-2}{p-1}\\
 11&3^{p-1}+2&\binom{n-2}{p-2}
 \end{array}
\]
with impossible binomials zero. These four residues are distinct.
Among good rows of size \(d_p\), the only other possible grade
is \(n-p\), and its histogram fails this test. The unique largest
entry at 00 for p would have to move to 11 for \(n-p\), and the
10 entry would then move to 01 by parity and its count. Hence a
translation a would have to satisfy
\[
              a\equiv3^{n-p-1}+2,\qquad
              a+3^{p-1}\equiv2\pmod4 .
\]
This is impossible since n is even.

The good rows of grade p all pass. The total number of other
passing rows is at most
\[
                 2(1-g+o(1))H\,\frac{\sum_{q=0}^p d_q}{d_p}
                     \le (3(1-g)+o(1))H .
\]
Indeed any row of size \(d_p\) can involve only grades q with
\(d_q\le d_p\), so \(q\le p\) or \(q\ge n-p\). For a nongood
row all its prefix lifts are nongood. Sum their contributions
to row sizes, counting overlaps as often as needed for the upper
bound, and divide by \(d_p\). The geometric estimate uses
\(d_{q-1}/d_q=q/(n-q+1)\le1/3\) for \(q\le p\).
As \(g>3(1-g)\), a strict majority of the passing rows have the
shape of \(D_p\). This recovers each required shape, uniformly
in p, for all sufficiently large m.

### Removing translations and the excess suffix

The sum of the elements of \(D_p\) modulo \(2^n\) is known
directly:
\[
 S_p=\sum_{i=0}^{n-1}2^i
          \sum_{j=0}^{p-1}3^j
              \binom{n-i-1}j\binom{i}{p-1-j}\pmod{2^n}.
\]
This counts the terms of the numerator with a one at i and j
later ones. If a representative of the most frequent shape is
\(D_p+a\), its sum minus \(S_p\) determines \(d_p a\bmod2^n\).
Consequently it determines a modulo \(2^{n-v_2(d_p)}\).
Here \(v_2(d_p)\le\lfloor\log_2 n\rfloor\) by the factorial
valuation formula, since each summand at a power of two in
the difference of three floor functions is at most one.
In particular a is known modulo \(2^m\).

Translate back and retain the histogram \(V_p(c)\) of \(D_p\)
modulo \(2^m\). Write \(B_{m,q}\) for the grade indicator in
§4 at depth m. Splitting after the first m bits gives
\[
          V_p(c)=\sum_{r=0}^p
                    \binom{n-m}r B_{m,p-r}(3^{-r}c).
\]
The r zero term is the desired \(B_{m,p}(c)\). Solve in increasing
order from p zero through m, and apply (5). This proves the
reconstruction from the claimed unordered data. Even though the
phase and row indices can be lost, the resulting most frequent
shapes retain the full short ordinary dynamics.

Two details of this extraction can be checked separately.

* If an adversary inserts, removes or replaces at most \(\epsilon H\)
  row shapes, the conclusion survives for every fixed
  \(\epsilon<(4g-3)/2\). For each p the difference between the true
  and all other passing counts starts at least
  \((4g-3-o(1))H\), and one edit changes it by at most two.
* The standard-library checker from §5 also tests the histogram
  filter, translation removal and triangular recurrence at
  \(1\le m\le5\), using independently shifted true and mirrored
  shapes generated from the numerator definition. These tests
  concern the finite extraction after the majority argument.

## 11. One positive statistic on one row

There is a direct way to use the supercentral-grade criterion
of [RAY](../noether/RAY.md) without the full extraction in §10.
Fix \(k=16n^2\), \(N=k+n\), and take **any** z passing the two
support tests of §6 on the depth-N zero fibre. Such choices exist
for all sufficiently large n by §7. Write
\[
         W_n(p)=\sum_{t=1}^{2^n}
             \frac{{\bf1}_{A_N}(3^p(z-2^k t))}{t} .
\]
All these points lie in the one row \(3^p z\bmod 2^k\).
Formula (12) gives the exact equality \(W_n(p)=M_n(p)\)
in the notation of RAY, independently of the choice of z.
Consequently, using the written inputs of that note,
\[
 \begin{split}
   \text{all positive starts reach one}
       &\iff \liminf_n W_n(\lceil 4n/7\rceil)=0,\\
   \text{all positive starts are bounded}
       &\iff \liminf_n W_n(\lceil n\log_3 2\rceil)=0 .
 \end{split}
\]
The entire row contains only \(\binom np\) occupied entries
out of \(2^n\), an exponentially small fraction at either p.
That gives no bound on the required one-sided harmonic sum
near its prescribed origin. The limit tests remain unresolved.

The obstruction is specifically a correlation with the selected
origin. For \(a\bmod 2^n\), replace t by \(t+a\) **only in the
indicator** defining \(W_n(p)\), and write \(W_n(p;a)\) for the
result. Then
\[
       \frac1{2^n}\sum_{a\bmod2^n} W_n(p;a)
             =\frac{\binom np}{2^n}\sum_{t=1}^{2^n}\frac1t .
\]
Indeed a scans the whole row once at each t. At either supercentral
grade the right side is exponentially small by a binomial tail
bound. Thus if the corresponding convergence assertion fails,
the positive lower limit in RAY forces the origin picked out
by **every** passing z to lie in an exponentially small exceptional
fraction of its row at all sufficiently large n. Controlling
the dependence between this origin, selected by the singleton
row at z, and the row at \(3^p z\) would suffice.
