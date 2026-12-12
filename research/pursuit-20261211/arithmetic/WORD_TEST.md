# A short initial interval in a permutation of binary words

**Proposed written criterion for the full conjecture.** At length n
put
\[
     m=\max\{j\in\mathbb N:4^j3^n\le4^n\},\quad M=2^m,\quad N=2^{n+1}.
\]
For each subset \(W=\{i_1<\cdots<i_q\}\subseteq\{0,\ldots,n-1\}\)
form the least nonnegative residue
\[
            r(W)=\left[2^n-\sum_{j=1}^q2^{i_j}3^{-j}\right]_N ,
 \qquad C_n=\#\{W:r(W)<M\}.
\]
All inverses use the displayed power of two. Put h equal to the
density of positive starts not visiting 1. We propose the alternatives
\[
 \boxed{
 \begin{array}{ll}
     h=0 : & C_n/M\longrightarrow 1/2,\\
     h>0 : & \displaystyle\liminf C_n/M\ge 1/2+c_0 h^{3000/61}
 \end{array}}                                                        \tag{1}
\]
for an absolute, possibly ineffective, \(c_0>0\).
Any one counterexample implies \(h>0\), so even a subsequence with
\(C_n/M\le1/2+o(1)\) would suffice for universal convergence.
We have no proof of such a subsequence. The exponent is about 49.18.
It is useful because the gap is stated entirely in terms of the
total missing density, without selecting which components account
for that density.

The input has exactly m free low bits and all higher bits zero.
Testing the output requires a single bit at one specified time.
The two ingredients are the [single interval theorem](../pointwise/Pointwise63Critical.md)
and the [fixed floor estimate](BARRIER.md), both proposed written
results with outside inputs. For the related test over a window of
dates see [PR226 at beed887](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_c/MEAN_PARITY_IN_A_FIXED_DIFFUSIVE_WINDOW.md).

## 1. Exactly what is counted

Use \(T(2u)=u,\ T(2u+1)=3u+2\) and allow 0 here as a fixed
point. Set
\[
             A_W=\sum_{j=1}^q 2^{i_j}3^{q-j},\qquad s_W=3^q.
\]
For every \(x\ge0\),
\[
        s_W x+A_W\equiv2^n\pmod N                                  \tag{2}
\]
holds if and only if W gives the dates with odd input among the
first n steps and \(T^n x\) is odd. To verify the converse from
the congruence, the first parity of x must be the first word bit
because \(s_W\) is odd. Peel that bit, substitute \(2Tx\) for
\(3^{x\bmod2}x+(x\bmod2)\), cancel two and repeat. The last
condition is oddness. The same argument modulo \(2^n\) with
right side zero identifies the first n parities alone.

Equation (2) has precisely the solution \(r(W)\bmod N\) since
\(2^n s_W^{-1}\equiv2^n\bmod N\). Thus \(r(W)\bmod2^n\)
permutes all residues modulo \(2^n\), and
\[
               C_n=\sum_{0\le x<M}(T^n x\bmod2).                   \tag{3}
\]
[WordTest.lean](WordTest.lean) checks (2) in both directions and
the full finite sum identity for the double count of pairs
\((x,W)\) satisfying (2). It uses arbitrary n and M, without an
asymptotic condition. The argument above identifies the pairs
with the selected subsets when \(M\le N\).

## 2. Tracking the loss at the midpoint

Write E for the escaping starts, with density \(h_E\), and A for
the starts reaching a nontrivial cycle, with density \(h_A\). Then
\(h=h_E+h_A\). Take \(X\) depending on n with
\(\ln X=cn+O(1)\), \(c=\ln(2/\sqrt3)\). We claim that
\[
 \liminf_n \frac1X\sum_{X\le x<3X}(2(T^nx\bmod2)-1)
                   \gg h_A+h_E^{3000/61} .                          \tag{4}
\]
The component of 1 contributes zero in the limit. Other periodic
components together contribute at least \(h_A/7\), by
[the periodic component limit (15)](../pointwise/Pointwise63Critical.md)
with \(p=1/2\), and [the period estimate](LowerTail.lean).

