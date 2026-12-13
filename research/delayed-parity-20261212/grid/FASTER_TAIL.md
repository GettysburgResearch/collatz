# The faster levels of the dyadic support

**PROPOSED written theorem G9.** This completes the fixed
exponential rates of [MOVING_TAIL](MOVING_TAIL.md) for
distinct outputs of exact denominator. Only its elementary
primitive-pair argument (§2) is needed here.

Use \(U_n(S), A_n(Y), C_w,V_w,\rho\) as in MOVING_TAIL,
with S finite, nonempty and consisting of nonnegative integers.
For \(Y=e^{\alpha n}\), consider
\[
 \rho<\alpha<\log(3/2),\quad p=\frac{\log2+\alpha}{\log3},
 \quad \theta=\log_3\frac p{1-p},\quad
 D=p\log(2p)+(1-p)\log(2(1-p)).
\]
Thus \(3/4<p<1,\ \theta>1\). We have
\[
          A_n(Y)=
    \frac{e^{-nD}}{\sqrt{2\pi n p(1-p)}}(K(pn)+o(1)),              \tag{1}
\]
where K is an explicit continuous positive function of period
one, depending on S and p. We do not assert that K is nonconstant.
The proof also gives the polynomial order of the **unnormalized**
count at \(\alpha=\log(3/2)\).

## 1. A rule counting an output only once

Order source-word pairs first by the initial integer and then
lexicographically by the bits. For a fixed \(v\in S\) and an
infinite tape w let \(I_j(v,w)\) be the event that the first
bit differs from the parity of v and the j-prefix pair is least
among pairs of length j giving its output. The first condition
means the output has exact denominator \(2^j\), so every
competitor must also satisfy it. The \(I_j\) decrease, since
a smaller representative at a prefix extends by the same
suffix. Write \(I_\infty\) for their intersection.

Use independent bits of bias p, with probability denoted by P.
Abbreviate \(C_i=C_{w|i}\) for random prefixes. The quantities
\[
 V_j=\tfrac13\sum_{0\le i<j} w_{i+1}/C_{w|i}
\]
increase to \(V_\infty\) with a finite moment of some order
\(u>\theta\). Indeed
\[
 \mathbb E_{\rm P} C_1^{-\theta}
       =2^{\theta+1}/(1+3^\theta)<1
\]
by strict convexity of the log moment of the fair gain above
its root one. Increase \(\theta\) slightly to u, retaining the
strict inequality, and apply Minkowski.
The law of \(V_\infty\) is atomless. Its two recursive maps
are \(z\mapsto2z\) and \(z\mapsto(2z+1)/3\). A positive
atom of maximal mass would imply atoms of the same mass by
repeated halving, and zero cannot have positive maximal mass.

