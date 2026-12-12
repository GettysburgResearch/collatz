# The upper tail of the maximum inverse multiplier

**Proposed written theorem.** Let m be Haar probability on the
ternary integers. For a shortcut word v in physical order put
\(F_v(z)=M_v z+\beta_v\), with
\(M_v=3^{\#1(v)}2^{-|v|}\) and \(F_0(z)=z/2,\ F_1(z)=(3z+1)/2\).
The empty word is allowed. Define
\[
                 D(z)=\sup_{v:\ z\in F_v(\mathbb Z_3)}M_v .
\]
For some constant \(0<c_D\le1\),
\[
 \boxed{\quad t^2{\bf1}_{D(z)>t}\,dm(z)
                     \ \longrightarrow\ c_D\,d\sigma_2(z)
                     \quad(t\to\infty)\quad}                       \tag{1}
\]
weakly. Here \(\sigma_2\) is the distribution of
\(\sum_{i\ge1}3^{i-1}2^{-(g_1+\cdots+g_i)}\) with independent
positive gaps of probabilities \(3/4^g\) at g.

For the inverse maximum and first-crossing upper bound see
[Weaver, paper 178, (3)](https://rstation.ai/problems/collatz/papers/178).
The corresponding renewal problem for the **sum** of multipliers,
with a finite-depth transition, appears in
[PR 231, Cutoff](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/CUTOFF.md).
Here we treat the maximum itself. A uniform count of competitors
gives strict positivity of the constant. Monotonicity of the
overcount in an integrated renewal identity supplies integrability
without any quantitative overlap theorem. Only §§1–4 of
[All clocks](ALL_CLOCKS.md) are needed from that note, including
its elementary argument for K at a fixed bias.

## 1. A lower bound uniform in the crossing height

Start inverse reading at the terminal, so a reverse prefix is a
suffix in physical order. For \(t\ge1\), stop at the first strict
crossing of t by the multiplier. Use independent reverse bits of
one-probability \(3/4\). The log multiplier has positive drift,
so passage is almost sure. Each stopped word w, written back in
physical order, has multiplier \(t<M_w\le3t/2\), length n, count q
and cylinder \(B_w=F_w\mathbb Z_3\). Its bit probability is
\[
                P(w)=3^{-q}M_w^2=m(B_w)M_w^2 .
\]
Every point with \(D>t\) belongs to a stopped cylinder. Thus
\(m(D>t)\le t^{-2}\).

Call a physical word good if it extends to some infinite binary
word with \(K\le B\) in [All clocks (2)](ALL_CLOCKS.md).
There is a finite B such that for **every** t the total bit
probability of good stopped words is at least \(1/2\).
Indeed, on an infinite **forward** sample of the same bias count
the dates at which \(t<M_{w}\le3t/2\), with w the prefix.
This count has uniformly bounded second moment. After the first
visit, the expected number of subsequent visits is bounded
uniformly, since the probability of a sum of k increments lying
in the fixed interval \([-\log(3/2),\log(3/2)]\) decays
exponentially by positive drift and the exponential moment bound.
The same bound on expected future visits at each visit bounds
the second factorial moment by summing over the earlier visit.
A non-good prefix requires \(K>B\) on the forward sample.
Reversal of each finite word keeps its probability. Hence the
sum of non-good stopping probabilities is bounded by the
expectation of the forward visit count times
\({\bf1}_{K>B}\). Cauchy–Schwarz and almost sure finiteness of K
give the assertion.

For a fixed good stopped w with q ones, sum the conditional
probabilities \(m(B_v\mid B_w)\) over all stopped v with at least
q ones. We claim this sum is bounded by a constant depending
only on B. If v has \(q+j\) ones and intersects \(B_w\), then
\(B_v\subset B_w\), its conditional probability is \(3^{-j}\),
and the extra clock h satisfies \(h\le\gamma j+1\), where
\(\gamma=\log_2 3\). Write z for the input of w. Then v competes
for at least one z. The proof of All clocks (4) at **one fixed
prefix** counts the words v themselves before charging one
class per word. Thus for \(j\ge1\) their number is at most
\[
 4B\,2^{-D_0}\sum_{k=j}^{m_j}\binom{m_j}{k},
       \qquad m_j=\lfloor\gamma j+1\rfloor+D_0 ,
\]
using any good extension and \(2^{D_0}\le B\). This is
\(O_B(2^{\gamma H_2(1/\gamma)j})\), summable after weighting
by \(3^{-j}\). For \(j=0\) we have \(-D_0\le h\le1\).
At each such h the corrections lie in \([0,B2^h]\) and have
a common fractional part, by All clocks (5)–(6) with the
initial rival cut empty. This costs \(O_B(1)\) words.
These bounds establish the claim.

Let X count good stopped cylinders containing a Haar point.
Then \(\mathbb E X\ge (1/2)(3t/2)^{-2}\). By ordering each pair
of cylinders by its odd count, the claim gives
\(\mathbb E X^2\ll_B\mathbb E X\). All these statements follow
first by truncation or nonnegative summation. Cauchy–Schwarz
yields
\[
                      m(D>t)\gg t^{-2}.                            \tag{2}
\]

## 2. The renewal identity for a union

Put \(L_g=3\,2^{-g}\), \(A_g(z)=(3z+1)/2^g\) for \(g\ge1\).
In a word with a one, remove any initial zeros in physical order.
This can only increase the multiplier and leaves the range unchanged.
Group the remaining word by its last one together with all the
zeros following it. Thus for \(t\ge1\)
\[
                    \{D>t\}=\bigcup_{g\ge1} A_g\{D>t/L_g\}.
\]
Each \(A_g\) scales Haar measure by \(1/3\).
Write \(f(x)=e^{2x}m(D>e^x)\). This equals \(e^{2x}\) for
\(x<0\), and lies between a positive constant and one for
\(x\ge0\). Put
\[
       \nu=\sum_{g\ge1}3\,4^{-g}\delta_{\log L_g},\qquad
       d=f-\nu*f,\qquad \mu=\log3-\tfrac43\log2>0 .
\]
Thus \(\nu\) is a probability measure with mean \(\mu\).
The union bound is \(d(x)\le0\) for \(x\ge0\). On the negative
axis both terms are integrable by the finite first moment of
\(\nu\) and the negative half of f. For every X we have
\[
             \int_{-\infty}^X d(x)\,dx
                 =\int\left(\int_{X-v}^{X} f(s)\,ds\right)d\nu(v).
                                                                    \tag{3}
\]
This is bounded in absolute value by \(\int |v|d\nu(v)\).
The constant sign on the positive axis therefore gives
\(d\in L^1(\mathbb R)\).

## 3. Why the full limit exists

Here is a short renewal argument specific to these gaps.
For any sequence \(x_i\to\infty\), take a weak-star subsequential
limit G of \(f(x_i+\cdot)\) in the unit ball of \(L^\infty\).
One may use a countable dense family of \(L^1\) tests. Since
translates of the integrable d tend weakly to zero on every
bounded interval, \(G=\nu*G\). The identity follows by testing
against compactly supported functions, truncating the gap sum
with uniformly bounded tail error.

Any bounded solution is constant almost everywhere. Indeed the
law of the sum of n independent \(\nu\)-steps differs in total
variation by \(o(1)\) from its translate by \(\log2\). To see
this, condition on which gaps lie in \(\{1,2\}\) and all the
other gap values. The remaining contribution in lattice units is
a translate or reflection of a binomial with parameter \(1/5\)
and a number of trials tending to infinity in probability.
Its total variation distance to its unit shift is the maximum
point probability, tending to zero by the binomial bound.
Iteration of the harmonic equation now gives \(\log2\) as a
period of G. Each point of the support of \(\nu\) is
\(\log3\) modulo this period, so \(\log3\) is a period as well.
Convolve with a smooth approximate identity and use irrationality
of their ratio.

Taking \(X=x_i\) in (3), bounded convergence over v shows that
the constant is uniquely determined, namely
\(c_D=\mu^{-1}\int_{\mathbb R}d(x)\,dx\). By (2) it is positive.
Thus all bounded-interval averages of \(f(x+\cdot)\) tend to
the corresponding averages of \(c_D\). The tail probability
\(e^{-2x}f(x)\) is nonincreasing. Averages over \([0,\delta]\)
and \([-\delta,0]\) bound \(f(x)\) from below and above up to
factors \(e^{\pm2\delta}\). Letting \(\delta\downarrow0\)
proves \(f(x)\to c_D\).

## 4. Localizing in the ternary coordinate

Fix a trit depth l. For \(t>(3/2)^l\) every word with gain
greater than t has at least l ones. Iterate the union in §2
through l gaps. The total of the scaled masses before overlaps
are removed is
\[
       \sum_{g_1,\ldots,g_l}\prod_{i=1}^l (3\,4^{-g_i})\,
              f\left(\log t-\sum_{i=1}^l\log L_{g_i}\right).
\]
It tends to \(c_D\) by bounded convergence, also the limit of
the union. The entire overcount therefore tends to zero on this
scale. Each term is supported on the single depth-l cylinder of
its l-gap word, so restriction to any fixed residue gives the
mass specified by (1). These residues determine weak convergence.

The maximal tail is a statement on Haar trits. A conditional
calculation on the actual integer trajectory is the next use
of (1). No escape is assumed or deduced in its proof.
