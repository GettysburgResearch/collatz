# A finite description of bounded inverse scores

**Proposed written lemma for [PHASE](PHASE.md).** At the end of
a typical long path kept above a fixed relative floor, a competing
source of comparable multiplier can often be certified at one
of the two ends. We prove the precise approximation including
both length tails. It uses [BOUNDARY](BOUNDARY.md) and the
critical estimate [CLUSTERS, (7)](../path/CLUSTERS.md).

Use \(n=k+s\), \(0\le s\le c F(k)\), and fix a compact interval
of \(t=x/M\) inside \((0,\infty)\). Take positive ordinary x
with \(Q_n=r,\ |d_n|=|r-\alpha n|\le D,\ \min_{i\le n} S_i>-U\)
for fixed D and U. Write \(X_i=T^i x,\ y=X_n\).
The mass of a set in this note is its **count divided by**
\(Q(n)=M\rho^n(n+1)^{-3/2}\). A witness is an actual word f
of length j from a positive integer w to y. We call it bounded
with parameter B when
\[
             \min_{l\le j}S_l(f)\ge-B,\qquad |S_j(f)|\le B.      \tag{1}
\]
Its score is \(3^{S_j(f)-d_n}\).

A terminal representation at depth L means that the score
is realized by some witness of length at most L. An initial
representation at depth L means that the score equals
\[
                 3^{S_a(v)-S_i(x)}
            \quad\text{for }i,a\le L,\quad T^a z=X_i,           \tag{2}
\]
where v is the word of z and z is a positive integer. No floor
condition is imposed on the representations.

**Localization lemma.** For each fixed B, outside a set whose
upper limiting mass tends to zero as L grows, the following hold.

1. All bounded witnesses of lengths \(j\le n/2\) have \(j\le L\).
2. All bounded witnesses with \(n/2<j\le n+R\) have an initial
   representation at depth L. For this part we may take any fixed
   R, with the upper limiting mass bound independent of R.

In the second statement first take the limit superior in n with
L and R fixed. Thus the result also bounds the supremum over
fixed R of those limit superiors. It does not directly treat
arbitrarily late entrance on an infinite path. Throughout, errors
are uniform over the allowed s and \(d_n\).

## 1. Intercepts and comparable heights

We may discard arbitrarily small upper limiting mass by assuming
\(V({\rm word}(x))\le C\) for a large fixed C. It is convenient
to impose this using the record test \(Z\le C/5\) of VETO.
Indeed the kernel estimate there, with bounded starting and
ending heights after translation by U, gives
\[
       (n+1)^{3/2}{\mathbb E}_P[1_{{\cal W}_n}Z]\ll_{D,U}1 .
\]
Apply BOUNDARY (2) to the event \(Z>C/5\).
For the remaining words, y is comparable to M. For each y
the number of such x is \(O_C(1)\) for fixed r, by the affine
formula \(x=3^{-d_n}y-V\).

