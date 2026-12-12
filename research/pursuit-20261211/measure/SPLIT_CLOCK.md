# Adjacent central weights and a one-sided test at half

**Proposed written theorem.** Fix \(v\to\infty\). Let \(t=v^2,\ n=2t+1\).
For a binary word w of length n in chronological order, set
\[
 B_w=\sum_{i<n}w_i 2^i 3^{\sum_{i<k<n} w_k},\qquad
 D_w=(B_w-2^n)3^{-v}\pmod {2^{n+1}}
\]
using least nonnegative representatives. Define the event and counts
\[
 A=\{2^{n-3v}\le D_w<2^{n-3v+1}\},\qquad
 H_q=\#\{w\in A:\ |w|_1=q\},\qquad
 P_q=2^{3v}H_q/\binom nq .
\]
Take \(v\ge2\). This uses the offset of [Runs](../arithmetic/RUNS.md),
a **narrower** window and a longer word. We obtain three tests,
each of which would suffice by itself to prove universal convergence.

* At the **two middle weights**, prove
  \[
        \liminf_{v\to\infty} v\frac{H_{t+1}-H_t}{H_{t+1}+H_t}\le0 .
                                                                  \tag{1}
  \]
  In particular a tie or a win by the lighter weight infinitely
  often would suffice.
* At just one weight, prove \(\limsup_v P_t\ge 1/2\).
* Alternatively prove \(\liminf_v P_{t+v}\le1/2\).

None of these estimates is established. Unconditionally \(P_t\)
stays bounded away from zero and has upper limit at most half.
The upper limit of \(P_{t+v}\) is finite and its lower limit is at
least half. These directions leave room for a counterexample.
The unconditional probability of A under fair bits is asymptotic
to exactly \(2^{-3v-1}\). The proposed tests ask whether the same
constant holds on specific weight classes of the words.

## 1. The quantitative prediction

Use the odd map \(U(x)=(3x+1)/2^{\nu_2(3x+1)}\) on positive odd
integers. Let \(E_v(x)\) count all shortcut steps to the v-th
successor under U and put
\[
 d_x=d_x(v)=2-E_v(x)/v,\quad
 W_x=f(x)e^{-d_x^2/4}
\]
with the [real stationary density](../arithmetic/DENSITY.md) f.
Every sum over x below runs over the positive odd integers. We propose
\[
 \begin{split}
   P_q&=\sum_x W_x\exp((q-n/2)d_x/v)+o(1),
                      \qquad |q-n/2|\le Cv,\\
   v\frac{H_{t+1}-H_t}{H_{t+1}+H_t}
       &=\frac12\frac{\sum_x d_x W_x}{\sum_x W_x}+o(1).
 \end{split}                                                       \tag{2}
\]
The first estimate is uniform for any fixed C. Its error alone
would be too large for the second one.

By [Diagonal, (4)](../arithmetic/DIAGONAL.md), \(\sum f(x)=1/2\).
For fixed x arriving at 1 we have \(d_x\to0\).
Otherwise \(1/4-(\log_2 x)/v\le d_x\le1\) by
[the all-prefix estimate](../arithmetic/OneBit.lean).
In every case \(v\le E_v(x)\le 2v+\log_2 x\) by
\(3u+1\le4u\). Thus (2) gives all the assertions above by truncation.
For example \(e^{-d^2/4}\) is strictly less than one on
\([1/4,1]\), and \(e^{d-d^2/4}\) is strictly greater than one there.
Any fixed counterexample contributes a strictly positive margin in
all three tests because \(f(x)>0\). For (1) the lower limit would
be at least \(\frac14 e^{-1/4} f(x)\). The Gaussian in (2) makes
the relevant functions of d bounded even for the tail of the sum.

There is also an exact interpretation of \(H_q\) for \(q\ge v\).
Count the integers p in the interval defining A for which
\(-p/3^{q-v}\) has q odd inputs in n steps and ends at a
positive odd integer. Indeed the affine equation is
\[
             B_w=2^n y+3^v p,\qquad y>0\text{ odd}.
\]
The residue test is equivalent to this lift since \(3^v p<2^n\).
[SplitClock.window](SplitClock.lean) proves the lift selects the
actual prescribed path by testing parity at every step, with signed
numerators. At a fixed weight the words for distinct p are distinct,
and a given p fixes the entire trajectory there. Comparing the two
central weights changes the assigned denominator by a factor of three.

