# Exponential moduli for every fixed jet order

**PROPOSED written extension.** Use the notation and fixed-weight
numerator \(C_w(2+X,3+Y)\) of the joint-coefficient manuscript
[MIXING](../jets/MIXING.md). The modulus range there can be enlarged to
\[
                      1<d\le e^{cN},\qquad (d,6)=1.
\]
The order \(r\), bias interval \([\eta,1-\eta]\) and target accuracy
\(N^{-A}\) are fixed, and \(c>0\) can depend on all three.
One can impose the same bounded-end or primitive restrictions.
This extends the scalar proof in [EXPONENTIAL](../jets/EXPONENTIAL.md)
using the binary and ternary divisibility lattices of the full jet.
All valuation tests below concern integer vectors before reduction.
No division by two or three in a ring of characteristic two or three
is involved.

## Setup

Write \(U,V\) also for the commuting integer matrices acting on the
dual, \(U=2I+X^*\), \(V=3I+Y^*\) in the monomial basis ordered by
nondecreasing total degree. The nilpotent parts have index at most
\(r+1\). Put \(J=(r+1)(r+2)/2,\ b=3r+2\). As in the joint proof,
\(z_i=V^b(U-I)U^{r-b}y_i\) are nonzero centered vectors and
\[
         U^b z_{i+1}=V^{l_i}z_i+d w_i,\qquad w_i\in\mathbb Z^J,     \tag{1}
\]
where the independent labels are binomial \(\operatorname{Bin}(b,\theta)\)
in the reference walk. The possible wrap vectors form a fixed finite
set. Declare a site hot if \(\|z_i\|_\infty\ge\delta d\).
Take \(\delta>0\) sufficiently small for the cold-cold wrap to vanish
and for every one-step rational matrix \(U^{-b}V^l,V^{-l}U^b\)
to send a cold vector inside the open centered cube.
The charged row and column bounds of MIXING hold at this smaller
threshold with a positive constant depending only on \(r,\eta\).
The absolute weights along edges are \(p_l f_l(y)\) with
\(p_l=\Pr(l_i=l),\ 0\le f_l(y)\le1\).

The entropy count in the scalar proof works **without conditioning on
the labels**. In a block of \(B\) sites with \(2^{b(B-1)}\ge d\), send
the hot mask by the cold run lengths, the labels and wraps on all
edges incident to a hot site, and just the sum of labels on each
internal run of cold edges. A cold stretch of \(D\) sites requires
\(O_r(1+\log(1+D))\) bits including its run length, using for example
a binary length in unary followed by binary digits. Zero-length runs
cost one bounded field per hot site. The data determine the initial
character by subtraction in (1) and the triangular argument in MIXING.
Indeed the high power and low power matrices commute across a cold run,
so only its aggregate label is needed. An extra \(O_r(\log(M+2))\)
bits for the total label before or after this block recover either
endpoint in a path of \(M\) steps. Consequently both endpoint entropies
under **any** path law are at most
\[
            C_r\, \mathbb E Q/m+C_r\log(M+2),                       \tag{2}
\]
if the path contains \(m\) disjoint equal blocks of the indicated
length. Here \(H\) counts hot sites and
\(Q=H+\sum\log(1+D)\) over all cold runs. Average the block bounds
since the sum of the block costs is at most \(Q+O(m\log(M+2))\).

## Three gap estimates in dimension J

A completed cold run is binary if its final vector is outside
\(U^b\mathbb Z^J\), ternary if its initial vector lies outside
\(V^{l}\mathbb Z^J\) for the incoming label \(l\), and real if
neither holds. The first two conditions can overlap. Their equivalence
to failure of forward or backward integrality follows because
\(V^l\) acts invertibly on \(\mathbb Z^J/U^b\mathbb Z^J\) and \(U^b\)
acts invertibly on \(\mathbb Z^J/V^l\mathbb Z^J\). These commutative
quotient actions have inverses by the adjugate formula and coprimality
of the two determinants. A failed integrality at a cold site forces the
next site in that direction to be hot.

Let \(Q_2,Q_3,Q_\infty\) be the sums of \(\log(1+D)\) over complete
runs of the indicated type. For each fixed \(\kappa>0\), some
\(s,C>0\) give
\[
 \mathbb E_\pm \exp(sQ_j-\kappa H)\le (M+2)^C,                       \tag{3}
\]
using the forward reference walk for \(j=2,\infty\), the reverse one
for \(j=3\), and an arbitrary fixed starting vector in the indicated
direction.

