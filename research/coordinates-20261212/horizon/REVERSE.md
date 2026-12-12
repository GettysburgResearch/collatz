# Dates of jumps into a very small real phase

**PROPOSED arithmetic lemma for [CRITICAL](CRITICAL.md).**
Use either paired lift of [ALL](ALL.md), writing b for the
prime \(b_*\) there and \(Q=d^2\) for the square of the other
prime. The real phase \(x_i\) satisfies
\[
 Q x_{i+1}=b^{t_i}x_i+a_i,\qquad
       |x_i|\le1/2,\qquad t_i\in\mathbb Z_{\ge0},\
                                  a_i\in\mathbb Z .
\]
Only these properties are needed for this lemma. A jump means
\(a_i\ne0\).

Fix large n, a bound \(A\log n\) on the number of jumps, and
a positive clock mean \(\mu\). Call the clocks regular when
\[
  \left|\sum_{i\in I}(t_i-\mu)\right|
                 \le(\log n)^2\sqrt{|I|}                        \tag{1}
\]
for each nonempty interval I of dates. In particular every
clock is \(O((\log n)^2)\). Use natural logarithms.

## 1. Sparse representations with a fixed numerator

Allow different words with lengths \(m\in[H,2H]\), \(m\le n\),
and write \(U_j=\sum_{i<j}t_i\). Suppose (1) and the jump
bound hold, \(a_{m-1}\ne0,\ Q^m|x_m|\le 1/4\), and the
following rational has a common **reduced numerator** on
all the words:
\[
 P=x_0-Q^m b^{-U_m}x_m
       =-\sum_{i<m} Q^i b^{-U_{i+1}}a_i
       =N b^{-r}.                                               \tag{2}
\]
Then the number of distinct lengths is \(n^{o(1)}\), uniformly
in H and the nonzero integer N. Neither the denominator nor
the starting phase needs to agree.

In fact
\[
  |a_{m-1}|\le Q|x_m|+b^{t_{m-1}}/2<b^{t_{m-1}}.
\]
It follows from the last term in (2) that
\[
     e=v_b(a_{m-1})< t_{m-1},\qquad
     r=U_m-e>U_{m-1},\qquad b\nmid N .
\]
All earlier summands have denominators dividing \(b^{U_{m-1}}\).
In particular \(P\ne0\). Introduce reverse partial sums
\(V_j=U_m-U_{m-j}\) and integers
\[
 Z_j=Q^j x_m-b^{V_j} x_{m-j}
      =\sum_{i<j}Q^{j-1-i} b^{V_i} a_{m-1-i} .
\]
For \(1\le j\le m\),
\[
 |Z_j|\le b^{V_j},\qquad
 Q^{m-j} Z_j\equiv -b^e N\pmod{b^{V_j}},\qquad v_b(Z_j)=e .    \tag{3}
\]
Indeed \(Z_m=-b^e N\), and further reverse terms have
b-order at least \(V_j\), which is greater than e.

