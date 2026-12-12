# Four arbitrary rank offsets retain entropy

**Proposed written proof.** Consider a primitive positive odd cycle
with period p, minimum s, and every state less than \(4s\). Use the
rank notation of [ProjectedTags](ProjectedTags.md). In particular
\(Y_{r_i}=c_i x_i\) are the sorted labels in \([2s,4s)\), with tag
\(C_{r_i}=c_i\in\{1,2\}\) and rank \(0\le r_i<p\). Extend both arrays
by multiplication by 2 on shifting rank by p. The operator E shifts
rank forward by one. Logs and entropies are binary, and
\(\gamma=\log_2 3\).

Take **arbitrary** offsets \(0\le h_j<p\), \(1\le j\le4\).
They may vary with the cycle. Put
\[
       F(X)=X^{h_1}+X^{h_2}-X^{h_3}-X^{h_4},\qquad
       V_i=(F(E)C)_{r_i}.
\]
Exclude only the case where the two multisets of exponents agree.
For a uniform date I modulo p and every fixed \(u\ge1\),
\[
       \boxed{\displaystyle
       \liminf_{s\to\infty} \frac1u H(V_I,\ldots,V_{I+u-1})
                                      \ \ge\ 2^{-36}.}             \tag{1}
\]
No pairing condition on the four offsets or smallness of their
diameter is required. In particular \(V_i=0\) cannot hold on all
but a vanishing fraction of dates. The multipliers for unwrapping
at the end of the rank interval matter in (1).

If all \(h_j=o(p)\), the multipliers may be omitted. In that case
the theorem also holds with the **native valuations** in place of
the tags, using the time offsets associated to the four ranks.
A separate ingredient has no signs in its statement. Even the
binary indicator of tag disagreement at any nonzero rank shift
\(o(p)\) has entropy rate bounded below.

All results use the cycle inputs of
[ProjectedTags §§2–3](ProjectedTags.md), including the
external approximation bound from
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
We have not replayed that input. As there, its use here is
ineffective.

## 1. Readings and large states

Write
\[
 n=\lceil\log_3(512s)\rceil,\qquad
 h(U)=\frac1n H((U_{r_{I+t}})_{0\le t<n})
\]
for a rank array U. Recall \(s\le p^{3+o(1)}\), so
\(n\le(3/\gamma+o(1))\log_2 p\le 2\log_2 p\) eventually.
The winding word has at most \(n+1\) possibilities, and a rank
translation of any unwrapped array changes h by at most
\(O(\log(n+1)/n)\) by the rank threshold argument
of ProjectedTags (5). For any modulus m and nonnegative rank
translation, the analogous one-sided inequality is
\[
              h((E^j U)\bmod m)\le h(U\bmod m)+o(1).             \tag{2}
\]
Indeed the shift is a time translation modulo p, with a known
power of two as multiplier once the threshold word is given.
These errors are uniform in the translation.

For a projection \(D(E)\), define \(Z=D(E)Y\). In the applications
in this section \(Z_r\) is integral on fundamental ranks,
\(|Z_r|\le 64s\) there and \(D(E)C\) is bounded by an absolute
constant there. Then
\[
                  H(Z_{r_I})\le n h(D(E)C)+O(\log(n+1)).          \tag{3}
\]
The common unwrapped recurrence
\(2^{b_i} Z_{r_{i+1}}=3Z_{r_i}+(D(E)C)_{r_i}\) implies this by
divisibility by \(2^{\sum b_{I+t}}\ge3^n/2\). Strict increase
of Y and its first differences therefore gives
\[
      h(C),\quad h((E^j-1)C)\ \ge\ \gamma/3-o(1)
                                   \qquad(1\le j<p).              \tag{4}
\]
The same proof as ProjectedTags (9)–(10), with this choice of n
in (3), gives
\[
          h((E^j-1)(E^k-1)C)\ \ge\ 1/24800-o(1)
                                 \qquad (1\le j,k<p).             \tag{5}
\]

We will also use a consequence of that proof. All but \(o(p)\)
rank windows of 62 consecutive curvatures
\(L_r=(E-1)^2Y_r\) contain at least one entry \(\ge p^{1/63}\),
by [PolynomialPackets §3](PolynomialPackets.md). Since they are
positive integers on the fundamental ranks, discarding the last
61 starts gives
\[
         p^{1+1/63}\ll\sum_{r<p} L_r=Y_1-Y_0\le 2s/p ,
         \qquad s\gg p^{2+1/63}.                                \tag{6}
\]
The upper bound uses increase of the gaps and \(Y_p-Y_0=2s\).

