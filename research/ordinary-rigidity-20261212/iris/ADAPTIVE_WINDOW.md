# Waiting times and harmonic weights for a fixed word near the low end

**Proposed theorem.** Write \(x_{t+1}=T(x_t)\), where \(T\) sends an even integer to its half and a positive odd integer to \((3x+1)/2\). Put \(L_t=1+\lfloor\log_2 x_t\rfloor\) and \(H_r=\sum_{m=1}^r1/m\). Fix a nonempty binary word \(W\). There is a constant \(C_W\) such that all the following assertions hold for every integer \(A\ge0\).

Set \(B=2A+C_W\). Suppose \(x_t\ge2^B\) for \(0\le t\le N\). Count as a hit an odd departure containing \(W\) wholly in positions \([A,B]\) of its binary expansion, read from high to low and numbered from zero at the right. Let \(J\) count the hit dates before \(N\).

* If \(J=0\), then \(N\le4L_0\).
* Without any restriction on \(J\),
  \[
    \boxed{\displaystyle
       \sum_{t<N}\frac1{L_t}+4(H_{L_N}-H_{L_0})\le24J+18 .}       \tag{1}
  \]
  The weight on the left uses the actual size of each individual state. For example, on a cycle above the floor the number of hits in one period is at least \(\frac1{24}\sum 1/L_t\) over that period. Apply (1) to many periods and divide by the number of repetitions.
* With the additional arithmetic input from [PR229, Pointwise63Intervals](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/pointwise/Pointwise63Intervals.md), the rate in [Pointwise63Frequency](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/pointwise/Pointwise63Frequency.md) holds with the narrower band here. For fixed \(A,W\), as \(R=N/\log_2(x_0+1)\to\infty\),
  \[
                J\ge (1/3200-o(1))\log_2 R\,\log_2\log_2 R .       \tag{2}
  \]
  In particular the corresponding asymptotic lower bound with \(N\) in place of \(R\) holds along every escaping positive integer trajectory, by starting after its last visit below the fixed floor.

The earlier proof of (2) used \([A,3A+O_W(1)]\). Its estimate on every complete sliding window is enough to pay for a *single* exponent budget on each edge. This is the change in the proof below. The waiting time and (1) are elementary consequences of the resulting decomposition, independent of the arithmetic interval theorem. None of these conclusions forces an exact residue or excludes an escape.

## 1. A moving rounding precision

Use the finite circle test in [TRIANGLES, Section 4](TRIANGLES.md). As there, take the open dyadic interval for \(1W\) to ensure a genuine occurrence. With the compact set in that proof enlarged to \(\|Dz\|\ge1/8\), the same proof gives integers \(D\ge1\), \(M\ge |W|+1\) and \(\rho>0\) such that for every real z,
\[
 \|Dz\|\ge1/8\ \Longrightarrow\
 \text{some } 2^u3^v z\pmod1,\quad 0\le u,v\le M,
 \text{ lies in the interval with margin }>\rho .
\]
Here the norm denotes distance to the nearest integer. Let \(l=|W|\), \(n=M+1\). Choose a constant \(a_0\ge M+l+1\) with \(D\le2^{a_0}\) and \(2^{M-a_0}3^M<\rho\).

We recall exactly the sliding-window estimate used from [Pointwise63Slide, Sections 1–3](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/pointwise/Pointwise63Slide.md) and [Pointwise63Frequency, Section 1](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/pointwise/Pointwise63Frequency.md). Take
\[
  F=2\cdot3^n,\quad U=F+l+2(n+1)+1,\quad Q=A+F+l+8n,
  \quad E=Q+nU=A+E_0.
\]
Choose \(C_W\ge\max(30(n+1),a_0+E_0+3,E_0+U)\), so \(B+1\ge Q+(n+1)U\). List the odd departure dates of a hit-free interval as \(d_0<\dots<d_{r-1}\). Write \(y_j=x_{d_j}\), \(e_j=d_{j+1}-d_j\) and \(S(j,k)=d_{j+k}-d_j\) whenever defined. Then
\[
          2^{e_j}y_{j+1}=3y_j+1.
\]
If \(i\) is the first index with \(S(i,n)\le8n\), every subsequent complete window satisfies \(S(j,n)\le E\). Indeed the cited crossing lemma forces \(S(j,n+1)<Q\) whenever \(S(j,n)\le Q+nU\) and the added exponent is at least \(U\). Otherwise the added exponent is below \(U\). Maintaining the upper bounds \(Q+kU\) on every suffix of k exponents proves the assertion by induction. The cited Std proof is `Pointwise63.Frequency.finite_windows`.

At each of these complete windows put
\[
                    a_j=A+a_0+S(j,M).
\]
Then some integer \(V_j>0\) satisfies
\[
                     |Dy_j-2^B V_j|\le 2^{a_j}.                   \tag{3}
\]
For each \(a_j\le k\le B\), consider \(z=y_j/2^k\). For every \(v\le M\), expand the next v odd steps to get
\[
 2^{S(j,v)} y_{j+v}=3^v y_j+C,\qquad 0\le C<2^{S(j,v)}3^v .
\]
The inequality follows by summing distinct powers of two with coefficients bounded by \(3^v\). Thus for \(u\le M\), the fraction of \(y_{j+v}\) at cut \(k-u-S(j,v)\) differs on the circle from \(2^u3^v z\) by less than \(\rho\). All \(l+1\) tested bits are in the prescribed band. The absence of a hit forces \(\|Dy_j/2^k\|<1/8\). Nearest integers at consecutive cuts therefore double exactly on moving downward. The nearest integer at cut B is positive by the floor on \(x\), and reading the approximation at cut \(a_j\) proves (3).

