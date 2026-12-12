# Many changes are necessary in a very high Collatz climb

**Proposed quantitative theorem.** Use the positive integer shortcut map
\(T(x)=(3^e x+e)/2,\ e=x\bmod 2\).
Let S be the **least** period of a positive cycle and m its number of local minima, counting once around the cycle. Then
\[
                 \boxed{m\gg \log S\,\log\log S}                 \tag{1}
\]
for large S. This also holds with S replaced by the odd period. The estimate does not assume a positive solution other than the known cycle exists. It places no upper bound on m.

More generally cut a cyclic parity word of least period S into nonempty pieces, each a prefix of a repetition of some nonempty word of length at most P. Different pieces may use different repeating words. For every \(1\le P<S\), the number b of pieces satisfies
\[
              b\gg \log(S/P)\,\log\log(S/P)
                 \qquad(S/P\text{ sufficiently large}).          \tag{2}
\]
For instance a cycle built of circuits with odd valuation pattern
\((1,2)^u(2)^v\) has two such pieces per circuit at \(P=3\), from the binary patterns 110 and 10. There is no restriction of this sort on the cycle in (1).

The main input is [Evertse–Ferretti, Theorem 1.2 and (1.7)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=5), in the special case of coordinate forms and their sum. We use both the number and the multiplicative width of its exceptional intervals, without needing to locate even one of them. For the cycle consequence we also use a standard linear-forms estimate. The input about the forms and the quantitative argument below are outside Lean.

