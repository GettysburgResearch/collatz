# Backward trits and forward bits on paths avoiding 5 modulo 8

**Proposed written theorem.** Let \(x_0,\ldots,x_{n-1}\) be a finite
simple positive trajectory of the shortcut map \(T(2z)=z\),
\(T(2z+1)=3z+2\). Let \(J\) count the adjacent pairs of even states
in this list, including overlaps. For every interval \(I\) of \(X\)
consecutive positive integers,
\[
 \boxed{\quad \#\{i:x_i\in I\}\le C X^{11/20}+10^{11}J .\quad}       \tag{1}
\]
The absolute \(C\) is ineffective. If the path avoids \(5\bmod8\),
then **the bound \(O(X^{11/20})\) holds even with a long initial
halving run**. All gaps between successive odd states then use one
or two halvings. A primitive cycle avoiding that class with \(p\)
odd states has maximum odd state \(\gg p^{20/11}\). The same lower
bound holds for the largest of any \(p\) consecutive odd states on an
escape avoiding the class. These estimates leave possible fast growth
unresolved.

The two legal odd inverse letters have disjoint first trits. Thus at
depth \(P\) there are at most \(2^P\) possible terminal residues modulo
\(3^P\). This alone gives exponent \(\log_3 2=0.6309\ldots\). We use
**three blocks of previous odd steps and one block of subsequent
binary letters**, estimating all four fourth powers. We separately
weight the prefix controlling the largest carry. The use of short
arithmetic separation follows [PR229, unrestricted windows](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/FREE.md)
and its [different avoidance argument for 7 modulo 8](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/SEVEN.md).
The only external theorem used below is the classical p-adic Subspace
Theorem in dimension two. The small numerical certificates are checked
in [Five.lean](Five.lean).

## Odd gaps and one-scale alternatives

Write the odd states as \(y_i\) and
\[
 2^{e_i}y_{i+1}=3y_i+1,\qquad e_i\ge1 .
\]
The sum of \((e_i-2)_+\) on all complete gaps is at most \(J\).
Use the constants
\[
 \gamma=\log_2 3\in(1.5849,1.585),\quad \delta=10^{-6},\quad
                  w=7/6,\quad u=7/5.
\]
At a large integer scale \(b\) set \(P=3b\). Consider visits \(y_i\)
to an interval of length at most \(3^P\), with \(P\) complete odd gaps
in each direction and total \(\sum(e-2)_+\le\delta b\) on them.
Let \(S\) be the total of the \(P\) preceding exponents.

* The visits with \(S\ge1.584 P\) number \(O(2^{2.611 b})\).
* For \(S<1.584 P\), group by \(S\) and move all these dates back
  \(P\) odd steps. For each of the \(O(b)\) possible totals the new
  points are in an interval of length at most
  \(3^{3\lfloor0.9998 b\rfloor}\).

For the second assertion the earlier odd state is
\((2^S y_i-C)/3^P\), with
\[
 C=\sum_{j=0}^{P-1}2^{S_j}3^{P-1-j},
\]
where \(S_j\) is the sum of the first \(j\) gaps in the word. Since
\(S_j\le2j+\delta b\), we have \(C\le P2^{2P+\delta b}\).
Thus the new diameter is at most
\(2^{1.584P}+P2^{(2-\gamma)P+\delta b}\), sufficient even after
rounding to an integer interval.

## The modular equation for large S

Partition the preceding word into three chronological blocks of \(b\)
odd steps. For a block \(v\), use \(S_j(v)\) for its prefix total and
\(C(v)\) for the same carry formula with depth \(b\). Pick a block
and a prefix of length \(j\), possibly zero, attaining
\[
 R=\max_{v,\ 0\le l\le b}\{S_l(v)-1.585 l\}\ge0,\qquad
                    p=\lceil 1.586 b+R\rceil .
\]
We have \(p\le (2.001+\delta)b+1<P\) and
\[
               C(v)\le b\,2^{1.585 b+R}\le b\,2^{p-0.001b}.          \tag{2}
\]
Fix the three block totals, the maximizing block, \(j\) and its prefix
total, all at polynomial cost in \(b\). Also fix the vector of past
excesses \((e-2)_+\) and the positions of the second zeros of all 00
pairs within the next \(p\) raw parity bits, starting with \(y_i\).
There are at most \(\delta b\) such positions since \(p<P\).
Each of the last two fixings has at most \(2^{30\delta b}\) choices
for large \(b\), by stars and bars and
\(\binom{n}{r}\le (en/r)^r\). For example both are bounded by the
number of nonnegative vectors of length \(3b\) with sum at most
\(\lfloor\delta b\rfloor\).

For block number \(l\) put \(n_l=lb\), and let \(m_l\) be the total
of the exponents from its start to the end of all three blocks. Put
\[
         W_l(v)=[2^{-m_l}C(v)]_{3^{n_l}},
\]
with least nonnegative residues. Composition of the odd-step equations
gives
\[
              y_i=\sum_{l=1}^3 3^{P-n_l}W_l(v_l)+a3^P .              \tag{3}
\]
There are at most five possible integers \(a\), since each summand is
in \([0,3^P)\) and the target interval is no longer than \(3^P\).
The next \(p\) parity bits \(z\) determine \(y_i\bmod 2^p\), denoted by
\(R_2(z)\). Indeed for any first \(h\) bits, translating a start by
\(2^h\) preserves those bits and moves its \(h\)-th state by the odd
integer \(3^{Q_h}\), with \(Q_h\) the number of odd departures. Thus
the next bit determines the next input digit uniquely. We count tuples
satisfying (3) modulo \(2^p\) with \(R_2(z)\) on the left. A tuple
and \(a\) determine the actual integer \(y_i\) by (3), so simplicity
makes this an upper bound for the number of dates.

## Separation of a fourth moment

For a function \(g\) on a finite cyclic group use the unnormalized
Fourier sum and normalized counting measure for norms on the dual.
With nonnegative mass assigned to words, the fourth power of the
Fourier \(L^4\) norm of their output measure is the sum of products of
weights over quadruples with the signed output sum zero, with signs
\(+, +, -, -\). Fourier inversion in (3) and Hölder thus bound the
weighted count by the product of four such norms.

For one of the three blocks, write \(n=n_l,m=m_l\), and use
\(\Delta\) for the signed sum over a quadruple. Since \(3^{P-n}\)
is odd, the moment condition implies \(2^p\mid\Delta W\).
We claim
\[
                          3^b\mid\Delta C .                          \tag{4}
\]
If \(n=b\), then \(2^p>2\cdot3^b\) for large \(b\), giving
\(\Delta W=0\), which suffices by the definition of \(W\).

Otherwise set \(U=2^m\Delta W\), \(V=U-\Delta C\). Then
\(2^{m+p}\mid U\), \(3^n\mid V\), and
\(|U|,|V|\ll2^m3^n\). The last bound follows from
\(C(v)<2^{S_b(v)}3^b\) and \(m\ge S_b(v)\).
If \(U-V\ne0\), both coordinates are nonzero by (2) and
\(\gamma n\ge 2\gamma b>p\). With forms \(U,U-V\) at infinity
and the two coordinate forms at 2 and 3, the product of absolute values
is at most
\[
          O(2^m3^n\,b\,2^{p-0.001b}\,2^{-m-p}3^{-n})
                                      =O(b\,2^{-0.001b}).
\]
Divide both coordinates by their gcd, which cannot increase this product.
The height is at most \(2^{O(b)}\), so the
[p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
places all such pairs for sufficiently large \(b\) on a fixed finite
union of rational lines. But \(|U-V|/|U|\) is nonzero and tends
uniformly to zero by (2) and \(|U|\ge2^{m+p}\), impossible on those
lines. Thus \(\Delta C=0\) for these blocks, proving (4).

## The two finite energy bounds

On the three past blocks give each letter \(e=2\) weight \(w\),
increased to \(wu\) on the selected maximizing prefix. Give every
other letter weight one. We show that the product of the first three
Fourier norms is at most
\[
              O\big(2^{0.752(3b-j)+1.046j+8\delta b}\big).          \tag{5}
\]
The total \(S_b(v)\) of each moment's words is fixed. Thus (4) also
holds for the signed sum of the outputs of the trit maps
\(z\mapsto(3z+1)/2^e\), applied in chronological order to zero,
since those outputs are \(2^{-S_b(v)}C(v)\). Only now drop the totals
and prefix restrictions to bound this trit moment from above.

Break each stretch of letters with no fixed excess and constant
weight into groups of five with fewer than five letters left over.
Read the groups from the end. Once the later letters are fixed, the
moment condition modulo \(3^b\) first requires the four outputs of the
next five-letter group, multiplied by four known ternary units, to
sum to one fixed residue modulo \(3^5\). Indeed each later suffix
acts by an affine map with slope \(3^{\text{length}}2^{-\text{total}}\).
Subtract its constant, divide the common power of three when possible,
and reduce modulo \(3^5\). Earlier groups have no effect on this test.
On passing it one can repeat at the previous group with a new target.

By Fourier inversion and Hölder, the weighted count for **any** units
and target at this five-letter test is at most the ordinary fourth
additive energy for one five-letter output law. Multiplication by a
unit permutes frequencies. The two exact energies for letter weights
\(1,a/d\) are
\[
 \begin{array}{c|r}
  (a,d)& d^{20}\cdot\text{energy}\\ \hline
  (7,6)&122120616684315728641\\
  (49,30)&684245580934566897125050390424412001
 \end{array}
\]
Their fourth roots after removing \(d^{20}\) are less than
\(2^{5\cdot0.752}\) and \(2^{5\cdot1.046}\), respectively.
Each exceptional fixed letter can just be read at its given value.
For leftovers, use the trivial fourth-root cost \(1+wu<4\) per
letter. Across all three blocks at most \(4(\delta b+4)\) letters are
left over. Multiplying these estimates gives (5).

The fourth Fourier norm of the unweighted future law is
\[
                           O(2^{0.462p+\delta b}).                  \tag{6}
\]
In a quadruple with \(\Delta R_2=0\bmod 2^p\), the XOR of each next
four bits is prescribed by all earlier bits. This follows from the
next-digit property above. Split at the fixed second zeros in 00
pairs. On each remaining piece no 00 occurs. If \(h\) arms ended in
zero, at most \(4-h\) can now use zero. Exactly \(k\) new zeros can
be chosen in \(\binom{4-h}{k}\) ways, with parity of \(k\) prescribed.
For each parity \(r\) the vector \(F=(100000,60044,38571,27835,27835)\)
obeys
\[
 \sum_{\substack{0\le k\le4-h\\ k\equiv r\ (2)}}
                \binom{4-h}k F_k\le(18/5) F_h .
\]
Thus the number of quadruples per piece is at most
\(4(18/5)^{\text{length}}\), even with the XOR chosen using the
whole past. At each removed position all four letters are forced
zero. Take fourth roots and use \((18/5)^{1/4}<2^{0.462}\) to get (6).

## Total cost and induction

A retained tuple has at least \(S-P-2\delta b\ge3(0.584)b-2\delta b\)
letters with exponent two, and at least \(R+0.585j-2\delta b\)
such letters on the selected prefix. The loss \(2\delta b\) uses
\(e-1\le2(e-2)\) at exceptional exponents. Divide (5) times (6)
by the resulting weight lower bound and sum the fixed choices.
Use \(\log_2 w>0.222,\ \log_2 u>0.485\). The \(R\) coefficient is
negative since \(0.462<0.485\). The base-two exponent per \(b\),
apart from a polynomial prefactor, is at most
\[
 \begin{aligned}
  &3(0.752)-3(0.584)(0.222)
    +\max(0,1.046-0.752-0.585(0.485))\\
  &\qquad+0.462(1.586)+100\delta
            =2.610063+100\delta<2.611<3(1.5849)(11/20).
 \end{aligned}
\]
The \(100\delta\) includes \(60\delta\) for the two masks,
\(9\delta\) for the energy bounds and at most \(4\delta\)
for removing the weights on exceptional positions. Absorb the
polynomial to prove the first one-scale assertion.

Choose \(b_0=\lceil\log_3 X/3\rceil,\ P_0=3b_0\); bounded \(X\)
costs a constant by simplicity. Discard the first \(4001P_0\) and
last \(P_0\) odd dates. At each retained date inspect those many
complete gaps before and after it. Discard dates with total excess
exceeding \(\delta b_0/2\). Since each gap is charged at most
\(4002P_0\) times, these cost at most \(24012J/\delta\).

On the other dates iterate the one-scale alternatives. Each node
has a fixed shift in the odd dates, one interval, and scale \(b\).
Stop a branch when \(b\le b_0/2\); there are at most \(3^{3b_0/2}\)
visits at that node by simplicity. Otherwise the local excess is at
most \(\delta b\), and all required past and future gaps lie in the
original window. Indeed the scale decreases by a factor at most
\(0.9998\), so at most \(4000\) tests are needed. There are polynomially
many nodes in \(b_0\) because the depth is bounded absolutely.
The first alternative ends the counted dates at its node. The second
passes the others to the next scale at the specified shift. All these
costs, including the discarded end dates, are \(O(X^{11/20})\)
by the strict exponent margins. This proves the odd-state estimate.

An even state in the target interval immediately after an odd one
is counted by applying the odd-state estimate to the interval of
predecessors \((2y-1)/3\) for \(y\in I\), of length at most \(X+1\).
All other even states except possibly the initial state charge \(J\).
This gives (1). When the class \(5\bmod8\) is omitted the complete
gaps have zero excess. Even an incomplete final gap cannot contain
two consecutive even states after its last odd departure. The initial
halving run contains at most \(O(\log(2X))\) members in \(I\), since
they are positive and separated by factors of two. This proves the
stated avoiding bound.

## Scope of the machine check

[Five.lean](Five.lean) recomputes both cleared energies by Kronecker
substitution. At base \(2^{128}\), pack the mass of residue \(r\)
at exponent \(r\), and separately at exponent \(-r\bmod243\).
Multiply the squares of the two packed integers, reduce modulo
\((2^{128})^{243}-1\) and take the low base digit. This gives the
zero coefficient of the cyclic convolution, since the total mass
\((a+d)^{20}\) is less than \(2^{128}-1\), so no carry is possible.
The Lean file checks these concrete calculations, the small binary
table and the power comparisons for the logarithms and the final
rate. With Lean 4.36.0 and Std, warnings as errors, all seven printed
theorems report no axioms. The interpretation of the packed integers,
the Fourier argument, arithmetic separation and the induction are
written mathematics.
