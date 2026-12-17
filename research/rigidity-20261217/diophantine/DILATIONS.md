# Large sums of samples on a short exponential arc

**PROPOSED elementary lemma.** This gives the growth step in
[Synchrony](SYNCHRONY.md). The estimate survives restrictions on
the set of dates. We give quantitative losses for that purpose.

Use binary logarithms, \(\gamma=\log 3\) and take
\[
     (\lambda,\omega)=(2,\gamma)\quad\text{or}\quad
                       (3,-1/\gamma).
\]
Fix \(0<\eta<1/10\), a positive integer \(d\ge1024/\eta\),
and \(a\ge0\) with \(2^d a\le\eta/1024\). For \(H\to\infty\)
put \(W=\lfloor2^{\eta H}\rfloor\). Let \(T\subset[0,W)\)
consist of integers, with \(|T|\ge W 2^{-aH-o(H)}\).
Suppose
\[
    z_t=V\lambda^{\{\omega t\}}+O(W)\qquad (t\in T),
                  \qquad |V|\asymp 2^H.                            \tag{1}
\]
Braces mean fractional part. Among sums of at most \(2^d-1\)
of the \(z_t\), with repetitions and arbitrary signs, there are
at least
\[
                  2^{(1-2\eta-d\,2^{d-1}a)H-o(H)}                \tag{2}
\]
values pairwise separated by more than W. In particular any
fixed positive fraction of the dates suffices to get exponent
\(1-2\eta\), with d fixed as H increases.

## 1. Angular spacing

Write \(\theta_t=\{\omega t\}\). Every arc of length
\(r\ge W^{-1/128}\) contains \(\theta_t\) for at most
\(O(Wr)\) integers \(|t|\le W\).
Indeed the elementary two-logarithm bound of
[Log][log] gives \(\|q\omega\|\gg q^{-52}\) for integers
\(q\ge1\), where the norm is distance to an integer. For
\(\omega=\gamma\) apply the bound to the nearest integer to
\(q\gamma\), using the mean value theorem. For the reciprocal
use the nearest integer to \(q/\gamma\) as the exponent of
three, with q as the exponent of two. Finitely many small q
can be absorbed since \(\gamma\) is irrational.

Dirichlet approximation gives a reduced fraction \(b/q\) with
\(q\le W^{1/2}\) and \(|q\omega-b|=O(W^{-1/2})\). Thus
\(q\gg W^{1/104}\). On any q consecutive dates the phases
are a rotated q-grid up to \(O(W^{-1/2})\), so the count
there is \(O(qr)\). Splitting into such intervals proves
the assertion.

## 2. An array of translates with small angular gaps

Set
\[
                 \delta=(1-2\eta)/d,\qquad
                 \Delta=2^{-\delta H}.
\]
We find signed integers \(h_1,\ldots,h_{d-1}\), positive real
numbers \(\beta_1,\ldots,\beta_{d-1}\), and a subset \(T_*\)
of T with
\[
 \begin{split}
    |T_*|&\ge W2^{-2^{d-1}aH-o(H)},\\
    \Delta\,2^{-2^{j-1}aH-o(H)}
                        &\le\beta_j\le\Delta .
 \end{split}                                                       \tag{3}
\]
For every \(t\in T_*\) and \(J\subseteq\{1,\ldots,d-1\}\),
write \(h_J=\sum_{j\in J} h_j\). Then
\[
      t+h_J\in T,\qquad
      \theta_{t+h_J}=\theta_t+\sum_{j\in J}\beta_j                \tag{4}
\]
as real numbers, without any reductions on the right.

Start with \(T_0=T\). At step j let \(P=T_{j-1}\),
\(b=|P|/W\), so by induction \(b\ge2^{-2^{j-1}aH-o(H)}\).
Divide \([0,1)\) into at most \(2/\Delta\) intervals of length
at most \(\Delta\). Cauchy–Schwarz gives at least
\(|P|^2\Delta/2\) ordered pairs in common intervals.
By §1 those with absolute phase gap below \(c b\Delta\)
account for at most \(|P|^2\Delta/4\) for a sufficiently small
absolute c. Indeed \(c b\Delta\ge W^{-1/128}\) by the choices
of d and a. Order the remaining pairs by increasing phase.
For their signed time difference h there are only \(O(W\Delta)\)
possibilities by §1, since \(\theta_h\le\Delta\).
One difference \(h_j\) thus has \(\gg b^2W\) pairs.
Let \(T_j\) consist of their lower-phase endpoints t, and put
\(\beta_j=\theta_{h_j}\). Both t and \(t+h_j\) are in P,
and their phase difference is \(\beta_j\) without a wrap.
Applying (4) for the earlier indices from either base proves
the next instance of (4). The size bound and (3) follow by
iteration, with \(T_*=T_{d-1}\).

## 3. Independent choices at successive real scales

For \(0\le m<d\), put
\[
            \Lambda_m=\prod_{1\le j\le m}(\lambda^{\beta_j}-1),
                  \qquad \Lambda_0=1.
\]
These are positive with \(\Lambda_{m+1}\le2\Delta\Lambda_m\)
for large H. For any \(t\in T_*\), (1) and (4) give
\[
      \sum_{J\subseteq\{1,\ldots,m\}}(-1)^{m-|J|}z_{t+h_J}
        = V\Lambda_m\lambda^{\theta_t}+O_d(W).                    \tag{5}
\]
Choose a subset U of \(T_*\) with phases separated by
\(100\Delta\), maximal for this property. By §1 and (3),
\[
            |U|\ge 2^{(\delta-2^{d-1}a)H-o(H)} .
\]
Add (5) for \(m=0,\ldots,d-1\), choosing \(t_m\in U\)
independently at each position. In two different choices with
first difference at m the main terms there differ by at least
\(60|V|\Lambda_m\Delta\), by the derivative of
\(\lambda^u\) on \([0,1]\). The total differences at later
positions have magnitude at most \(10|V|\Lambda_m\Delta\).
Even at the last position,
\[
          |V|\Lambda_{d-1}\Delta
             \ge 2^{(2\eta-(2^{d-1}-1)a)H-o(H)}
             \gg_d W
\]
with the ratio tending to infinity. Thus the errors cannot
destroy the stated separation. Counting all \(|U|^d\) choices
proves (2).

[log]: https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md