There exist \(c,\delta>0\) with
\[
               {\rm P}(I_{j-1}\setminus I_j)\ll e^{-c j^\delta}
                         \quad (j\ge2),                            \tag{2}
\]
uniformly over the finite S. Indeed, the smaller competing
pair at length j must have a different last bit by injectivity
of each branch. Write its word as b and source as \(v'\).
Both \(v+V_j\) and \(v'+V_b\) are at least \(1/3\), including
source zero by the first-bit rule. Their ratio is \(C_b/C_w\)
where w in this comparison denotes the j-prefix. Let
\(L=j^{1/10}\).

Discard first \(V_j>e^L\) by the moment bound. The event of
a competitor with \(V_b>e^L\) costs \(O(e^{-cL})\) also.
For each such b and fixed v there is at most one w of each
grade by the first differing bit in the affine numerator.
Their individual probabilities satisfy
\[
       \frac{{\rm P}(w)}{{\rm P}(b)}
               =\left(\frac{C_w}{C_b}\right)^\theta
               \ll_S (1+V_b)^\theta .
\]
Thus sum over b, the at most \(j+1\) grades and \(v'\), using
\(u>\theta\). For the remaining pairs
\(e^{-2L}\le C_w/C_b\le e^{2L}\).
Apply the argument of MOVING_TAIL §2 with equal lengths.
For clarity, the changes under bias p are as follows.
The maximum conditional probability of m specified parity
bits is \(p^m\), and disagreement increments have probabilities
\(p,1-p\) for \(+1,-1\). Both exceptional probabilities in
the small-length-difference case there therefore remain
exponentially small in the same powers of j. In discarding
large suffix V's, \(\mathbb E_{\rm P} C_1^{-1/2}<1\) still
holds, and the transfer factor from a competitor to the
original word changes from \(e^{2L}\) to \(e^{2\theta L}\).
This is absorbed by the \(e^{-c j^{1/4}}\) exceptional bound.
The initial and intermediate congruences are unchanged. These
estimates give (2).

## 2. Conditioning on the final grade

For all \(r_n=pn+O(1)\) integral and all \(x_n\to x\),
\[
 \sqrt{2\pi n p(1-p)}\,{\rm P}\{q(w|n)=r_n,\ I_n(v,w),\
                       v+V_n\ge x_n\}
       \longrightarrow
          {\rm P}\{ I_\infty(v,w),\ v+V_\infty\ge x\}.              \tag{3}
\]
Indeed on any fixed prefix the rescaled grade law converges
to P by Stirling. The replacement of \(I_n\) by \(I_J\)
costs, after rescaling, at most
\(O(\sum_{j>J}e^{-c j^\delta})+o(1)\), by (2).
For \(j\le n/2\) impose the remaining binomial grade at
cost \(O(1/\sqrt n)\). For \(j>n/2\) omit it.

Similarly, uniformly in the grade r,
\[
 \begin{aligned}
 \sqrt n\,\mathbb E_{\rm P}[(1+V_n)^u 1_{\{q(w|n)=r\}}]&\ll1,\\
 \sqrt n\,\mathbb E_{\rm P}[(V_n-V_J)^u 1_{\{q(w|n)=r\}}]
                              &\ll e^{-cJ}\qquad(J\le n).
 \end{aligned}                                                     \tag{4}
\]
Use Minkowski on the measure \(\sqrt n\,1_{\{q=r\}}\,d{\rm P}\)
and the geometric decay of \(\mathbb E_{\rm P} C_i^{-u}\),
splitting the prefix lengths at \(n/2\) as above.
Thus bounded Lipschitz tests of \(v+V_n\) pass to the limit
by fixed-prefix approximation. The limiting measure restricted
by \(I_\infty\) is atomless, proving (3).

The probability of a fair word divided by its P-probability
at grade r is \(e^{-nD}3^{-\theta(r-pn)}\). Its output passes
the test at Y exactly when
\(v+V_n\ge 3^{pn-r}\). Sum the rescaled probabilities of
(3) with these weights over sources and grades. Writing
\(s=\{pn\},\ j=r-\lfloor pn\rfloor\), the claimed function is
\[
 K(s)=\sum_{v\in S}\sum_{j\in\mathbb Z}
     3^{-\theta(j-s)}
     {\rm P}\{I_\infty(v,w),\ v+V_\infty\ge 3^{s-j}\}.             \tag{5}
\]
For \(s\in[0,1]\) the positive-j tails are geometrically
bounded by the maximum binomial mass, and the negative tails
by (4) since \(u>\theta\). Thus (3) along each convergent
subsequence of phases proves (1), and (5) is continuous
and periodic.

To see strict positivity **at all phases**, first note
\(\sum_v{\rm P}(I_\infty(v,w))>0\). Otherwise (5) vanishes
identically. For any fixed source take
\(r=\lceil pn\rceil+1\) and force a wrong first bit. All such
words pass the test by \(v+V_n\ge1/3\), and they give distinct
outputs at fixed grade. Their fair mass is
\(\gg_p e^{-nD}/\sqrt n\) by Stirling, a contradiction.
Now in (5) each \(j\ge2\) accepts all these limiting events
for \(0\le s\le1\). This proves positivity.

## 3. The fastest possible rate

Set \(Y=(3/2)^n\). For a single v let
\[
              A=\begin{cases}
                    v+1,& v\ \text{even},\\
                    (v+2)/3,& v\ \text{odd}.
                 \end{cases}
\]
If \(A=1\) there are no outputs above or at Y. Otherwise the
number of distinct accepted outputs is
\(\asymp_v n^{\lfloor\log_3 A\rfloor}\).
For finite S take the largest such order, or zero if all vanish.

Indeed the normalized values
\(Z_i=(2/3)^i(F_{w|i}(v)+1)\) are nonincreasing.
The wrong first bit gives \(Z_1=A\).
A one preserves Z, while a zero at position \(i+1\) gives
\(Z_{i+1}=(Z_i+(2/3)^i)/3\).
If f zeros occur after position m then
\(Z_n\le A/3^f+(2/3)^m/2\).
To reach \(1+(2/3)^n\), at most \(\lfloor\log_3 A\rfloor\)
such zeros are possible once m is a sufficiently large
constant. Conversely place exactly this many zeros at distinct
positions between \(n/3\) and \(n/2\) after the prescribed
first bit, leaving all others one. If \(A>1\), these words
satisfy the threshold for large n, even in the equality
case \(A=3^f\) since then \(f\ge1\) and the last zero adds
at least \((2/3)^{n/2}/3\). Fixed grade gives distinctness.
For \(\alpha>\log(3/2)\) the support above \(e^{\alpha n}\)
is eventually empty by the same normalization.