There is a similar uniform estimate for any other fixed compact
source interval, fixed lower floor and bounded terminal height.
For words with a weak floor, enlarge the allowed loss by one.
It follows that the number of such alternative inputs of length j
with \(V>C'\) is \(O(Q(j)/C')+o(Q(j))\) when j differs from n
by a fixed amount. The bound without restriction on V is
\(O(Q(j))\). For clarity, in the large-V bound we majorize by
\(Z>C'/5\) and use the kernel estimate above, so the main constant
is independent of \(C'\). This applies also to any finite list
of fixed shifts, with uniform main constants. There are only
boundedly many allowed terminal counts at each length.

## 2. Neither end is close

For an integer K large in terms of B and D, consider \(K<j<n-K\).
The b ones of f satisfy \(b=\alpha j+O_B(1)\), hence
\(1\le b\le r\), and \(b,r-b\gg K\). We show an upper limiting
mass \(O_{B,D,U,C}(K^{-1/2})\) of **any** such witness.
First estimate under independent critical bits the event with
the prescribed constraints on the actual word, including the
test \(Z\le C/5\). Fix b and j, of which there are \(O_B(1)\)
lengths per b. The P mass of all competitors at these parameters
satisfying (1) is \(O_B((b+1)^{-3/2})\) by the killed kernel,
even without imposing the endpoint residue.

As in [VETO, §2](VETO.md), let i start the final b ones of the
actual path, taking \(u_i=1\), and put \(H=n-i,\ w=\lambda(r-b)-i\).
Then \(w>-\lambda U\) and \(H-j=w-\lambda d_n+O_B(1)\).
For fixed i and terminal residue the actual suffix has at most
\(O_{C,U}(2^w)\) possibilities by its V bound. Each has P mass
\(p^{H-j}\) times that of the competitor, \(p=1-\alpha\).
The independent prefix kernel to height w is bounded by
\(O_U((1+|w|)(i+1)^{-3/2})\). As in VETO, summing
\((1+|w|)(2p)^w(i+1)^{-3/2}\) over the allowed i costs
\(O_U((1+r-b)^{-3/2})\), including bounded negative w.
The convolution now omits both ends of length \(\gg K\), giving
\[
             O_{B,D,U,C}((1+n)^{-3/2}K^{-1/2}).                 \tag{3}
\]

To transfer (3) to actual intervals one needs the factor
\(M/2^n\). The full details below ensure that this factor survives.
Put \(J=\lfloor n^{1/20}\rfloor,\ N=\lfloor n^{1/4}\rfloor\).

* For \(i>J\), the entire suffix determining y modulo \(3^b\)
  is revealed by the first record of EXCHANGE. Whether there is
  a bounded legal competitor of that count and length is known.
  The union over these possibilities is a single record event.
* For \(i\le J\), let \(a=n-j\). Since \(r-b=Q_i\le i\),
  \(a=O_{B,D}(1+J)\). Synchronize at the actual date a.
  With \(q=b-(r-Q_a)\), the competing source is
  \[
              w'=3^{-q}X_a+B',\qquad
              B'=3^{-q}V(u_{[a,n)})-V(f).                      \tag{4}
  \]
  Here \(w'\) denotes the source, distinct in notation from
  the prefix height w. We have \(|q|=O(1+J)\),
  \(3^{\max(q,0)}B'\in\mathbb Z\),
  \(\log(2+|B'|)=O_{B,D,U}(J+\log n)\), by (1) and the original
  lower barrier. Both paths have lower displacement at least
  \(-O_{B,D,U}(J+1)\) over the N dates of comparison.
  Applying CLUSTERS (7) to every possible chart gives a total P
  bound \(O(e^{-c n^{1/12}})\) for any witness not merging at
  equal grade by comparison date N. The union costs at most
  \(\exp(O(J+\log n))\) and the driver after a is fresh.
  Transferring this exceptional event trivially costs a factor at
  most \(O(2^s(n+1)^{3/2})\) in normalized mass, using the fixed
  terminal count and bounded representatives per word.

For the remaining witnesses in the second case the second record
suffices. All needed letters through \(a+N\) and i are available.
When \(q>0\) test \(X_a+3^qB'=0\bmod3^q\), known since
\(q\le Q_a\). For \(q\le0\) no extra trit is needed.
Check the count b and the paired chart equality, then append
the actual suffix. Testing (1) on the common suffix needs only
its total count and minimum relative height. These are unchanged
by every exchange strictly inside it, since the two interchanged
blocks both stay above their entrance. The resulting path has integral
source, positive because its endpoint is positive. Thus there are
no false competitors. Apply BOUNDARY (2) separately to the two
record events, each bounded under P by (3). This proves the
claimed upper limiting mass for this length range.

## 3. Long competitors and a fixed number of extra steps

For \(n+K<j\le n+R\) with R fixed, a bounded witness has source
comparable to M by the affine formula, since (1) implies
\(0\le V(f)\le j3^B/3=o(M)\). At each such length there are
\(O_{B,D,U}(Q(j))\) possible sources as in §1, with dependence
also on the fixed source window for x. Each determines one y and
thus at most \(O_C(1)\) original starts. The sum divided by \(Q(n)\)
has limit superior \(O_{B,D,U,C}(\rho^K)\), **independent of R**.
The argument only takes limits over finite lists of shifts.

It remains to treat \(|j-n|\le K\) for fixed K. We may now
discard arbitrarily small upper limiting mass to assume
\(V(f)\le C'\) for every such witness, by §1 and the same endpoint
multiplicity bound. The choice of \(C'\) may depend on K.
Remove \(\max(n-j,0)=a\) letters from the actual path and
\(\max(j-n,0)=a'\) from the competitor, aligning their remaining
lengths. At the aligned date the two sources are related by
\[
                         Z'=3^{-q}X_a+B'.
\]
Here q is the difference between the remaining odd counts, bounded
in terms of \(K,B,D\). The formula for \(B'\) is exactly (4)
using the shortened words on **both** sides. Their V values are
bounded in terms of C, \(C'\) and K by resetting the starting
point. Thus \(3^{\max(q,0)}B'\in\mathbb Z\) and the list of charts
is **finite independently of n**. Both paths stay above fixed
relative lower barriers.

For any large fixed N, failure of agreement at equal grade by N
of these paired dates is bounded by testing both relative barriers
and nonagreement through N for the fixed chart. This event only
uses the actual prefix through \(a+N\), so it is visible to the
second record for all large n. It need not enforce terminal equality
or even all the arithmetic conditions of an actual competitor.
Under P its probability is \(O(e^{-c N^{1/3}})\) by CLUSTERS (7).
Requiring the actual full word constraints multiplies this by
at most \(O((1+N)(n+1)^{-3/2})\) using the kernel on the remaining
dates with initial height at most \(O_{K,U}(1+N)\) and fixed
bounded terminal height. BOUNDARY (2) therefore makes the normalized
mass tend to zero as N grows, after the limit superior in n.

If the two charts agree, the two finite prefixes ending there give
(2) at depth \(K+N\), with exactly the original score since the
remaining suffix is identical. This proves the localization lemma
by first choosing C, then K, then \(C'\), then N. No constant
chosen in these steps depends on the fixed extra upper cutoff R.