Compare two words with \(h=m-m'\ge(\log n)^8\).
For \(L_1=\lfloor\gamma h\rfloor,\ L_0=\lfloor L_1/10\rfloor\)
and \(L_0\le L\le L_1\), let j be the first date with
\(V_j\ge L\) and define \(j'\) similarly on the other word.
Choose \(\gamma>0\) small depending on the bases and \(\mu\).
By (1), both indices exist since \(m'\ge h\). They lie
between \(c h\) and \(h/2\) for some fixed \(c>0\), and
\(V_j,V'_{j'}\le L+O((\log n)^2)\). Now
\[
       D_L=b^{e'} Q^{h-j} Z_j-b^e Q^{-j'} Z'_{j'}                \tag{4}
\]
has b-order at least L by (3). It is nonzero. The first term
has magnitude at least \(Q^{h/2}\), and the second has
magnitude at most \(b^{\gamma h+O((\log n)^2)}\).

Expand \(D_{L_1}\) from its two initial terms at \(L_0\).
The added terms are
\[
       b^{V_i}Q^{h-1-i} b^{e'}a_{m-1-i},\qquad
      -b^{V'_i}Q^{-1-i} b^e a'_{m'-1-i}
\]
at reverse indices from the respective starting j through
the index preceding the final j. Omit zero terms. Sort by
b exponents \(V_i,V'_i\), treating \(b^{e'}\) and \(b^e\)
as part of the coefficients. Give both initial terms b
exponent zero. Every prefix ending at a complete tie equals
some \(D_L\), since the included indices at L are exactly
those with \(V_i<L\) or \(V'_i<L\). This handles zero clocks.

The number of added terms tends to infinity uniformly in
these pairs. Otherwise the base-b log coefficient cost would
be at most \(2 L_0+O((\log n)^2)\) on a sequence with bounded
term count, by (3) and \(|a_i|\le(Q+b^{t_i})/2\).
All exponents of the other prime d have magnitude \(O(L_1)\).
Apply [SEPARATION §1](SEPARATION.md) with the prime roles
exchanged, precision \(L_1\), and \(\delta=1/2\). This
contradicts the bounded count.

Consequently any pair at distance h requires, in total, a
diverging number of jumps at reverse indices in \([ch,h]\).
Choose one witness for each length and use the packing proof
of SEPARATION §3. Explicitly, for distances in \([D,F D]\)
with fixed integer \(F\ge4\), mark the witness lengths with
at least half the required count in \([cD,F D]\). Take D
among powers of F above \((\log n)^8\). Bounded overlap of
these windows implies \(o(\log n)\) marks per length. The
set of marks has \(\exp(o(\log n))\) possibilities by the
binomial bound. With marks fixed, nested intervals of widths
\(F D,D\) have at most two occupied children on an unmarked
scale by the diameter bound and at most F otherwise. Including
the bottom polylogarithmic factor gives at most
\(n^{\log 2/\log F+o(1)}\) lengths. Let F be arbitrarily
large. This proves the assertion.

## 2. A common zero prefix and a deep terminal jump

Fix \(\epsilon>0\), let \(D\ge n^\epsilon\), and take
\(\rho=\lfloor c_0 D\rfloor\) with a sufficiently small fixed
\(c_0>0\). Consider possible segment lengths j from a **fixed**
nonzero incoming phase x. Require (1), at most \(A\log n\)
jumps, and
\[
                   a_{j-1}\ne0,\qquad |x_j|\le e^{-D}.         \tag{5}
\]
Suppose a block of candidates has a common prefix **length**
t with no jumps on \([0,t)\). The clocks there may differ.
Suppose also \(j-t\in[H,2H]\) with \(1\le H\le\rho\).

Then in this block there are \(n^{o(1)}\) possible lengths j
and \(O((\log n)^2)\) possible totals \(U_j\) over the entire
block. These bounds are uniform in x, t, D, H and the labels.

Indeed apply (2) to the suffix of length \(m=j-t\), where
\(Q^m|x_j|\le1/4\) by choice of \(c_0\).
Its starting phase is \(x_t=b^{U_t}Q^{-t}x\).
The suffix total is \(O(\rho)\) by (1), as
\(\rho\gg n^\epsilon\). Thus its reduced rational P is nonzero
with denominator at most \(\exp(C\rho)\), and
\[
       |x_t-P|\le \exp(-D+C\rho),\qquad
                          \exp(-C'\rho)\le |x_t|\le1/2 .
\]
Here and below one chooses \(c_0\) small after the fixed
constants in the estimates. Since x and t are common, the
values \(U_t\) in this block differ by \(O(\rho)\).
We have
\[
       |Q^{-t}x-b^{-U_t}P|\le b^{-U_t}\exp(-D+C\rho).
\]
The numbers \(b^{-U_t}P\) are therefore exactly equal.
For two candidates multiply the difference by the larger
power of b in their denominators. The integer obtained has
magnitude at most \(\exp(-D+O(\rho))<1\).

In particular the suffixes have the same reduced numerator
N, and \(U_t+r\) is common. Part 1 bounds the number of
lengths. Since \(U_j=U_t+r+e\) with
\(0\le e<t_{j-1}\ll(\log n)^2\), this proves both assertions.

## 3. Finite checks

[Reverse.lean](Reverse.lean) derives the reverse numerator
identity from the scaled phase recurrence. It verifies the
modular tail in (3), nonvanishing from the terminal label,
the congruence of two lengths with unit powers cleared in
(4), and nonvanishing under a size comparison. It does not
formalize the Subspace Theorem or the packing argument.

[check_reverse.py](check_reverse.py) builds rational examples
by prescribing a small nonzero terminal phase and a common
numerator. It tests the identities independently with exact
rational arithmetic on 5,154 segments, including 184,124
comparisons of two reverse cuts. The lengths go through
four pairs and the geometric pair sums through five.
