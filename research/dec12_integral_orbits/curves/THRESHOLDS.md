# Rotation of integer thresholds between consecutive gaps

**Proposed theorem.** Suppose a primitive positive odd cycle with
minimum s, odd period p and total halving count A lies in
\([s,4s)\). Use the rank rotation and strict convexity of
[ORDER, PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
This applies for sufficiently large s. Write \(e=A-p\).
Here is a necessary condition on its **first and last gaps**.
It uses an auxiliary map independent of the cycle or its period.

For each positive integer m, permute the periodic points of the map
on integers \(m<k\le 2m\) given by
\[
 f(k)=\lfloor3k/2\rfloor,\qquad
 T_m(k)=
 \begin{cases}
 f(k)& f(k)\le 2m,\\
 \lceil f(k)/2\rceil&f(k)>2m .
 \end{cases}                                                      \tag{1}
\]
Call the second case a wrap. All primitive periodic orbits have
the same length q and wrap count B, with \(\gcd(q,B)=1\).
Let \(D_r=Y_{r+1}-Y_r\) in the ordered labels of ORDER. For
**every** m in the nonempty interval
\[
              \lceil D_{p-1}/2\rceil\le m\le
                            2\lfloor D_0/2\rfloor,                 \tag{2}
\]
one of the following holds.

* \(q=p,\ B=e\), and no periodic orbit contains \(D_{p-1}+1\).
* \(qe-pB=1\), and there is a unique periodic orbit. It contains
  the particular integer \(D_{p-1}+1\).

In the second case the fractions are neighbors with determinant
one, so \(B/q=e/p-1/(pq)\). The period also satisfies
\(q\equiv e^{-1}\pmod p\). If \(D_{p-1}\) is even the first case
is compulsory at the left endpoint. Within any run of the second
case, successive periods either agree or differ by exactly p,
in a direction specified in §3.

For comparison, [EXTREME_COMPLETIONS](https://github.com/GettysburgResearch/collatz/blob/dac732467c6ed5307d1b78eaa8534653aeeb7a4c/research/six-hour-20261127/arithmetic/EXTREME_COMPLETIONS.md)
works on the original eligible states, and
[DUAL_CUTS](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-diagonal-frontier-20261127/arithmetic/DUAL_CUTS.md)
compares homogeneous roundings at the scale of the maximum
state. The range here is on the scale \(s/p\) and the second
alternative permits a genuine defect. The crossing count below
also holds for longer differences.

## 1. Rank data and nonemptiness

The ordered labels \(Y_r\in[2s,4s)\) are dyadic lifts of odd
cycle members by tags \(C_r\in\{1,2\}\). Thus \(C_r=1\) means
\(Y_r\) odd, \(C_r=2\) means \(Y_r\equiv2\bmod4\).
Extend labels and tags by doubling at period p, and use
\(Y_0=2s,\ C_0=2\). For \(r\ge0\),
\[
                   2Y_{r+e}=3Y_r+C_r,\quad
        0<e<p,\qquad \gcd(e,p)=1.
\]
ORDER gives \(D_0<D_1<\cdots<D_{p-1}<D_p=2D_0\), so
\(D_0\ge p\) and \(pD_0\le2s<2pD_0\) for \(p>1\).

The last gap satisfies
\(4D_{e-1}=3D_{p-1}+4-C_{p-1}\), hence
\(D_{p-1}\equiv 2\) or 3 modulo 4. If \(D_0\) is even,
strict convexity suffices for (2) to be nonempty. If \(D_0\)
is odd then \(2D_0\equiv2\bmod4\), hence \(D_{p-1}\le2D_0-3\).
This proves nonemptiness in both cases.

## 2. An exact count for every offset

Take \(1\le h\le p\), and for this section let
\[
     d_r=Y_{r+h}-Y_r,\qquad c_r=C_{r+h}-C_r,\qquad
     \sigma r=(r+e)\bmod p,\qquad b_r=\mathbf1_{r+e\ge p}.
\]
The \(d_r\) are sums of h consecutive gaps and strictly increase.
For \(0\le r<p\), one has \(-1\le c_r\le3\) and
\[
                  2^{1+b_r}d_{\sigma r}=3d_r+c_r.
\]
Use any m with
\[
    d_{p-1}\le2m,\qquad m\le d_0,\qquad 3m\le 2d_e.              \tag{3}
\]
For \(h=1\) these are precisely (2), because
\(2D_e=3D_0+C_1-2\) and \(C_1=2\) iff \(D_0\) is even.
For a primitive periodic orbit X of (1), we claim
\[
 \boxed{\displaystyle
      qe-pB=\#\{0\le j<h:C_j=2,\ d_{p-h+j}+1\in X\}.}            \tag{4}
\]
In fact \(c_r\ge2\) iff \(r=p-h+j\) with \(0\le j<h\)
and \(C_j=2\). For integer k a direct comparison gives
\[
 [d_r<k]=[d_{r+e}<f(k)]+[c_r\ge2,\ k=d_r+1].
\]
The only ambiguous case is \(d_r=k-1\), where one compares
\(3k-3+c_r\) with \(2\lfloor3k/2\rfloor\), using evenness of
the former. Next, for \(m<k\le2m\),
\[
 [d_{r+e}<f(k)]=[d_{\sigma r}<T_m(k)]+[f(k)>2m]-b_r.
\]
Indeed when \(b_r=0\), the successor lies in
\([3m/2,2m]\) by (3). A wrap then makes the first comparison
true and the folded comparison false. When \(b_r=1\), one has
\(m\le d_{\sigma r}\le d_{e-1}\le (6m+3)/4<f(m+1)\).
Without a wrap the first comparison is false and the folded
one true. In the two matching cases the comparisons coincide.

Sum over ranks and X. The two permutations cancel the sums of
the folded indicators with the original ones, proving (4).
[Wind.lean](Wind.lean) checks both comparisons and the full double
count, assuming the two indicated branch ranges and permutations.

For the period facts in the statement, place consecutive
copies of \((m,2m]\cap\mathbb Z\) on an ordered line of indices.
The lift sends a point to the copy advanced by its wrap bit.
This is nondecreasing, including at the seam since
\(\lceil3m/2\rceil\le f(m+1)\). It commutes with translating by
one copy. On the ordered lifts of a primitive periodic orbit this
is an increasing bijection and hence a shift by B sites. Transitivity
modulo q gives coprimality. Two starting points can be bracketed
by two consecutive translates of either one. Iterating to common
multiples of the periods proves equality of their rotations.
Equation (4) for \(h=1\) now gives the alternatives, since disjoint
periodic orbits cannot both contain the specified integer.

## 3. Changing precision by one

The following holds for (1) independently of any cycle. Write
\(q_m,B_m\) for its primitive period and wrap count. For \(m\ge3\)
\[
          B_{m+1}q_m-B_m q_{m+1}\ \in\ \{0,(-1)^m\}.             \tag{5}
\]
Moreover a change when m is even requires \(2m+2\) to be
periodic on the new grid. A change when m is odd requires
\(2m+1\) to be periodic there.

To see this set \(l=m+1\) and use the new grid \((l,2l]\).
On its lift identify the last two nodes \(2l-1,2l\) with the old
node l of the next copy. This is a nondecreasing surjection
commuting with translation by one copy. Extend the old dynamics
to this grid by using the new rule on \(l<k\le 2l-2\) and sending
both last nodes to \(\lfloor3l/2\rfloor\) of the next copy. This is
nondecreasing. The identification intertwines the extension with
the old rule. In particular outputs \(f(k)=2l-1,2l\) from the
unchanged nodes both correspond to a wrap to l on the old grid.
Thus the extended map retains the old rotation.

The new images of these last nodes in the next copy are
\[
          \lceil(3l-2)/2\rceil,\qquad\lceil3l/2\rceil.
\]
If l is odd only the last image rises by one. If l is even
only the penultimate image falls by one. This proves the sign
and periodicity tests, since an orbit avoiding the affected
node is shared.

In general let two such lifts \(F\le G\) differ at just one
input per copy by one output site. Enumerate all lifts of a
primitive G-orbit by \(y_i\) in increasing order, so
\(G(y_i)=y_{i+B_G}\). Set \(L(x)=\max\{i:y_i\le x\}\). Then
\[
                 L(Fx)\ge L(Gx)-[Fx<Gx]
                         \ge L(x)+B_G-[Fx<Gx].
\]
Sum over a primitive F-orbit. The orbit uses the affected
site at most once per period and L gains \(q_G\) per copy.
Thus \(q_G B_F\ge q_F B_G-1\), proving (5) by monotonicity
of rotations. In a run of the second alternative, substitution
in (5) gives
\[
                 q_{m+1}-q_m\in\{0,(-1)^m p\}.
\]

For example the synthetic data \(p=3,e=2,D=(4,5,6)\) have
correction differences \((0,1,2)\). At \(m=3\) the rotation is
\(2/3\), while \(m=4\) has the unique circuit \(7,5\), of
rotation \(1/2\). This realizes both cases of the count on the
gap equations alone. Those differences do not integrate to
admissible tags starting at 2.

[check_wind.py](check_wind.py) checks the precision changes and
local threshold rules on finite examples. The order and
intertwining arguments are written proofs. The determinant
conditions are necessary. No argument here excludes a long
run of equal rotations or of admissible neighbors, and the
entire cycle test assumes a spread bound.