Suppose D has at most four terms with signs, counted with
multiplicity, all exponents in \([0,p)\). If for some fixed
\(c>0\)
\[
                    |D(2^{1/p})|\ge c/p,
\]
then
\[
                         h(D(E)C)\ \ge\ 1/8-o(1).                \tag{7}
\]
Indeed the estimate \(Y_r=2s\,2^{r/p}+O(p)\), valid here up to
\(2p\), follows by iterating the rank recurrence from
\(Y_0=2s\) for at most p steps. Each accumulated multiplier on
a subinterval is bounded by the winding count and \(p/s=o(1)\).
The full multiplier at rank r is \(2^{r/p}(1+O(p/s))\) on the
fundamental ranks, using \(\sum a_i/p=\gamma+O(1/s)\).
Then use doubling. This gives \(|Z_r|\gg s/p\gg p\) at every fundamental rank.
As in ProjectedTags §3, a repeat of \(Z_{r_i}\) after
\(1\le t\le p^{1/4}\) would imply
\[
                  |Z_{r_i}|\ll t/\|t\gamma\|\ll t^{3+1/10},
\]
where the norm is distance to an integer. This is impossible
for large p. Thus \(H(Z_{r_I})\ge(1/4-o(1))\log_2 p\), proving
(7) by (3).

## 2. Entropy of the mismatch indicator

Set \(B_j=((E^j+1)C)\bmod 2\) for \(j>0\). We claim
\[
                   h(B_j)\ \ge\ 2^{-16}-o(1)                    \tag{8}
\]
uniformly, even for \(j\ge p\). For each fixed \(k\ge1\), the
telescoping sum modulo two and (2) give
\[
                        h(B_{kj})\le k h(B_j)+o(1).              \tag{9}
\]
If \(j\ge p/32768\), take \(k=32768\). Then \(E^{kj}C\) is even
everywhere on the fundamental ranks. Thus \(B_{kj}\) recovers C
there, and (4) gives (8).

Otherwise \(kj<p/512\) for \(1\le k\le64\). Put
\[
         d_k=\Pr(C_{(r_I+kj)\bmod p}\ne C_{r_I}).
\]
There exists a k in this range with \(d_k\le65/128\).
To see this, compare the 65 cyclically shifted tags at offsets
\(0,j,\ldots,64j\) for the same uniform starting rank.
There are at most \(65^2/4\) unequal unordered pairs in a binary
list, and each pair has inequality probability one of the
\(d_k\)'s. Divide by \({65\choose 2}\).

Given \(B_{kj}\) and the threshold word, at unwrapped positions
with both ranks fundamental one sign bit suffices to recover
the signed difference when the tags disagree. No bit is needed
when they agree. At a crossing, two bits always suffice. Hence
\[
 h((E^{kj}-1)C)\ \le\ h(B_{kj})+d_k+1/256+o(1).
\]
The conditional entropy bound counts the expected number of extra
bits, since their positions are already specified. By (4) and (9),
\[
     \gamma/3-o(1)\le 64 h(B_j)+65/128+1/256 .
\]
This proves (8), using just \(\gamma>19/12\).
At \(j=o(p)\), \(B_j\) differs from the ordinary cyclic mismatch
indicator on a vanishing fraction of ranks.

## 3. Removing offsets at a macroscopic distance

Cancel common terms in F. For two remaining terms (4) and the
translation bound suffice. With four terms remaining, subtract
the least exponent from all of them, at a cost \(o(1)\) in h.
Denote the four exponents in increasing order, with multiplicity,
by \(0,u,v,w\). Repetitions have the same sign by cancellation.

Suppose \(v\ge p/1024\). If \(u=0\), the two least exponents have
the same sign, so \(|F(2^{1/p})|\ge 2^{1/1024}-1\) and (7)
applies. Here and below F denotes the translated polynomial.
Otherwise, in characteristic two with \(q=1024=2^{10}\),
\[
          F(E)^q C\equiv F(E^q)C\equiv C+E^{qu}C\pmod 2          \tag{10}
\]
on all fundamental ranks. The two far terms have disappeared
because \(E^p C=2C\). On the other hand the left side is obtained
by applying
\[
           F(E)^{q-1}\equiv
              \prod_{a=0}^9 F(E^{2^a})\pmod2
\]
to \(F(E)C\). This takes at most \(4^{10}\) translated copies
of the observation. Thus (2), (8) and (10) give
\[
             2^{-16}-o(1)\le h(B_{qu})
                                      \le 2^{20} h(F(E)C)+o(1).
                                                                    \tag{11}
\]

