# Uniform profiles of the positive-integer trit increments

Let \(U\) be the positive odd Collatz map and \(W_m\) the geometric Syracuse
atom normalized by \(3^m\). Use the ordinary row masses \(P_j^C\), the
canonical scalar limit \(L\), and the finite statistic \(E_m\) of
[the grade-profile theorem](GRADE_ENTRANCE_PROFILE.md).

On *all* positive odd integers define the signed function
\[
 b_m(y)=\frac{W_{m+1}(y)-W_m(y)}{y}
      \mathbf1_{\{U^i y\ne y\ \text{for }1\le i\le m+1\}}.
\]
For each escaping component \(C\), use its least positive odd member \(n_C\)
as grade zero, put \(y_k^C=U^k n_C\), and set
\(a_j^C=P_{j-1}^C-P_j^C\) for \(j\in\mathbb Z\).
Define \(p_m(y_k^C)=a_{k-m}^C\) for \(k\ge0\), and set \(p_m=0\) everywhere
else. Different components have disjoint rays. Every profile belongs to
\(c_0(\mathbb Z)\), since \(P_j^C\) has limits at both ends.

**Theorem.** With any number of escaping components or finite cycles,
\[
                  \lim_{m\to\infty}\sup_{y\text{ positive odd}}
                      |b_m(y)-p_m(y)|=0.                       \tag{1}
\]
The same holds on replacing \(b_m\) by \(b_m\mathbf1_{y\le2^m}\), leaving
\(p_m\) on the entire positive half-line. In particular
\[
                     \lim_{m\to\infty}E_m=
         \sup\bigl(\{0\}\cup\{a_j^C:C\text{ escapes},\ j\in\mathbb Z\}\bigr).
                                                               \tag{2}
\]
The height of this peak is strictly positive if any component escapes. A
different origin in one component shifts its profile and changes only
finitely many sites on its ray; its peak height stays fixed.

**Proof.** Off the forward odd orbits of the odd starts through \(R\),
the localization used in [the finite dichotomy](GRADE_ENTRANCE_PROFILE.md)
gives \(|b_m(y)|\ll_A(\log R)^{-A}\) for \(m\ge1\). An all-integer start
through \(R\) first reaches an odd integer at most \(R\), so the even
starts give no extra odd sites. The localization follows by bounding each
of \(W_m(y)/y,W_{m+1}(y)/y\) separately by a constant times the target
lower density, under precisely the period test defining \(b_m\).
[Weaver 12, Theorem 11](https://rstation.ai/problems/collatz/papers/12).

On any one escaping canonical ray the uniform moving profile (6) there,
the uniform row bound, and \(\xi(y_k^C)/y_k^C\to1\) give
\[
        \sup_{m\ge1}|b_m(y_k^C)-a^C_{k-m}|\longrightarrow0
                        \qquad(k\to\infty).                         \tag{3}
\]
For each of the finitely many early sites \(k<K\), both terms tend to zero
as \(m\to\infty\): use scalar convergence of \(W_m(y)\) and the negative
tail of \(a^C\). Together these two facts give convergence uniform in all
\(k\ge0\) as \(m\to\infty\), for this fixed component. The corresponding
assertion with the cutoff follows because \(y_k^C\le(n_C+1)(3/2)^k\) and
\(y_k^C>2^m\) forces \(k-m\to+\infty\) as \(m\to\infty\).
[Weaver 176/v1, Theorem 2](https://rstation.ai/problems/collatz/papers/176/v1).

Only finitely many components meet \([1,R]\). In those that escape, all
rays from this finite set agree with the chosen canonical rays after
discarding finitely many sites. The remaining rays from the finite set
are eventually periodic and contain only finitely many sites. All the
discarded fixed sites have \(b_m(y)\to0\) by the same scalar convergence,
or by the period cutoff. In each component that misses \([1,R]\), every
canonical ray site obeys the localization bound. Let \(k\to\infty\) with
\(m=k-j\) in (3) to obtain \(\sup_j|a_j^C|\ll_A(\log R)^{-A}\) there,
uniformly over these components. This proves (1) by taking \(m\to\infty\)
and then \(R\to\infty\). Positive-part maxima are 1-Lipschitz for the
supremum norm, and every fixed \(a_j^C\) eventually occurs in \(p_m\).
Equation (2) follows. The two limits \(P_{-\infty}^C=D_C>0\) and
\(P_{+\infty}^C=0\) force a positive increment somewhere.

## The grade at which two canonical ordinary histories meet

Fix one escaping component. Its canonical masses
\(\lambda_j(x)=L(x)/\xi(x)\) on the odd grade \(A_j\) have total \(D_C\),
and deterministic \(U\)-pushforward takes \(\lambda_j\) to \(\lambda_{j+1}\).
The two end distributions of individual masses satisfy
\[
       \max_{x\in A_j}\lambda_j(x)\longrightarrow0\quad(j\to-\infty),
       \qquad \lambda_k(y_k^C)\longrightarrow D_C\quad(k\to+\infty).
                                                               \tag{4}
\]
For the first limit fix \(R\). The forward rays from the finitely many
starts through \(R\) in this component have grades bounded below. Below
that bound, every site has target density \(\ll_A(\log R)^{-A}\) by
Weaver 12. The domination of \(W_m(x)/\xi(x)\) by the individual target
density survives \(m\to\infty\), proving the limit. The positive limit is
the canonical-atom conclusion of the grade-profile theorem.

For any integer \(r\ge2\) let
\[
 H_{r,j}=\sum_{x\in A_j}(\lambda_j(x)/D_C)^r .
\]
Then \(H_{r,j}\uparrow\) from zero to one as \(j\) runs over the integers.
Indeed \(H_{r,j}\) is the probability that \(r\) independent samples from
the normalized row agree. Push the samples forward by \(U\) to see its
monotonicity, and use (4) for the endpoints. The differences
\(H_{r,j+1}-H_{r,j}\) form the probability law of the grade at the merger,
with a unit index shift: for independent two-sided histories of these row
marginals it is the probability that they first all agree at grade
\(j+1\). Such histories exist since the row marginals are consistent and
the spaces are countable. For pairs this gives the exact ordinary sum
\[
 \sum_{j\in\mathbb Z}\ \sum_{y\in A_{j+1}}
   \sum_{\substack{x<z\ \mathrm{in}\ A_j\\ Ux=Uz=y}}
                 \lambda_j(x)\lambda_j(z)=D_C^2/2 .                 \tag{5}
\]
All summands are nonnegative. The identity follows by expanding the
square of each summed parent mass and telescoping. Neither these merger
identities nor the finite-level limit (2) evaluate the peak in (2).
