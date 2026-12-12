# Averaging over the paired counts

This is a quantitative supplement to [THRESHOLD](THRESHOLD.md).
In its open absolutely continuous range, write \(f=d\mu_\theta/d\lambda\).
The proposed bound is
\[
               \int f\,\log^p(2+f)\,d\lambda<\infty
                         \qquad(0<p<\infty).                       \tag{1}
\]
In particular the relative entropy is finite throughout that range.
All logarithms are natural. No uniform constants as the parameter
tends to the threshold are asserted.

## 1. An exceptional terminal length

Use the two seed families of [VARIABLE](../noether/VARIABLE.md)
and [GEOMETRIC](../noether/GEOMETRIC.md): the first for the
large bad-growth radii, the second for environmental typicality
of both tests in GEOMETRIC (6). Here is a detail concerning the
countably many exponents in (6). It suffices in the proof of
[ASSEMBLY](../noether/ASSEMBLY.md) and [REVEAL](../iris/REVEAL.md)
to have (6) for a single sufficiently small fixed exponent, with
a margin for fixed translates. For instance the needed conclusion
\(\max_{|i|\le n}L_i=o(\sqrt n)\) of REVEAL (1) follows using
any exponent below \(1/12\), taking the auxiliary exponent there
equal to \(1/2\). The other use of that display, that a point i
with \(|i|\le C L_i\) and \(L_i\) arbitrarily large is impossible,
follows from the very same bound. ASSEMBLY §3 needs only \(1/12\).
Use the seed of GEOMETRIC with exponent \(1/100\), passing to the
invariant event of (6) for some exponent strictly between
\(1/100\) and \(1/12\), for example the union over rational
exponents in that interval. This union is invariant by leaving
slack to increase the exponent. The argument of GEOMETRIC on this
event and the finite-mean exclusion are unchanged. In particular
we only use finitely many seed families with fixed constants.

In [VISIT §3](../noether/VISIT.md), for each such family, retain
all its parameters \(M\ge M_0,\ j\ge0\), with the original fixed
large lower cutoff. Write \(A=A_j(M)\) at each test. There is
a random \(R\ge1\) with
\[
                   \Pr(R>y)\le C e^{-c y}
\]
such that the no-site assertion of that section on
\([1,20\cdot2^{A^{1/4}}]\) holds whenever \(A>R\).
Indeed the failure probability is \(O(e^{-A/2})\). There are
at most polynomially many pairs with \(A\le z\) since
\(A_0=c'M,\ A_{j+1}=A_j^{17/16}\) and \(A_0\) is large.
Sum over integer bins of A. As there, every fixed site eventually
leaves the nested sets almost surely, simultaneously for these
countably many tests.

Thus, **at all sites beyond**
\[
                      H=\lceil 21\cdot2^{R^{1/4}}\rceil,            \tag{2}
\]
the conclusion of VISIT (2) holds with deterministic constants
for all \(M\ge M_0\), retaining the full b on its right.
In fact for \(A\le R\) all the needed forecast intervals already
fit between any such site and the fixed terminal boundary at 1.
For \(A>R\) the original no-site property applies. One takes only
cells with a witness beyond H, using all the original seed sets
for testing isolation. The packing, reconstruction and forecast
estimates are unchanged. In particular the forecast intervals can
extend back into \([1,H]\). This also applies to causal count
revelations using [CAUSAL §1](../noether/CAUSAL.md).

## 2. A bound on log pressure

Let \(Z_n(D)\ge1\) be the **averaged** path sum of GEOMETRIC (3)
at n, including the trivial path. Then
\[
                   \sup_n\log Z_n(D)\le C_\theta(1+H)              \tag{3}
\]
on the preceding full-measure set. The constant here is
non-effective.

To justify the uniformity, suppose instead that there are
environments and lengths with
\(\log Z_n(D)/(1+H)\to\infty\). Use the joint Gibbs laws of
CAUSAL §2 after removing the trivial path. Run the proof of
VARIABLE on sites \(i>H\) only. Its deterministic estimates (2)
and (3) still use the entire word. Its exceptional-history
estimate uses exactly the restricted VISIT bound above, for
every fixed sufficiently large cutoff, uniformly in the chosen
environments. Hence with \(S'\) and \(B_n\) as in CAUSAL,
\[
 \begin{split}
   S'&\le C(1+B_n)+C H ,\\
   \sum_{i>H}\mathbb E[{\bf1}_{m_i\ge X}H_i]
                &\le o_{X\to\infty}(1)(1+B_n).
 \end{split}                                                       \tag{4}
\]
The first line uses the finite alphabet cost on the discarded
sites once, and the run count for bounded \(m_i\) elsewhere.
Both bounds also hold for the entropy given all counts in the
corresponding version of VARIABLE. The Gibbs identity gives
\(B_n\to\infty,\ H=o(B_n)\) and a bounded normalized causal
divergence. In testing environmental typicality by the second
seed family the discarded contribution to the entropy is again
at most \(C H=o(B_n)\) **on the entire union**. For the other
sites the uniform constants of VISIT and (4) give exactly the
vanishing tails used in GEOMETRIC §2.

We may now take the same empirical measure limit as in GEOMETRIC
and CAUSAL. The ambient finite-alphabet and circle path space
was independent of D. Those proofs use no identity between the
D words for different n: the cutoff, typicality and divergence
bounds above are their only uniform environment inputs. The
limiting obstruction thus obtained is excluded by ASSEMBLY with
the fixed-exponent version of (6) specified in §1. This proves
(3).

## 3. Log moments

For almost every D the conditional density \(f_D\) therefore
satisfies
\(\log\int f_D^2\,d\lambda\le C_\theta(1+H)\) by Parseval.
Under \(f_D\,d\lambda\), the probability that \(\log f_D\) exceeds
\(C_\theta(1+H)+s\) is at most \(e^{-s}\) for \(s\ge0\).
Thus its positive part has pth moment \(O_{\theta,p}((1+H)^p)\),
integrable in D by (2). For any integer \(p\ge1\) the function
\(x\mapsto x\log^p(2+x)\) is convex on the nonnegative axis.
Apply Jensen to \(f=\mathbb E_D f_D\), and use the bound for
larger integers for other exponents. This proves (1).

