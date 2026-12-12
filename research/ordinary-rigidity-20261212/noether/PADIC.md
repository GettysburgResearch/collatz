# A digit proof of a p-adic Rényi dimension formula

This is a proposed proof. The motivating real theorem is Shmerkin's
[formula for self-similar measures under exponential separation](https://arxiv.org/abs/1907.07121).
The argument here proves the p-adic version below directly. It uses a
finite-group variational identity and the fact that a nonzero *first*
digit generates the entire cyclic group of a digit block.

## 1. Statement

Take a prime \(p\), logarithms to base \(p\), and \(q>1\). Use \(H\)
for Shannon entropy, \(D\) for relative entropy, and
\[
  S_q(\eta)=\sum_a\eta(a)^q,\qquad
  H_q(\eta)=-\log S_q(\eta)/(q-1),\qquad q'=q/(q-1).
\]
For a probability \(\mu\) on \(\mathbb Z_p\) let \(\mu_m\) be its
law modulo \(p^m\). Suppose
\[
  X\ \overset d=\ a_I+p u_I X',\qquad X,X'\sim\mu,
\]
where \(I\) is independent of \(X'\), with finite or countable law
\(\pi\), \(a_i\in\mathbb Z_p\), and \(u_i\in\mathbb Z_p^\times\).
Write \(a_w+p^n u_w x\) for the composition for a word \(w\) of
length \(n\), first letter outermost. Suppose for some fixed integer
\(B\ge2\), for all sufficiently large \(n\) there are good words
of total probability \(1-O(p^{-2n})\) with

* at most \(p^{o(n)}\) different \(u_w\);
* distinct pairs \((u_w,a_w\bmod p^{Bn})\) on good words.

Then
\[
 \boxed{\quad \lim_{m\to\infty}m^{-1}H_q(\mu_m)
                  =\min(1,H_q(\pi)).\quad}                         \tag{1}
\]
In particular \(\max_x\mu_m(x)=p^{-m\min(1,-\log\max_i\pi_i)+o(m)}\).
For the upper bound on mass, use \(S_q(\mu_m)^{1/q}\) at arbitrarily
large fixed \(q\), then let \(q\to\infty\). The uniform mass and a
largest-probability word supply the converse bounds.

## 2. Localizing the variational principle

All variables in this section are finite. If \(Z=f(X,Y)\) has
law \(\zeta\) under reference probability \(\mu_0\times\nu\), then
\[
 H_q(\zeta)=\min_P\big[H_P(Z)+q'D(P\Vert\mu_0\times\nu)\big].        \tag{2}
\]
Indeed disintegrate over \(Z\), take the reference conditionals,
and minimize over its law \(R\). The excess over \(H_q(\zeta)\) is
\((q'-1)D(R\Vert\zeta^q/S_q(\zeta))\). The same identity holds for
one variable.

Take \(\mu_0=\mu_m\), \(\nu\) arbitrary on \(\mathbb Z/p^m\), and
\(Z=X+Y\) in this cyclic group. Use a minimizing \(P\) in (2) and
henceforth take all entropies under \(P\) unless indicated. Since
\(H(Z\mid Y)=H(X\mid Y)\), the objective is
\[
 H(X)+q'D(P_X\Vert\mu_m)+q'D(P_Y\Vert\nu)
              +(q'-1)I(X;Y)+I(Z;Y).                                 \tag{3}
\]
Partition the digits into consecutive blocks, starting at the units,
writing \(X_i,Y_i,Z_i\) for the corresponding block values. Let
\(W_i=(X_{<i},Y_{<i})=(Z_{<i},Y_{<i})\) up to bijection. Conditional
on \(W_i\), \(Z_i\) is \(X_i+Y_i\) plus a fixed carry in the block's
cyclic group. Let \(\lambda_i\) be the conditional law for the block
of \(X\) given \(X_{<i}\) under the *reference* \(\mu_m\). Write
\[
 F_i=H(P_{X_i\mid W_i})+
                  q'D(P_{X_i\mid W_i}\Vert\lambda_i)
\]
as a random variable depending on \(W_i\). Then (3) is at least
\[
 q'D(P_Y\Vert\nu)+\sum_i
 \big[\mathbb E F_i+(q'-1)I(X_i;Y_i\mid W_i)+I(Z_i;Y_i\mid W_i)\big].
                                                                    \tag{4}
\]
To see this, replacing the conditioning on \(X_{<i}\) by \(W_i\)
in the first two terms of (3) costs exactly
\((q'-1)\sum_i I(X_i;Y_{<i}\mid X_{<i})\).
The chain rule for \(I(X;Y)\) pays this and the displayed local
terms for \(X,Y\). The same chain rule lower bounds \(I(Z;Y)\)
by the remaining local terms.

For a block of length \(l\), \(\lambda_i\) is a mixture of
translations of unit multiples of \(\mu_l\). Indeed reveal the
initial letters through the lower digits, after which the rest is
independent. Hence \(S_q(\lambda_i)\le S_q(\mu_l)\) by convexity,
and
\[
                         F_i\ge H_q(\lambda_i)\ge H_q(\mu_l).         \tag{5}
\]
The same conditional bound gives superadditivity of \(H_q(\mu_m)\)
by splitting \(S_q\) at a prefix. Thus the limit \(\alpha\) on the
left of (1) exists, is a supremum, and is at most the proposed right
side since the first \(m\) letters determine \(X\bmod p^m\).

## 3. Flattening below full dimension

Suppose \(\alpha<1\). For each \(0<\sigma<1\), there is
\(\epsilon>0\) such that for all large \(m\),
\[
 H_q(\nu)\ge\sigma m\quad\Longrightarrow\quad
 H_q(\mu_m*\nu)\ge H_q(\mu_m)+\epsilon m.                          \tag{6}
\]
Otherwise there is a subsequence with the difference \(o(m)\).
By (3) and (2) for one variable, along this subsequence
\[
 I(X;Y)+I(Z;Y)+D(P_Y\Vert\nu)=o(m),\qquad
 H(Y)\ge H_q(\nu)-q'D(P_Y\Vert\nu)\ge\sigma m-o(m).
\]
In particular the sum of the individual digit entropies of \(Y\)
conditional on *both* lower prefixes is at least \(\sigma m-o(m)\),
since the extra conditioning costs at most \(I(X;Y)\).

Fix a block length \(l\), large enough that
\[
              H_q(\mu_l)/l>\alpha-\sigma(1-\alpha)/32.
\]
Among the \(l\) offsets of the length-\(l\) partition (with short
end blocks), choose one for which the full blocks have first-digit
conditional entropy of \(Y\) averaging at least \(\sigma-o(1)\).
This follows by summing over offsets, ignoring at most \(l-1\)
possible starting positions. Over full blocks and their histories,
at least a fraction \(\sigma/3\) have first-digit entropy at least
\(\sigma/2\), for large \(m\). The two local mutual informations in
(4) are \(o(1)\) on average by the chain rule.

Here is the finite-group observation. For a joint law of \(A,B\)
on \(\mathbb Z/p^l\), if \(H(B\bmod p)\ge\sigma/2\) and both
\(I(A;B)\) and \(I(A+B;B)\) vanish, the law of \(A\) is invariant
by differences of support points of \(B\). One such difference is
a unit, so \(A\) is uniform. By compactness and continuity, when
both informations are sufficiently small, \(H(A)\ge (1+\alpha)l/2\).
This applies at each history, since the fixed carry is harmless.
Consequently at least a fraction \(\sigma/4\) of full blocks and
histories have \(F_i\ge (1+\alpha)l/2\). Using (5) elsewhere in
(4) now gives a limiting lower bound for \(H_q(\mu_m*\nu)/m\)
strictly larger than \(\alpha\), a contradiction.

## 4. Using separation

Suppose \(\alpha<\min(1,H_q(\pi))\). Separate the bad words,
whose subprobability contributes at most \(O(p^{-2n})\) in
\(\ell^q\) norm. For good words first fix \(u_w=u\) and
\(r=a_w\bmod p^n\), using the representative \(0\le r<p^n\).
Let \(b_{u,r}\) be the subprobability mass of the resulting group.
Use only nonempty groups. With \(m=(B-1)n\), let \(\nu_{u,r}\)
be the conditional probability law of
\(u^{-1}(a_w-r)/p^n\bmod p^m\). Then
\[
 \sum_{u,r} b_{u,r}^q\le S_q(\mu_n),\qquad
 \sum_{u,r} b_{u,r}^q S_q(\nu_{u,r})\le
                                  p^{-(q-1)n H_q(\pi)}.             \tag{7}
\]
The second inequality uses the injectivity hypothesis, summing the
\(q\)-th powers of the original word weights.

Choose \(\sigma>0\) so small that
\(\sigma(B-1)<H_q(\pi)-\alpha\) and \(\sigma<1\). For
\(H_q(\nu_{u,r})<\sigma m\), the second bound of (7) shows that
the sum of \(b_{u,r}^q\) is exponentially smaller than \(S_q(\mu_n)\).
For all other groups (6) gives exponential saving in
\(S_q(\mu_m*\nu_{u,r})\) versus \(S_q(\mu_m)\), and for any group
convolution cannot increase \(S_q\). Thus
\[
 \sum_{u,r} b_{u,r}^q S_q(\mu_m*\nu_{u,r})
                        \le p^{-\Omega(n)} S_q(\mu_n) S_q(\mu_m).
\]
This is the sum of the \(q\)-energies of the separate groups at
precision \(Bn\), since translations and multiplication by units are
isometries. Different \(r\)'s have disjoint supports, and combining
different \(u\)'s costs at most \(p^{o(n)}\) by Hölder. Restoring
the bad words by the triangle inequality contradicts
\(H_q(\mu_{Bn})=\alpha Bn+o(n)\). This proves (1).

## 5. Geometric Syracuse laws

For \(0<\theta<1\) take independent positive geometric \(G_i\)
of success probability \(\theta\), \(D_j=\sum_{i\le j}G_i\), and
\(Y=\sum_{j\ge1}3^{j-1}2^{-D_j}\) in \(\mathbb Z_3\). Here
\(a_i=u_i=2^{-i}\) for \(i=G_1\). Word sums \(D_n\le Cn\) give
the good set for a sufficiently large constant \(C=C(\theta)\)
by exponential Markov. At fixed \(D_n=t\),
\[
        2^t a_w=\sum_{j=1}^n 3^{j-1}2^{t-D_j}
\]
is an integer between zero and \(3^n2^t\), and determines the
word. Indeed its 2-adic order gives \(t-D_n\), and successively
subtracting the known terms from last to first recovers all
exponents. Hence \(B>1+C\log_3 2\) suffices. In particular
\[
 \lim_{m\to\infty} H_q(Y\bmod 3^m)/m
   =\min\left(1,\frac{\log_3((1-(1-\theta)^q)/\theta^q)}{q-1}\right),
 \qquad
 \max_y\Pr(Y\equiv y\bmod3^m)=\max(1/3,\theta)^{m+o(m)}.           \tag{8}
\]
The first formula is a dimension statement. It does not assert
bounded density or absolute continuity at full dimension.

For \(t\ge n\), let \(A(t,n;y)\) count ordered choices of \(n\)
positive gaps with sum \(t\) and indicated residue \(y\bmod 3^n\).
At \(\theta=1/3\) this yields the uniform estimate
\[
                         A(t,n;y)\le(3/2)^{t-n}\,3^{o(n)}.           \tag{9}
\]
At any fixed \(\theta\le1/3\) the same argument bounds it by
\((3\theta)^{-n}(1-\theta)^{n-t}3^{o(n)}\).

## 6. Fixed multiple-digit contractions

The proof also gives (1), with \(H_q(\pi)/r\) in place of
\(H_q(\pi)\), for \(X=a_I+p^r u_I X'\), where the positive integer
\(r\) is fixed. The same conclusion for maximal mass uses
\(-(\log\max_i\pi_i)/r\). Assume the good-word hypotheses with
precision \(Brn\) and exceptional probability \(O(p^{-2rn})\).

To check this, count bundles of \(r\) digits as one step in
Sections 2–4, working only modulo \(p^{rm}\). Then all entropies
are measured in base \(p^r\), all separation and error exponents
use this base, and (5) holds on these aligned partitions. In Section
3, positive first-bundle entropy for \(B\) gives a support
difference of valuation at most \(r-1\). Invariance under it implies
\(H(A)\ge l-(r-1)/r\) for a block of \(l\) bundles. Take \(l\) large
enough also that this last lower bound is strictly above
\((1+\alpha)l/2\); the same compactness argument applies. Finally
intermediate precisions follow by monotonicity of Rényi entropy,
squeezed between the neighboring aligned precisions.
