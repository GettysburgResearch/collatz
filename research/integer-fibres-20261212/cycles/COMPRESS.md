# Two-norm compression of a sum mask

**Proposed written result with a general finite Lean lemma.**
We can obtain small Fourier *first* moments in the rank test on the
short interval itself. The construction uses a positive convolution
to cover each legal target. A matching at a fixed target can be
compressed without losing the mass required **at that target**.

Use precisely the strict cycle assumptions (1) in
[RANK_MASK](RANK_MASK.md), with least odd period p and minimum s.
Write
\[
  n=\lfloor 2.52\log_3 p\rfloor,\quad Q=3^n,\quad
  m=3^{\lceil\log_3 p\rceil},\quad L=Q/m,\quad
  K=\lfloor L/100\rfloor,\quad \Delta=Q/s,\quad e(t)=e^{2\pi\mathrm i t}.
\]
There is a nonnegative array \(b_j\) for \(0\le j<L\), specified
below from a winding calendar and a word of centers, and a shift c,
such that for
\[
               W(k)=\left|\sum_{0\le j<L} b_j e(kj/L)\right|^2
\]
one has
\[
     W(0)<p^{1.517},\qquad
     K^{-1}\sum_{1\le k<K} W(k)\ll p^{0.471}.                      \tag{1}
\]
At the same time, writing \(S(k)=\sum_{0\le r<p}e(2sk\,2^{r/p}/Q)\),
\[
                 \frac1K \sum_{1\le k<K}W(k)|S(k)|
                           \gg p/\log p.                           \tag{2}
\]
In particular, this gives a large value of the **complete
unweighted** rank sum, of order at least
\(p^{0.529}/\log p\). There must be \(\gg p^{0.003}/\log p\)
different such frequencies, with a suitable implied constant.