Now suppose \(v<p/1024\) but \(w\ge p/128\). Since
\(x/2\le 2^x-1\le x\) for \(0\le x\le1\), the term at w
after subtracting its constant part dominates the other three
in magnitude by at least \(1/256-2/1024\). Again (7) applies.

## 4. The fifth-power test on a short arc

It remains to treat \(w<p/128\). Put \(G(X)=F(X^5)\), so all
exponents of G are less than p. In characteristic five,
\[
                   G(E)C\equiv F(E)^4(F(E)C)\pmod5.
\]
Consequently \(h((G(E)C)\bmod5)\le 4^4 h(F(E)C)+o(1)\) by (2).
For \(r<p-5w\) the actual value \((G(E)C)_r\) belongs to
\([-2,2]\), so is determined by this residue. At the remaining
ranks it is in \([-6,6]\), so there are at most three choices
given the residue. Recording the crossing pattern as before gives
\[
             h(G(E)C)\le 256h(F(E)C)+(5/128)\gamma+o(1).          \tag{12}
\]

Write \(a,b,c,d\in[1,2]\) for \(2^{h_j/p}\), with the translated
exponents in their original sign order. Set
\(S=a+b,\ T=c+d,\ P=ab,\ Q=cd\), interchanging the two pairs
if necessary so \(S\ge T\). The two observations in (7) are
governed by
\[
  |S-T|,\qquad |a^5+b^5-c^5-d^5|=|W(S,P)-W(T,Q)|,\quad
  W(x,y)=x^5-5yx^3+5y^2x .
\]
Since \(P,Q\le S^2/4\), we have
\[
    |W(S,P)-W(S,Q)|=5S|P-Q|(S^2-P-Q)\ge20|P-Q|.
\]
On \(2\le x\le4,\ 1\le y\le4\), the x derivative of W has
magnitude below 2400 by the triangle inequality. Hence
\[
    20|P-Q|\le |a^5+b^5-c^5-d^5|+2400|S-T| .                     \tag{13}
\]

If the two exponent sums differ, then
\(|P-Q|\ge2^{1/p}-1\ge1/(2p)\). By (13), at least one of
\(|F(2^{1/p})|, |G(2^{1/p})|\) is at least \(1/(300p)\).
Apply (7) to that polynomial and use (12) if needed.
This gives more than the desired bound, since \(\gamma<2\)
and \((1/8-10/128)/256>2^{-36}\).

If the sums agree, no cancellation and increasing order imply
that the extremes \(0,w\) are on one side, and \(u,v\) on the
other with \(u+v=w\) and \(u,v>0\). Then
\(F(E)=\pm(E^u-1)(E^v-1)\) and (5) applies. This completes all
cases.

## 5. Fixed windows and scope

We have proved \(h(F(E)C)\ge2^{-36}-o(1)\) for the length n
growing with p. Tiling the n-word by u-words and using stationarity
gives (1), since the alphabet is bounded. The same reasoning gives
the fixed-window version of (8). If all offsets are \(o(p)\),
omitting the wrap multipliers changes the limiting law on no fixed
window. The identity \(a_i=b_i+c_{i+1}-c_i\) transfers the result
to the native valuations as in ProjectedTags §4.

The conclusion concerns **fixed offsets before drawing the uniform
starting rank**. In particular it does not exclude a large number
of four-label equalities at ranks depending on the offsets.
It leaves the fourfold cycle problem open.

## Finite replay

[FourForms.lean](FourForms.lean) proves the mod-two and mod-five
operator identities `dyadic` and `fifth` on integer arrays.
It includes the telescoping XOR identity, the binary list bound,
the fifth-power identity and product control (13), and the
rational margins. It proves the Lipschitz bound for W by a
finite difference. The reported axioms are among `propext`,
`Classical.choice` and `Quot.sound`. The entropy and cycle
applications are written arguments.

[test_four_forms.py](test_four_forms.py) checks 352 operator cases
with the actual unwrapping convention, 7,172 binary list and shift
pairs for the averaging step, and (13) on 28,561 quadruples of
rationals in \([1,2]\). Run with Python 3.9 or later.