For context see [Simons–de Weger on m-cycles](https://www.impan.pl/shop/publication/transaction/download/product/82263?download.pdf), [the chain of minima](https://rstation.ai/problems/collatz/papers/206), [estimates for run growth](https://rstation.ai/problems/collatz/papers/277), and [scale localization in dimension two](https://rstation.ai/problems/collatz/papers/266). The fixed-size carry arguments in [RANK](../path/RANK.md) motivate the use of endpoints and a common list of small terms. Here the dimension can grow and we do not invoke the earlier Plücker estimates.

## 1. A uniform bound on the number of exceptional heights

Fix an integer \(k\ge1\). Call a power \(h=3^j,\ j\ge0\), exceptional at k if

* \(h\ge1024k^2\), and there exists \(2^h\le x<2^{h+1}\) with \(T^t x\ge2^h\) for \(0\le t\le 2h\),
* its first \(2h\) parities can be written as at most k periodic pieces with periods at most \(\lfloor h/(1024k^2)\rfloor\).

**Claim.** There are at most \(2^{256k}\) such h. This counts heights supporting **any** such start, independently of the path.

### A short sum with ordered exponents

Write \(L=2h,\ y=T^L x\), \(q_t\) for the number of ones before t, \(q=q_L\), and \(\gamma=\log_2 3\). For a binary word W of length d write \(a(W)\) for its number of ones and \(C(W)\) for the integer in the affine iterate \(2^{-d}(3^{a(W)}x+C(W))\). Thus
\[
 C(UV)=3^{a(V)}C(U)+2^{|U|}C(V),\qquad 0\le C(W)<3^d.
\]
The last inequality follows by domination by the all-ones word, for which \(C=3^d-2^d\).

A periodic piece starting at time t has the form \(W^s V\), where \(d=|W|\ge1,\ s\ge0\), and V is a prefix of W with \(l=|V|<d\). Put \(a=a(W),\ f=a(V)\) and \(c=C(W)/(3^a-2^d)\), whose denominator is nonzero. The contribution of this piece to the full carry is
\[
     c\,2^t 3^{q-q_t}+
       (C(V)-3^f c)\,2^{t+sd}3^{q-q_{t+sd+l}}.                 \tag{3}
\]
Indeed \(C(W^s)=c(3^{as}-2^{ds})\), and the displayed equation follows by composition. In particular the two boundary terms per piece retain nondecreasing binary exponents and nonincreasing ternary exponents throughout the list.

Put \(D=\prod |3^a-2^d|\) over the chosen pieces and \(p=\lfloor h/(1024k^2)\rfloor\). Multiplication by D clears all denominators. It gives
\[
    2^L D y=Z_0+\sum_{i=1}^{n-1}Z_i,\qquad
    Z_0=D3^q x,\quad Z_i=c_i2^{t_i}3^{u_i}.                      \tag{4}
\]
Here \(n\le2k+1\), \(0\le t_i\le L,\ 0\le u_i\le q-q_{t_i}\), and
\[
 D\le2^{2kp},\qquad |c_i|\le 2^{(2k+5)p}\le 2^{7kp}.
\]
For the latter use \(|c|\le3^d\), \(C(V)<3^l\), and \(3^f\le3^d\). Zero terms and zero subsums among the \(Z_i,\ i>0\), can be deleted until none remain. At least one such term survives since the input cannot make \(2h\) consecutive halvings above the floor.

No zero subsum can involve \(Z_0\). Indeed for every t in the window
\[
   2^t T^t x\le3^{q_t}x\exp(2h/(3\cdot2^h))\le 2\cdot3^{q_t} x .
\]
Thus \(2^{t_i}3^{u_i}\le 2^{1-h}3^q x\), and the sum of the absolute values of all the small terms is at most \(2k\,2^{7kp+1-h}3^q x<Z_0\).
In particular \(2\le n\le2k+1\), and the whole vector in (4) has **no nonempty zero subsum**. This is the reason we can work outside the exceptional subspace in the interval theorem.

### A finite list of weight systems

Use the ordinary absolute value and the 2-adic and 3-adic ones on the rationals, with \(|p|_p=1/p\). Take the n coordinate forms at infinity and 3. At 2 replace the first coordinate by the sum of all coordinates. These are independent systems as in (1.6) of Evertse–Ferretti.

Set \(a_i=t_i/h\) for \(i>0\), \(b_i=\gamma u_i/h\) and \(b_0=\gamma q/h\). Let \(A_i,B_i\) be the respective lower roundings to multiples of \(\tau=1/(8n)\), using \(B_0\) for the rounding of \(b_0\). The following numbers \(d_{iv}\) are upper bounds for \(h^{-1}\log_2|L_i^{(v)}(Z)|_v\).
\[
\begin{array}{c|ccc}
    &\infty&2&3\\ \hline
 0&1+B_0+3\tau &-2&-B_0\\
 i>0&A_i+B_i+3\tau&-A_i&-B_i
\end{array}                                                     \tag{5}
\]
For the real bounds note \(7kp/h\le 1/(8n)\) and \((1+2kp)/h\le 1/(8n)\). For the first form at 2 use (4). The remaining finite-place bounds follow from integrality of the coefficients. The total of all entries in (5) is \(-1+3n\tau=-5/8\).

Center each column at its mean \(\bar d_v\), and set
\[
      c_{iv}=(d_{iv}-\bar d_v)/16,\qquad
      Q=2^{16h},\qquad \delta=1/(32n).
\]
Every column now has sum zero. The sum of its three column maxima after centering and division is at most one, since before division the three ranges are bounded by 7, 2 and 4 respectively. This gives (1.5) of the interval theorem. At all other places use the ordinary maximum norm, at most one on the integer vector. The twisted height of (1.3) therefore satisfies
\[
  H_Q(Z)\le\prod_{v=\infty,2,3}2^{h\bar d_v}
       = 2^{-5h/(8n)}\le Q^{-\delta}.                          \tag{6}
\]

At fixed n there are at most \(2^{50n}\) tables. Indeed the \(A_i\) are nondecreasing in \([0,2]\), and the \(B_i\), including \(B_0\), are nonincreasing in \([0,4]\). Stars and bars bounds their numbers by \(2^{17n}\) and \(2^{33n}\). Independently rounding arbitrary unordered vectors would have cost an extra factor in the logarithm of this count.

### Counting large scales

For each table Theorem 1.2 gives a proper exceptional subspace T, and at most
\[
 M_{\rm EF}=\left\lfloor 10^5\,2^{2n} n^{10}\delta^{-2}
                  \log(6n\delta^{-1})\right\rfloor
\]
intervals of the form \([Q_l,Q_l^\omega)\), \(\omega=\delta^{-1}\log(6n)\). If \(Q\ge n^{1/\delta}\) and a vector outside T satisfies (6), Q must lie in one of these intervals. The exceptional subspace is defined by nonempty zero subsums by (1.7), so (4) is outside it. The height threshold holds since \(h\ge1024k^2\) and \(n\le 2k+1\).

One interval contains at most \(1+\log_3\omega\) of the values \(2^{16\cdot 3^j}\). For \(n\ge2\), use \(M_{\rm EF}\le2^{32n}\) and \(1+\log_3\omega\le2^{3n}\). For example bound \(10^5\) by \(2^{17}\), \(n^{12}\) by \(2^{12n}\), and \(\log(192n^2)\) by \(2^{3n}\) in the first estimate. The number of exceptional h is thus at most
\[
             \sum_{n=2}^{2k+1}2^{(50+32+3)n}\le 2^{256k}.
\]
The interval locations can remain unknown. The numerical factor here is loose, and is unsuitable for improving small-period searches.

## 2. Crossing a sequence of heights

Consider any finite path beginning at a value with binary logarithm A and attaining binary logarithm B, where \(B>A\). Cut its parity word into b pieces of periods at most P. For an integer \(k\ge1\), let
\[
 N_k(A,B,P)=\#\{j\ge0:\ A<3^j,\ 1024k^2 P\le3^j,\ 3^{j+1}\le B\}.
\]
Then
\[
          \boxed{ b\ \ge\ 1+k\big(N_k(A,B,P)-2^{256k}\big). }       \tag{7}
\]
To see this, for each listed \(h=3^j\) take the first arrival at or above \(2^{3h}\) and the **last** crossing from below \(2^h\) to at least \(2^h\) before that arrival. The state x just after the crossing satisfies \(2^h\le x<2^{h+1}\). The next \(2h\) steps remain at or above \(2^h\). Indeed for \(z\ge1\) we have \(T(z)+1\le(3/2)(z+1)\), and
\[
                  (3/2)^{2h}2^{h+1}<2^{3h}
\]
for \(h\ge2\). Thus the first upper arrival cannot occur within the window. The windows for different levels are disjoint, since the crossing used for the next level cannot predate the first arrival at that level. A substring of a periodic piece remains periodic with the same allowed period, by rotating its pattern. Each nonexceptional window must therefore contain at least k internal piece boundaries. Sum over windows to obtain (7).

For example, for any fixed P, the number of these pieces on a path from a fixed positive start to height \(2^B\) is \(\gg\log B\log\log B\). This conclusion concerns individual paths, including a hypothetical divergent one. B here is the binary logarithm of an actual state, not elapsed trajectory time.

## 3. From crossings to periods

First bound the length of a piece. In the notation of (3), define \(D_*=3^a-2^d\ne0\). If z is the entry state and w is the state after s complete copies of W, then
\[
              2^{ds}(D_* w+C(W))=3^{as}(D_* z+C(W)).             \tag{8}
\]
When \(s\ge1\), the factor on the right in parentheses cannot vanish. Its vanishing would give \(T^d z=z\) by the one-copy equation, contradicting \(d\le P<S\). Thus \(2^{ds}\) divides a nonzero integer of magnitude at most \(3^d(z+1)\). The same upper bound on \(2^{ds}\) is trivial for \(s=0\). For \(B=\log_2 x_{\max}\) the piece length is at most \(B+1+3P\). It follows that
\[
                        S\le b(B+1+3P).                          \tag{9}
\]

Next put \(A=\log_2 x_{\min}\). For the R odd steps in one lap the product identity and [Rhin's estimate in Simons–de Weger, Lemma 12](https://www.impan.pl/shop/publication/transaction/download/product/82263?download.pdf#page=11) give
\[
     \exp[-13.3(0.46057+\log R)]
          < S\log2-R\log3
          \le R/(3x_{\min}).
\]
It suffices here that \(A=O(1+\log S)\). One may also use any effective polynomial lower bound from linear forms in logarithms. In (7) follow the portion of one lap from the minimum to the maximum, allowing one extra piece from cutting a circular partition.

Write \(D=S/P\) and let D tend to infinity. If \(b\ge\sqrt D\), (2) already holds. Otherwise (9) gives \(B\ge P(\sqrt D-3)-1\). Also \(A/P\ll 1+\log D\) since \((\log P)/P\) is bounded. Consequently, with
\[
                 k=\left\lfloor\frac{\log_2\log_2 D}{512}\right\rfloor
\]
we have \(N_k(A,B,P)\ge(1/2-o(1))\log_3 D\), whereas \(2^{256k}\le\sqrt{\log_2 D}\). Formula (7) now proves (2). In particular, at \(P=1\) the circular word splits into \(2m\) constant runs. This proves (1).

The same conclusion holds for any nonconstant primitive circular parity pattern obtained by following a positive integer cycle. The least period assumption in (8) matters. Repeating a small cycle many times does not create longer primitive periods.

## 4. What remains

For a fixed period bound P, a prospective primitive cycle with b pieces must satisfy \(\log S\ll b/\log b\) and hence \(\log x_{\min}\ll b/\log b\). In particular, a **uniform** lower bound \(\log x_{\min}=\omega(b/\log b)\) on the proposed cycles would reduce that family to finitely many possible periods. An explicit bound on all survivors and a finite exclusion would still be needed. The argument above proves no such lower bound. For the two-branch problem this quantifies what a growing lower floor might accomplish in combination with [the finite tests](../dimer/SEARCH.md). It gives no contradiction for a cycle with many short runs.

## Formal scope

[Periodic.lean](Periodic.lean) proves the repeated-word formula, the two boundary terms before the common clock factors are applied, (8), and the divisibility and size inequality for a nonfixed one-copy action. [Mesh.lean](Mesh.lean) checks the rounding inequalities, total weight, centering bound and negative exponent calculation in (5)–(6). These are finite algebraic statements. The extraction from a positive trajectory, absence of a zero subsum, interval theorem, scale count and final asymptotics are written arguments. A shorter parity period d dividing S would yield a fixed point of an iterate of the positive-slope d-step affine map. Since that map is strictly increasing, the point would already be fixed by one copy, contradicting minimality of S.