## 2. Reading the prescribed last part of the word

Couple all lengths by taking independent fair bits in **reverse**
chronological order from the outside of the affine composition.
Use the joint real and ternary stationary pair \((R,Z)\)
of [Diagonal](../arithmetic/DIAGONAL.md). Let F say that for some
positive odd y we have
\[
   Z\equiv y\bmod 3^v,\qquad
   \epsilon\le R-y<2\epsilon,\qquad \epsilon=3^v 2^{-3v}.
\]
This y is unique. Replacing \((R,Z)\) by \(B_w/2^n\) in both
coordinates gives exactly A. More generally use only the first
\(L=256v\) outer bits, producing \(A_L\) with the same normalized
window. We always work at v sufficiently large that \(L<t\).
After multiplication by \(2^{3v}\), both replacements cost
exponentially little probability. In fact the ternary error is at
most \(2^v(3/4)^L\), and using the half moment,
\[
  \Pr(R-R_L>2^{-5v})\ll
           2^{5v/2}\big((1+\sqrt3)/(2\sqrt2)\big)^L.
\]
The cost of being within \(2^{-5v}\) of any real boundary is
\(O(2^{-5v})\) by \(f(u)\ll(1+u)^{-2}\). The same estimates hold
at n. Since conditioning on any individual weight in (2) costs
at most \(O_C(v)\), this error is harmless even after another
factor v.