**Real returns.** Both end norms must lie between \(c_r d\) and
\(\delta d\), because absence of an obstruction permits the unwrapped
step to the adjacent hot site. For \(A_t=\sum_{i<t}l_i\), the
unwrapped matrix \(U^{-bt}V^{A_t}\) and its inverse have operator norms
at most
\[
 C_r(1+t)^{2r}\exp(\pm S_t),\qquad
                 S_t=A_t\log 3-bt\log 2,
\]
respectively, by the finite binomial expansion also at negative powers.
Thus on a run of \(D\) sites, \(S_t\le C'_r\log(2+t)\) for
\(0\le t<D\) and \(|S_{D-1}|\le C'_r\log(1+D)\).
At \(\theta_*=\log_3 2\), survival to \(n\) under the upper barrier
costs \(O_r(n^{-1/4}\log(2+n))\). Stop the centered scalar walk at
the fixed level \(C'_r\log(2+n)\) or \(n\). On survival, its expected
distance below that level, including the indicator, is at most the
level plus a bounded overshoot. Use Markov above distance \(n^{1/4}\)
and the binomial maximal atom \(O_r(n^{-1/2})\) on the rest.
The likelihood ratio for a length-\(t\) label sequence ending at
\(|S_t|\le C'_r\log(2+t)\), maximized over all biases, is
\(\exp(O_r(\log^2(2+t)/t))\) by the binomial relative entropy bound.
The exit label costs a bounded factor. Summing disjoint exit events
therefore gives the same polynomial tail for completed real returns
uniformly in the allowed biases. Paying one hot-site cost per completed
run proves the last case of (3) for small \(s\).

**Divisibility test.** Write \(v_p(v)\) for the minimum coordinate
valuation of a nonzero integer vector. The binomial formulas give
\[
 U^n\mathbb Z^J\subset 2^{n-r}\mathbb Z^J,\qquad
 V^n\mathbb Z^J\subset 3^{n-r}\mathbb Z^J
\]
for \(n\ge r\). Conversely \(v\notin U^b\mathbb Z^J\) implies
\(v_2(v)<b+r\), and \(v\notin V\mathbb Z^J\) implies \(v_3(v)<1+r\).
For a vector with bounded \(v_2\), a congruence fixing \(V^a v\bmod
2^n\) restricts \(a\ge0\) to a single residue modulo
\(2^{\max(0,\lfloor n/J\rfloor-C_r)}\). Indeed two distinct exponents
with difference \(h>0\) imply \((V^h-I)v=0\bmod2^n\) by invertibility.
The adjugate gives \(Jv_2(3^h-1)+v_2(v)\ge n\) and
\(v_2(3^h-1)\le2+v_2(h)\). Likewise for bounded \(v_3(v)\), fixing
\(U^{ba}v\bmod3^n\) fixes \(a\bmod3^{\max(0,\lfloor n/J\rfloor-C_r)}\)
because \(v_3(2^{bh}-1)\le1+v_3(b)+v_3(h)\).
All fixed bounds here may depend on \(r\).

**Binary runs.** Starting at a cold vector \(x\), let
\(a=\max\{j:x\in U^{bj}\mathbb Z^J\}\) and \(v=U^{-ba}x\).
If this run ends by binary obstruction its length is \(a+1\), and
the last vector is \(V^{A_a}v\). This conclusion is necessary, so in
probability upper bounds one can drop all restrictions on the first
\(a\) independent labels other than the displayed residue tests.
Expose \(t=\lceil\log(2+a)\rceil\) steps from the last cold site,
including the exit. If there are at most \(\epsilon t\) hot sites
among the next \(t\), there are at most \(2\epsilon t\) nonzero
wraps. For fixed future labels and wraps, (1) fixes the last cold
vector modulo \(U^{bt}\mathbb Z^J\). By the divisibility test this
fixes \(A_a\) modulo a power of two of size at least
\(c_r 2^{bt/J}\).
A binomial sum of \(ba\) bits has mass
\(O_{\eta,r}(1/q+(1+a)^{-1/2})\) on any residue modulo \(q\).
This follows from unimodality and its maximal atom by bounding the sum
on either side of the mode by the first summand plus the corresponding
interval mass divided by \(q\). There are
\(\exp(O_r(\epsilon\log(1/\epsilon)t))\) possible sparse wrap lists,
up to a bounded factor. Choosing \(\epsilon\) small thus bounds the
probability of a binary ending with such a sparse continuation by
\(O_{\eta,r}((1+a)^{-c})\) for some \(c>0\).

**Ternary runs.** Reverse the walk. From a cold vector \(x\) let
\(a=\max\{j:x\in V^j\mathbb Z^J\},\ v=V^{-a}x\).
For a reverse ternary obstruction write
\(h=\min\{i\ge0:A_{i+1}>a\}\). The last cold vector in reverse order
is \(U^{bh}V^u v\) with \(u=a-A_h\in[0,b-1]\), and the run length
is \(h+1\). In the unrestricted label string \(h\) is the integer
part of \((W-1)/b\), where \(W\) is the time of the \((a+1)\)-st
success in independent Bernoulli bits. Thus \(h\) has mass
\(O_{\eta,r}(1/q+(1+a)^{-1/2})\) on each residue modulo \(q\).
Indeed the negative binomial mass is unimodal by the successive
probability ratio and its maximum is \(O_\eta((1+a)^{-1/2})\) by
Stirling's formula. Use \(b\) residues modulo \(bq\) in the preceding
unimodality argument. Also \(\Pr(h>n)\ll e^{-c_\eta n}\) when
\(n>C_\eta(a+1)\), by a binomial tail estimate.

Take the same \(t\) as in the forward proof. Fix \(u\), the crossing
label, and the following \(t-1\) labels, of which the latter are fresh
independent draws by stopping. Except with probability \(O(e^{-c_\eta t})\),
the \(t\) labels have total at least \(c_\eta t\). A continuation with at
most \(\epsilon t\) hot sites then fixes the last cold vector modulo
\(V^{\lfloor c_\eta t\rfloor}\mathbb Z^J\) for each sparse wrap list.
The divisibility test restricts \(h\) to a single residue modulo a
power of three at least \(c_{\eta,r}3^{c_\eta t/J}\) since
\(v_3(V^u v)\) is bounded (otherwise \(V^u v\in V^{u+1}\mathbb Z^J\)).
For the joint event impose the resulting residue on \(h\) and bound
its probability by the unrestricted residue mass, summing over the
bounded possibilities for \(u\) and the crossing label. Integrate
the fresh labels with their probability weights. Choosing \(\epsilon\)
small gives \(O_{\eta,r}((1+a)^{-c})\) again.

**Charging the continuations.** For completeness, from each fresh cold
start wait for the first hot site. If the run does not end by the
obstruction under study charge only the exit site. Otherwise expose
the whole \(t\)-step window from the final cold site, charge all of its
hot sites and pay the logarithmic gains of the primary run and all
cold pieces in the extra window. Restart at the first as yet unused
cold site, even inside a run. A split run has
\(\log(1+D)\le\sum_j\log(1+D_j)\) over its pieces, so the procedure
overcounts the required gains. The extra gains sum to at most \(t\).
On the obstruction event, except for the exponentially small reverse
tail just bounded, all gains together are \(O_{\eta,r}(\log(2+a))\).
The sparse-window probability and the dense-window cost
\(e^{-\kappa\epsilon t}\) show that the obstructed part of the expected
factor tends to zero as \(a\to\infty\) for all sufficiently small \(s>0\).
The unobstructed part is at most \(e^{-\kappa}\). For bounded \(a\)
shrink \(s\) further, using the uniform exponential reverse tail and
the cost of at least one hot site. This gives a conditional expectation
at most one per complete trial. At a terminal cutoff discard the last
incomplete trial's costs and charge at most \(O_{\eta,r}(\log(M+2))\)
gain, because any completed obstructed primary run within the horizon
has \(a\le b(M+1)\). More explicitly, extend to an infinite label string.
For a trial that straddles the cutoff one may instead stop the
multiplication just before that trial and sum over its at most \(M+1\)
possible ordinal indices. Expectations of each preceding product are
at most one by conditioning. The polynomial loss is allowed in (3).
This proves (3).

## Entropy conclusion

Normalize the original mass \(\prod p_l f_l(y_i)\), summed over all
paths, by its sum \(S\). Write \(D_\pm\) for relative entropy of
the conditional label laws given the starting or ending character
against the independent forward or reverse reference, averaged over
the corresponding character, and \(H_\pm\) for those character
entropies. Then
\[
 D_\pm=H_\pm-\log S+\mathbb E\sum_i\log f_{l_i}(y_i).
\]
The charged row bound gives
\(\lambda\mathbb E H\le H_+-\log S+\lambda\), allowing the terminal
site. Indeed the mass multiplied by the row charges sums to at most
one for each starting state, so apply the entropy inequality to the
conditional path law. By (3) and the relative entropy inequality,
\(s\mathbb E Q_j\le D_\pm+\kappa\mathbb E H+C\log(M+2)\).
The two incomplete cold runs cost at most \(2\log(M+2)\).
Combining with (2) gives fixed constants
\[
 \mathbb E Q\le C_1\,\mathbb E Q/m+C_2\log(M+2)-C_3\log S,
                     \qquad C_3>0.
\]
Take \(m>2C_1\). Every cold run has length less than
\(B=\lfloor(M+1)/m\rfloor\) when \(2^{b(B-1)}\ge d\).
Hence \(Q\ge m\log(1+B)\) by monotonicity of \(\log(1+D)/D\).
Increasing the fixed \(m\) further gives \(S\le M^{-A-2}\)
for all large \(M\) and \(\log d\le cM\) with sufficiently small \(c\).
The entropy constants are independent of \(m\).
As in MIXING, extracting the binomial weight and then imposing the
bounded-end and primitive restrictions finishes the proof.

Neither the scalar nor this fixed-order estimate controls all critical
cycle determinants. The result concerns modular statistics of a word
sample. It does not identify a parity word of one fixed ordinary source.
