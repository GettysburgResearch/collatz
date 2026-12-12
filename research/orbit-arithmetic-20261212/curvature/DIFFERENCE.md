# A small integer observable that separates ranks

**Proposed written result.** A positive odd trajectory has
\(2^{a_i}x_{i+1}=3x_i+1\), with odd \(x_i\) and \(a_i\ge1\).
For a cycle, p denotes the least odd period and s its minimum. I consider
the open case in which every \(x_i<4s\). There is no exclusion of those
cycles in this note. The construction is motivated by the simultaneous
translations of [PR 232, Cubes](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/CUBES.md)
and uses the strict convexity result of
[PR 229, Order](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
under its stated conditions. The finite difference here has a growing
order chosen so that its last ternary digit reads a physical comparison.

Write \(Y_i\) for the unique multiple of the odd state \(x_i\) by a
power of two that lies in \([2s,4s)\). Use chronological indices modulo
p. At every sufficiently large s satisfying these cycle hypotheses
there are integers h and \(m=3^k\), with
\[
 1\le h\le \lceil\exp(\sqrt{\log s})\rceil,\qquad
 \sqrt{\log s}\le m<3\sqrt{\log s},
\]
and a set of \((1-o(1))p\) launch dates i for which the following holds
simultaneously. Put \(N=\lceil\log_3(32s)\rceil\), let E denote the time
shift and form
\[
                   K_i=(E^h-1)^mY_i .
\]
For every retained launch all the integers \(K_{i+t}\), \(0\le t\le N\),
have magnitude at most \(\exp(C\sqrt{\log s})\) for an absolute C.
The words
\[
         (K_{i+t}\bmod3)_{1\le t\le N}
\]
have multiplicity at most \(N+1\) among the retained launches. In
particular, their entropy on a uniform retained date is at least
\(\log p-O(\log\log s)\). Every word is nonzero. Thus an integer of subpolynomial size can still produce enough
ternary information over time to recover a physical rank.

## Hypotheses on the order

The input from PR 229 is the following. Sort the labels as
\(V_0<\cdots<V_{p-1}\), extend by \(V_{r+p}=2V_r\), and let
\(e=\sum_i a_i-p\). A step advances rank by e modulo p.
For all sufficiently large minima in this regime
\[
 0<e<p,\quad \gcd(e,p)=1,\quad
 D_0<D_1<\cdots<D_p=2D_0,\quad D_r=V_{r+1}-V_r .
\]
The use of this strict inequality is explicit below. The finite
argument can instead assume the displayed order and \(p\ge s^c\)
for any fixed c positive. For the asymptotic application the latter
bound follows, as in Order, from finite Diophantine type of
\(\log_2 3\) by the Baker–Wüstholz theorem, since
\[
  0<(p+e)/p-\log_2 3\le 1/(3s\log 2).
\]
No particular irrationality exponent is required.

Write \(c_i=Y_i/x_i\in\{1,2\}\), \(r_i\) for the sorted rank, and
\(b_i=1+\lfloor(r_i+e)/p\rfloor\). The lift equations give
\[
    2^{b_i}Y_{i+1}=3Y_i+c_i,\qquad
    B_{i,u}=\sum_{t<u}b_{i+t}
       =u+\lfloor(r_i+ue)/p\rfloor .                 \tag{1}
\]

## A uniform real estimate

Take \(H=\lceil\exp(\sqrt{\log s})\rceil\), let m be the indicated
power of three and take \(1\le h\le H\) by pigeonholing so that
\(he=dp+z\) with \(|z|\le p/H\). Here z is nonzero since h is
less than p and e is coprime to p. Discard launches where one of
\(r_{i+t}\), \(0\le t\le N\), lies within \(m|z|\) of either
endpoint 0 or p. This costs at most
\(2(N+1)(m|z|+1)=o(p)\). In particular for every retained launch
\[
     r_{i+t+jh}=r_{i+t}+jz\qquad(0\le j\le m,\ 0\le t\le N)
\]
as ordinary integers, and for \(t<N\) all these translates have the
same winding \(b_{i+t+jh}=b_{i+t}\). Also
\(B_{i+t,jh}=j(h+d)\).

Set \(R=3^h/2^{h+d}\). The logarithmic estimate above gives
\(|\log_2 R|\le 1/H+O(H/s)\), whence \(|R-1|\le C_0/H\)
with an absolute \(C_0\). Iterating (1) gives
\[
 Y_{i+t+jh}=R^jY_{i+t}\prod_{u<jh}(1+1/(3x_{i+t+u}))
           =R^jY_{i+t}+O(mH).
\]
Indeed the product is between one and \(\exp(mH/(3s))\),
and \(R^j\le2\) for all sufficiently large s. Taking the m-th
finite difference in j gives
\[
    |K_{i+t}|\le 4s(C_0/H)^m+O(2^m mH)
                    \le\exp(C\sqrt{\log s}).        \tag{2}
\]
The estimate holds for every retained launch and every stated date.

## Recovering ranks over the integers

For \(t<N\), the same differences applied to (1) give
\[
    2^{b_{i+t}}K_{i+t+1}
      =3K_{i+t}+(E^h-1)^m c_{i+t}
      \equiv c_{i+t+mh}-c_{i+t}\pmod3.                \tag{3}
\]
The congruence is the Frobenius identity in characteristic three.
The right side belongs to \(\{-1,0,1\}\), so the residue determines
it uniquely given the calendar. Fix the N windings, which have at
most \(N+1\) possible lists by (1) as the initial rank varies.
Write \(L_t=Y_{i+t+mh}-Y_{i+t}\). Its increments
\[
    2^{b_{i+t}}L_{t+1}=3L_t+c_{i+t+mh}-c_{i+t}
\]
are now known. For two launches sharing the calendar and residue
word, subtraction and iteration force \(2^{B_{i,N}}\) to divide the
difference of their \(L_0\)'s. By (1) and the positive clock excess,
\(2^{B_{i,N}}\ge3^N/2\ge16s\), larger than the possible magnitude.
Thus \(L_0\) agrees over the integers. The same argument against the
identically zero difference rules out a zero residue word.

Finally \(L_0=V_{r_i+mz}-V_{r_i}\) with fixed nonzero signed
length mz, without rank wrap. For positive length this increases
strictly with the start by strict increase of the gaps D, and for
negative length it decreases strictly. Hence there is only one rank
per calendar and word. This proves the multiplicity and entropy bounds.

## Scope and reproduction

The high difference is small, but the update of K involves the entire
signed combination of tags. Its residue does not determine that
combination over the integers. There is no contradiction between the
bound in (2) and the demonstrated word complexity.

With Lean 4.36.0 and Mathlib on the module path run
`lean -DwarningAsError=true Difference.lean`. The checked theorems
are the real error bound for an arbitrary order, the exact transport
identity and the characteristic-three decoder. The lifting, selection,
and rank inference are written arguments. The separate command
`python -B check_difference.py` tests the identities on finite arrays,
without assuming any nontrivial positive cycle exists.