For E nonempty let R be its least start. R must be odd. Taking its
next odd state gives an odd z prime to three in E with \(R\le z\le2R\),
since an odd departure followed by any halvings removes any factor
of three. Here \(z\ge5\), as \(1,2,3,4\) all reach 1.
Every path of E stays above \(R-1\). Thus
[the fixed floor estimate (2)](BARRIER.md) gives
\[
                     h_E\ll R^{-61/1000}.                           \tag{5}
\]
We show the escaping part of (4) is \(\gg z^{-3}\), which suffices
by (5). We detail the dependence, as the original strict bound
allowed all constants to depend on the component.

Use [§§4–5 of the single interval proof](../pointwise/Pointwise63Critical.md#4-the-sharp-weight-inequality-for-escape).
Choose \(4\le e\le9\) with \(2^e z\equiv4\bmod9\), possible since
2 has order six, and use
\(\delta=2^{-e},\ y=(2^e z-1)/3,\ \eta=2^{-14}\).
At each date \(\tau\) between \(n-(17/16)\sqrt n\) and \(n-\sqrt n\)
seek q with
\[
     2/(z-\delta/3)<Y/X<2/(z-2\delta/3),\qquad Y=2^\tau/3^q .
\]
For fixed z the limiting proportion of dates with such q is the
arc length
\[
     \frac{\ln((z-\delta/3)/(z-2\delta/3))}{\ln3}\gg1/z
\]
by the irrational rotation in that proof. The implicit constant is
absolute. In particular \(\gg\sqrt n/z\) dates work for all
sufficiently large n, with onset allowed to depend on z.
For each, \(|\tau-2q|=O(\sqrt n)\) with absolute constant as soon
as \(\sqrt n\) dominates \(\ln z\) and the bounded shift in \(\ln X\).
The clocks \((\tau-e,q-1)\) obey the same estimate.

Use [the two local counts](LOCAL.md) in the ranges
\((Y(z-\eta),Yz)\) and \((3\delta Y(y-\eta),3\delta Yy)\).
Each gives \(\gg X/(z\sqrt n)\) starts with an **absolute** constant,
since \(\eta\) is fixed, \(\delta\ge2^{-9}\), and the clocks are
in the preceding fixed central range. All agree at z at the
specified time. The groups lie on opposite sides of \(2X\)
with \(|x/X-2|\gg1/z\) by the [cleared separation](../pointwise/Pointwise63Critical.lean).
They satisfy the cutoff used in the proof of (17) there.
Different dates have disjoint inputs. At each date one of the groups
contributes an excess of at least a constant times \(1/(Xz)\)
per member in the sum \(B_n^*\) of that proof. Hence
\[
       \liminf B_n^*\gg
         (\sqrt n/z)\,(X/(z\sqrt n))\, (1/(Xz))=z^{-3},
\]
where the product on the right records the three factors before
taking the limit. By (17) this gives the claimed gain. This proves
(4) with a lower bound independent of any fixed shift of the scale.

## 3. From a factor of three to the first M integers

The definition of m gives \(cn-\ln2<\ln M\le cn\).
Partition the positive starts below M into
\([M/3^{j+1},M/3^j)\), \(j=0,1,\ldots\). Every fixed finite
collection satisfies the scale hypothesis of (4). The sum over
the first J intervals, divided by M, has limit inferior at least
a constant times \((1-3^{-J})(h_A+h_E^{3000/61})\).
The remaining starts and zero cost at most \(3^{-J}+o(1)\) in
absolute value. Let J grow, and use
\(h_A+h_E^{3000/61}\gg(h_A+h_E)^{3000/61}\). When \(h=0\)
the [same interval theorem](../pointwise/Pointwise63Critical.md)
gives a limit of zero for each signed term. This proves (1) by (3).

## 4. The remaining signed sum

Let \(\mathrm e(t)=\exp(2\pi\mathrm i t)\). Finite Fourier inversion
also expresses the exact test as
\[
 \frac{C_n}M=\frac12-\frac1{MN}
 \sum_{\substack{1\le k<N\\ k\ {\rm odd}}}
 \left(\sum_{W}\mathrm e(-k A_W s_W^{-1}/N)\right)
 \left(\sum_{0\le x<M}\mathrm e(-kx/N)\right).                       \tag{6}
\]
Indeed the transform of the point at \(r(W)\) contributes
\((-1)^k\) times the indicated word phase. The even nonzero
frequencies vanish because the word residues permute the shorter
period. The zero frequency gives one half. Frequencies pair with
their negatives, giving a real answer. The unresolved step in
this formulation is a nonnegative limit superior of the sum in
(6) after division by MN. A separate bound on each fixed low
frequency alone would not justify summing all the terms.