Exactly as in [Diagonal, (6)–(7)](../arithmetic/DIAGONAL.md),
F decomposes into disjoint pieces indexed by x. The first v ones
in outer order must specify the reverse of the first v gaps of
x, ending at \(y=U^v(x)\). This fixes \(E=E_v(x)\) bits with
probability \(2^{-E}\). On the independent remaining real series
\(R'\), the required event is
\[
                 x+h\le R'<x+2h,\qquad h=2^{E-3v}.
\]
Consequently the scaled mass is exactly
\[
                 2^{3v}\Pr(F)=\sum_x\frac1h\int_h^{2h} f(x+a)\,da
                 \ \longrightarrow\ 1/2 .                         \tag{3}
\]
Each term tends to \(f(x)\) by continuity at positive integers
and is dominated by \(O(x^{-2})\).

Write \(V_L\) for the number of ones in the L outer bits and
\(D_L=2V_L-L\). We need only the following conditional concentration,
for each fixed x separately:
\[
                D_L/v=d_x+o_{\Pr}(1)\qquad
                   \text{on the piece of F at x}.                \tag{4}
\]
We give an elementary proof using the real density bounds below.
It avoids requiring a local central limit theorem inside this
exponentially short window.

## 3. Concentration of a real section

For fixed x, \(2^{-2v}\le h\le x2^{-v}\). After the prescribed bits
we have \(M=L-E\) fresh bits to examine. Conditional on
\(x+h\le R'<x+2h\), we claim their signed sum is \(o_{\Pr}(v)\).
The probability of this conditioning is asymptotic to \(h f(x)\).

For the first i outer bits of these fresh bits write q for their
number of ones and B for their offset in chronological order.
Set
\[
       r_i=2^i h/3^q,\qquad a_i=(2^i x-B)/3^q .
\]
The untouched real tail must lie in
\([a_i+r_i,a_i+2r_i)\). For \(r_i\le2\) and fixed i and q,
each possible prefix has conditional probability at most
\[
        C_x 3^{-q}(1+\max(a_i,0))^{-2},\qquad a_i\ge-4,            \tag{5}
\]
and zero below that range. This follows by integrating the density
and multiplying by \(2^{-i}\). The integers \(p=3^q a_i\) are
distinct by [offset injectivity](../symbolic/Symbolic63Residual.lean).
By summing (5) and taking a union bound over the \(O(v^2)\)
pairs we may exclude \(a_i>v^6\) at cost \(o(1)\).

For \(q\ge v^{1/3}\) look at the **last q bits** in the
outer-to-inner prefix. Read backwards, they are the first q
forward parities from \(p/3^q\) by the affine equation with
endpoint x, including negative p. The first q bits run uniformly
over words as p runs through any block of \(2^q\) consecutive
integers. To see this, shifting p by \(2^k\) leaves the first k
bits fixed and flips the next by the odd multiplier, just as for
[positive numerators](MeshClock.lean). By (5) and the ordinary
fair-bit bound, the conditional cost of these q bits having
absolute signed sum above \(qv^{-1/16}\) is at most
\(O_x(e^{-c qv^{-1/8}})\) for each pair i,q. Indeed sum (5) in
unit intervals of \(a_i\), each containing at most \(3^q\)
integers p, and cover those p by full binary periods with at most
a factor two loss. The union over all the pairs costs \(o(1)\).

At \(i_0=\lceil v^{3/4}\rceil\) we already have \(q\ge v^{1/3}\)
on the retained event. Here \(2^{i_0}2h<1\), so \(B\le 2^{i_0}x\).
Equality is impossible since a nonempty set of ones gives a
least nonzero binary place strictly below \(i_0\), and the empty
set gives zero. Therefore
\[
          0<2^{i_0}x-B\le v^6 3^q.
\]
If \(q<v^{1/3}\) this contradicts the binary weight bound
\(i_0\le q^2+\lceil\log_2(v^6 3^q)\rceil\)
from [Digits.borrow and Digits.sparse](../arithmetic/Digits.lean).

Stop at the first i with \(r_i\ge1\), or at M if earlier.
Every tested prefix then has \(r_i\le2\). Erase a block of q
bits at the right end of the stopped prefix using its current q.
Repeat with the shorter prefix while its length is at least
\(i_0\). The signed sum up to the stopping date has absolute
value at most \(Mv^{-1/16}+i_0=o(v)\). If a crossing occurred
before M, there are at most \(O(v^6 3^q)\) retained prefixes at
each pair i,q. Each has **unconditional** probability
\(2^{-i}\le h3^{-q}\) at the crossing. Thus a deviation of
size \(\eta v\) among the remaining independent fair bits, for
fixed \(\eta>0\), costs at most \(O(v^8 h e^{-c_\eta v})\)
before conditioning. This proves the claim and hence (4), since
the prescribed E bits have signed sum \(2v-E\).

## 4. Filling the two central weights

For a fixed pattern on the outer L bits, the likelihood ratio
of uniform weight q to fair bits is
\[
 \frac{b_{n-L}(q-V_L)}{b_n(q)}
    =\exp\left(\frac{2(q-n/2)D_L}{n}
                     -\frac{D_L^2}{2n}+o(1)\right),\qquad
     b_m(i)=2^{-m}\binom mi .                                    \tag{6}
\]
This follows from Stirling's formula uniformly since both deviations
are \(O_C(\sqrt n)\) and \(L=o(n)\). In particular the ratio is
bounded independently of the pattern. For \(A_L\) take its
expectation against (6) on the fair experiment, then replace
\(A_L\) by F inside that expectation. By (3)–(4) and truncating
the sum in x we obtain the first part of (2).

Finally let u and z be the number of ones and zeros among the L
outer bits. Put \(a=t-u,\ b=t-z\). For each pattern, the numbers
of completions to the upper and lower middle weights respectively are
\(H=\binom{a+b+1}{a+1}\) and \(J=\binom{a+b+1}{a}\). Exactly
\[
          (n-L+1)(H-J)=(u-z)(H+J).
\]
[SplitClock.central](SplitClock.lean) proves this by Pascal recursion.
Sum over the patterns in \(A_L\). The central binomials at n are
equal, so \(H+J\) weights the patterns by the sum of the two
likelihood ratios in (6) up to a common factor. Their limits
along each fixed x in the sense of (4) give the weight
\(2\exp(-d_x^2/4)\) up to \(o_{\Pr}(1)\). Apply (3)–(4) again,
now also with the bounded variable \(D_L/v\).
Since \(v^2/(n-L+1)\to 1/2\) and the scaled denominator is bounded
below, this proves the second part of (2), using the exponential
replacement errors in §2. The remaining problem is to bound the
sign or size of this bias independently of the orbit formula.
