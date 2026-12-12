# Quantitative separation of products on one ordinary trajectory

**Kernel-checked finite inequality.** Theorem
[OrbitProducts.gap](OrbitProducts.lean) starts with positive integer states of the shortcut map. It gives an explicit lower bound for a family of linear forms in their normalized logarithms. It uses [LogMoments.lower](LogMoments.lean), including a Taylor remainder from Mathlib. The application to multiplicative rank in §3 is written mathematics.

## 1. Separation

Use
\[
  x_{j+1}=(3^{e_j} x_j+e_j)/2,\quad e_j=x_j\bmod2,\quad
  Q_j=\sum_{i<j}e_i,\quad v_j=\frac{2^j x_j}{3^{Q_j}x_0},\quad
  D=3^{Q_n}x_0.
\]
Assume \(x_j\ge S\) for \(0\le j\le n\), with \(S>0,\ 2n\le S\).
Select any set \(I\subseteq\{0,\ldots,n\}\) on which the \(Q_j\) are **positive and distinct**. One can take one date after each odd departure. The normalization makes two dates in the same gap of halvings identical, so the distinction is essential.

Let \(t\ge1\) be an integer. For signed integers \(a_j\), not all zero, suppose
\[
           |a_j|<3^t,\qquad 4nt\,3^{nt}\sum_{j\in I}|a_j|\le S .
\]
Then in **natural** logarithms
\[
        \boxed{\displaystyle
        \left|\sum_{j\in I}a_j\log v_j\right|
                         \ge\frac{1}{2tD^t}.}                       \tag{1}
\]
The statement is effective and does not require an irrationality exponent, a closure condition, assumptions about growth or an outside conjecture. Its limitation is the available length n relative to the floor.

In particular, for \(m=|I|\) and
\[
                     4ntm\,3^{nt}(3^t-1)\le S,                    \tag{2}
\]
the \(3^{tm}\) products
\[
                    \prod_{j\in I}v_j^{d_j},\qquad
                      0\le d_j<3^t
\]
are all distinct and their logarithms are pairwise separated by (1). For example \(t=1\) already permits n within \(O(\log\log S)\) of \(\log_3 S\), from below. There is no requirement that m be large.

## 2. Where the separation comes from

Write \(2^j x_j=3^{Q_j}x_0+C_j\). On an even departure \(C_j\) stays fixed, while an odd departure replaces it by \(3C_j+2^j\). Thus \(C_j\) is prime to three after the first odd departure. Also
\[
 C_j+2^j\le3^j,\qquad 3^{Q_n-Q_j}C_j\le C_n,\qquad
                         S C_j\le j\,3^{Q_j}x_0 .
\]
For the last estimate use induction. The hypothesis gives \(C_j\le3^{Q_j}x_0\), so the new \(2^j S\) is at most \(2^j x_j\le2\cdot3^{Q_j}x_0\). The three bounds are checked in Lean.

Put \(c_j=-3^{Q_n-Q_j}C_j\). Now \(v_j=1-c_j/D\), with \(|c_j|\le B=3^n\), \(|c_j/D|\le E=n/S\le1/2\). The \(c_j\) have distinct three-adic valuations.

Here is the general argument in [LogMoments.lean](LogMoments.lean). If a form \(F=\sum a_j\log(1-c_j/D)\) had \(|F|tD^t<1/2\), then the integral moments
\[
                         M_h=\sum a_j c_j^h
\]
would be zero for \(1\le h\le t\). In fact, suppose all lower positive moments vanish. After multiplying the Taylor expansion through order h by \(hD^h\), the displayed form is \(-M_h\) up to an absolute error of at most
\[
       \sum |a_j|\frac{|c_j/D|^{h+1}}{1-|c_j/D|}\,hD^h
                       \le 2t B^t E\sum |a_j|\le1/2.
\]
The scaled form itself has magnitude less than \(1/2\), forcing \(|M_h|<1\). This proves the induction. In \(M_t\), choose the active index at which \(v_3(c_j)\) is least. Dividing through by its t-th power of three, all other terms are divisible by \(3^t\). So is the selected coefficient, contradicting \(0<|a_j|<3^t\).

## 3. Multiplicative rank in a short interval

Use **binary** logs in this section. The multiplicative rank of positive rationals is the dimension over the rationals of the span of their prime valuation vectors. Suppose (2) holds and \(m\ge1\). Put \(L=\log_2 x_0\), \(H=L+n\log_2 3+1\) and let r be the rank of the unnormalized states \(x_j,\ j\in I\). Then
\[
 \boxed{\displaystyle r+3\ \ge\
     \frac{mt\log_2 3}{\log_2(1+2m(3^t-1)H)} .}                  \tag{3}
\]
The normalized states have rank at most \(r+3\) by adjoining \(2,3,x_0\). Their numerators and denominators can be taken to be \(D-c_j,D\), both at most \(2^H\). Hence each product in §1 has each prime valuation in the interval \([-m(3^t-1)H,m(3^t-1)H]\). On a rational vector space of dimension at most \(r+3\), at most \(r+3\) prime coordinates suffice to distinguish all valuation vectors, by a nonsingular minor. Counting the possible integer coordinates proves (3).

For instance, take a family with \(L\to\infty\) and \(n=o(L/\log L)\). For every choice with \(m\to\infty\),
\[
                               r=(1-o(1))m .
\]
Indeed \(S=\lceil x_0/2^n\rceil\) is a valid floor, and one may take \(t=\lfloor L/(3(n+1)\log_2 3)\rfloor\), which is much larger than \(\log L\). This verifies (2) for large L and makes the denominator in (3) equal to \((1+o(1))t\log_2 3\). Thus almost all selected states can be retained in a multiplicatively independent subset. It is enough to have distinct positive **counts**, even if the increments of the counts have strong correlations.

## 4. An elementary estimate for even shorter intervals

In the preceding regime one can obtain **full** independence for a sufficiently short interval without using (1). If
\[
                  \log_2 S>(m-1)n\log_2 3
\]
then all the selected states are multiplicatively independent. For indices \(i<j\) in I, their common divisor divides the intervening carry \(C_{ij}\), which is positive because \(Q_j>Q_i\), and is less than \(3^{j-i}\). If \(\prod_{i\in I}x_i^{a_i}=1\) with some nonzero integer exponent, take i maximizing \(|a_i|\). For every prime p, its valuation in \(x_i\) is at most the sum of its valuations in the other states by the valuation relation. Truncating each summand at the valuation in \(x_i\) keeps this inequality. Thus
\[
                  x_i\mid\prod_{j\ne i}\gcd(x_i,x_j),
\]
contradicting the size assumption. This direct argument reaches lengths of order \(\sqrt{\log S}\) when \(m\) is comparable to n. The near-full rank in §3 extends to much longer intervals.

Neither estimate prevents a cycle whose states have many independent prime coordinates. The exponent bound in (1) cannot be removed by the moment argument.