Also, one of the two alternatives (3) of RANK_MASK holds with this
W and K, using the same set
\(\mathcal R=\{(l,k,k'):\ 0<|l|<p,\ 1\le k,k'<K,\
                    |k-2^{l/p}k'|\le\Delta\}\):
\[
  \frac1K\sum_{1\le k<K} W(k)^2\gg\frac{p^2\Delta}{(\log p)^2}
  \quad\text{or}\quad
  \frac{1}{|\mathcal R|}\sum_{(l,k,k')\in\mathcal R} W(k)W(k')
                         \gg\frac{p}{(\log p)^3}.                  \tag{3}
\]
In the second case there is a power excess over the product of
the *short* independent means by (1).

## 1. Compression of a matching

Use a finite set X with nonnegative weights \(a_x\) and any binning
map \(\pi:X\to C\), with C finite. Put
\[
                     b_j=\left(\sum_{\pi x=j}a_x^2\right)^{1/2}.
\]
Then \(\sum b_j^2=\sum a_x^2\) and \(\sum b_j\le\sum a_x\).
Suppose a set of ordered pairs \((x,y)\in E\subseteq X^2\)
forms a matching between the left and right copies of X. If a set G
of ordered bin pairs contains \((\pi x,\pi y)\) for all
\((x,y)\in E\), then
\[
                 \sum_{(x,y)\in E} a_x a_y
                    \le\sum_{(j,l)\in G} b_j b_l .                 \tag{4}
\]
Indeed for each fixed bin pair, apply Cauchy to the matching.
The left and right square sums are at most the full square sums
in those two bins. This argument applies separately for every
target. For instance, with injective positions in an abelian
group, all pairs giving one fixed sum form a matching. Taking many
different target sums together need not give a matching.

## 2. A convolution covering the targets

Use the calendar, pairing of winding-one dates and coefficients
\(d_i\) in RANK_MASK §1. There is one calendar on at least
\(p/(n+1)\) endpoint ranks, called I. Up to a translation \(c_0\)
the corresponding integer lifts \(Y_r\) satisfy
\[
        Y_r\equiv c_0+\sum_i d_i w_i(r)\pmod Q,\qquad
        w_i(r)\in D_i,\qquad D_i=\{0,1\}\ \text{or}\ \{0,2,5\}
\]
on the singleton and pair letters respectively. Use \(n_2,n_3\)
for the numbers of letters with alphabet sizes 2 and 3.
Let \(\gamma=\log_2 3\), so that
\(n_2=(2\gamma-3)n+O(1)\) and \(n_3=(2-\gamma)n+O(1)\).

Choose centers \(z_i\) independently uniformly in \(D_i\).
For any fixed word w, assign \(x_i=w_i,y_i=z_i\) or
\(x_i=z_i,y_i=w_i\) by a fair coin independently on every letter.
For either x or y let \(N_a\) count the letters of size a at which
that word differs from the center. Keep only words satisfying
\[
          |N_2-n_2/4|\le n^{2/3},\qquad
          |N_3-n_3/3|\le n^{2/3}.                                 \tag{5}
\]
For each w both words pass with probability \(1-o(1)\) by the
variance bound for sums of independent indicators. Averaging first
over centers, we can fix one center word for which at least half
the ranks of I have conditional pass probability at least \(1/2\).
Call the resulting set \(I'\).

Let X be all words satisfying (5) and set
\[
            a_x=2^{-N_2(x)-N_3(x)},\qquad
            t(x)=\sum_i d_i x_i\bmod Q .
\]
Fix \(r\in I'\) and take the ordered pairs in X produced by the
coin assignments for its word. They form a matching. Indeed,
\(y_i=w_i(r)+z_i-x_i\) and the same formula recovers x from y.
The probability of any such ordered pair before conditioning on
passing is exactly \(a_xa_y\). This follows since at each
nontrivial trial exactly one word differs from the center and the
pair records the coin. Moreover
\[
      t(x)+t(y)+c\equiv Y_r\pmod Q,\qquad
                        c=c_0-\sum_i d_i z_i.
\]
Use the representative \(0\le t(x)<Q\) and
\(\pi(x)=\lfloor t(x)/m\rfloor\) in §1. Then (4) gives for each
\(r\in I'\)
\[
    \sum_{\substack{0\le j,l<L\\
         |m(j+l)+c-Y_r|_Q\le2m}} b_j b_l \ge1/2,                 \tag{6}
\]
where \(|\cdot|_Q\) is distance to the nearest multiple of Q.
The real sign of the rounding error does not matter.

## 3. Costs and sampling

With binary logs, the binomial bound on the number of words in
(5) gives
\[
 \log_2|X|\le n_2(2-3\gamma/4)+n_3(\gamma-1/3)+o(n).
\]
Here the pair letter has two choices off its center. All retained
weights satisfy
\(\log_2 a_x=-n_2/4-n_3/3+o(n)\).
Consequently
\[
\begin{aligned}
 \log_2\sum b_j^2
    &\le n_2(1.5-0.75\gamma)+n_3(\gamma-1)+o(n)
        <0.471\log_2 p,\\
 \log_2\Big(\sum b_j\Big)^2
    &\le n_2(3.5-1.5\gamma)+n_3(2\gamma-4/3)+o(n)
        <1.517\log_2 p.
\end{aligned}
\]
This proves (1), since
\(\sum_{0\le k<L}W(k)=L\sum b_j^2\) by finite orthogonality
and \(L\asymp K\). Compression has made this exact equality relevant
to a frequency interval of length just \(\asymp Q/p\).

For \(F_K(t)=K^{-1}|\sum_{0\le i<K} e(it)|^2\) use
\[
       f(v)=\frac4K\sum_{j,l} b_j b_l
                 F_K((v-m(j+l)-c)/Q).
\]
This function is nonnegative. By (6) one has \(f(v)\ge1\)
whenever \(|v-Y_r|\le6p\) for any \(r\in I'\), since
\((2m+6p)K/Q<1/8\) and \(F_K\ge K/2\) on that arc.
Its Fourier coefficients in \(e(kv/Q)\) have magnitude at most
\(4W(k)/K\) for \(|k|<K\), vanishing elsewhere.
In particular the constant term is \(o(1/\log p)\) by (1).

Use \(|Y_r-2s\,2^{r/p}|\le4p\) from RANK_MASK §1. Summing
\(f(2s\,2^{r/p})\) over *all* ranks gives a lower bound
\(|I'|\gg p/\log p\). Expansion now gives (2). Frequencies
with \(|S(k)|\) below a small constant times
\(p^{0.529}/\log p\) contribute at most half this bound by (1).
Using \(W(k)\le W(0)\), \(|S(k)|\le p\) for the rest gives the
stated count since \(K\asymp p^{1.52}\).

Finally apply RANK_MASK §§2–3 to f. The same lower bound on the
shifted rank average holds on the required intervals, now with
the ranks of \(I'\). The coefficient bound changes by just a
constant factor. Both counting estimates depend only on
\(K\asymp Q/p\). This proves (3).

## Checks and scope

[Compress.lean](Compress.lean) proves conservation of the square
sum and (4) for general bin maps and matchings, and checks the
two numerical cost estimates using \(1.5849<\gamma<1.5850\).
Lean 4.36.0 with Mathlib and warnings as errors reports only
propext, Classical.choice and Quot.sound among the printed axioms.
The probabilistic, cycle and Fourier arguments are written.
The expanded alphabet version of this approach grew out of
the joint investigation of positive convolution masks.

The weighted incidences, and the large values in (2), remain
possible under the estimates here. The result does not exclude
a cycle.