The two exponents that matter on the edge \(j\to j+1\) satisfy
\[
   a_j\le A+a_0+E,\qquad
   e_j+a_{j+1}=A+a_0+S(j,M+1)\le A+a_0+E .                    \tag{4}
\]
In particular
\[
 2^B |2^{e_j}V_{j+1}-3V_j|
 \le D+3\cdot2^{a_j}+2^{e_j+a_{j+1}}
 \le D+4\cdot 2^{A+a_0+E}<2^B.
\]
So the high parts align exactly. Using a fixed worst-case error exponent at every date would charge a second copy of E here.

## 2. Three pieces and the waiting time

Call a piece sparse if the number of odd departures on each subinterval of v raw steps is at most \(v/8+n+1\). If the index i above does not exist, the whole hit-free interval is sparse. Otherwise the prefix before \(d_i\) and the suffix from \(d_{r-1-n}\) on are sparse. For the prefix, every n consecutive gaps wholly inside use more than \(8n\) clocks, so group the gaps into disjoint n-tuples and a remainder. The suffix has only \(n+1\) odd departures. These are the same pieces as in Pointwise63Frequency.

The central interval \([d_i,d_{r-1-n})\) has length s satisfying
\[
                 2^s V_{r-1-n}=3^{r-1-n-i}V_i.
\]
In particular \(2^s\mid V_i\). Since \(2^{a_i}\le y_i\) and \(D+1\le2^B\), (3) gives \(V_i\le y_i\), hence \(s\le L_{d_i}\). The whole argument allows an empty central interval.

An even step reduces L by one and any odd step increases it by at most one. Each sparse piece of length g therefore changes L by at most \(-3g/4+2(n+1)\). For a hit-free interval starting at zero, write G for the sum of the sparse lengths, allowing zero lengths. We have
\[
 s\le L_0+2(n+1),\qquad L_N\le L_0+s-3G/4+4(n+1).
\]
Hence \(N=s+G\le(11/3)L_0+10(n+1)\le4L_0\).

## 3. Summing by the local bit length

Break the path at each hit and take every hit as a singleton. There are at most \(4J+3\) pieces, each either sparse or short. A short piece from date i has length at most \(L_i\). Put \(d=8(n+1)\). Each d consecutive dates in a sparse piece contain at most \(d/4\) odd departures, so L falls by at least \(d/2\). Also \(L_t\ge2d\) throughout.

For a piece with endpoints of bit lengths u and v define its cost as
\[
                 \sum_{t\text{ in the piece}}1/L_t+4(H_v-H_u).
\]
On a full d-block in a sparse piece, all intermediate bit lengths are at least \(u/2\). The weight sum is at most \(2d/u\) and the negative harmonic term pays at least this amount. A leftover interval of length under d is short.

For a short piece of length s, put \(k=\min(s,\lfloor v/2\rfloor)\), \(p=s-k\). On the first p dates we have \(L_{i+r}\ge u-r\), so the weight sum is at most \(H_u-H_{u-p}\). On the last k dates the lengths are at least k and the weight sum is at most one. Since \(v\le2(u-p)+1\), we have \(H_v-H_{u-p}\le1\). Also \(v\le2u\) gives \(H_v-H_u\le1\). Thus the cost is at most five. The slightly looser bound six suffices, and summation gives (1).

For (2), replace the central-piece input of [Pointwise63Frequency, Section 2](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/pointwise/Pointwise63Frequency.md) by (3)–(4). Its identity (8) holds here with the fixed choice \(b=B\), and with both endpoint remainders at most \(2^{A+a_0+E}\). For fixed \(A,W\) these cost a bounded amount in its representation. The number of pieces, sparseness, and positivity at every intermediate cut are unchanged, so its counting in Sections 2–3 gives (2) under the stated additional input.

## Lean scope

Run `lean -DwarningAsError=true AdaptiveWindow.lean` with Lean 4.36.0. Only Std is imported. The five printed roots use only standard Lean axioms.

* `join`, `separation`, `length_bound` check the key moving-error arguments (3)–(4) from their window and rounding hypotheses, and the central length bound.
* `integer_pace` checks the bit-length speed bound and `harmonic` checks the summation for a supplied cover. It works with an arbitrary integer multiplier H, weights \(\lfloor H/(2L_t)\rfloor\), and a bank \(\sum_{m\le L_t}\lfloor H/m\rfloor\). For (1) choose H divisible by all \(2m\) through twice the maximal bit length and multiply by \(2/H\). Extend the finite sequence of bit lengths constantly at its end.

The circle test, sliding-window input, construction of the cover from a path, the waiting-time arithmetic and the transfer of (2) are written arguments.
