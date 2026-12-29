# Symmetric local changes of ordinary parity words

**Proposed theorem, 29 December 2026.** Use the shortcut
\(T(x)=x/2\) for even integers and \(T(x)=(3x+1)/2\) for odd
integers. Bits are chronological, with 1 denoting an odd departure.
All logarithms here are binary.

A word \(w\) of length \(h\) and weight \(b\) has affine map
\[
     F_w(x)=\frac{3^b x+C(w)}{2^h}.
\]
The numerator starts at zero. Appending a 0 leaves it unchanged
and appending a 1 replaces it by \(3C(w)+2^h\).
Call a word a **center** if two other words of the same length
and weight have numerators \(C(w)-e,C(w)+e\) for some integer
\(e>0\). For example \(10001\) has numerator 19, with alternatives
\(01100\) and \(00101\) of numerators 10 and 28.
A center in a longer word is a contiguous factor having this property.

## Statements

Let \(M(w)\) be the maximum number of pairwise disjoint centers
of length at most 19 inside \(w\), and let \(\eta=2^{-20}\).

1. For every \(H\ge1\) the number of words of length \(H\) with
   \(M(w)\le\eta H\) is at most \(2^{1042+0.498H}\).
2. The same upper bound holds for the number of distinct integers
   in any interval of width less than \(2^H\) whose first \(H\) departures
   have so few centers. In particular, among \(N\) distinct states
   in an interval of width \(O(N^2)\), take
   \(H=2\log N+O(1)\) large enough that \(2^H\) exceeds the width.
   All but \(O(N^{0.996})\) have more than \(\eta H\) disjoint centers
   over their next \(H\) departures. The states need not be consecutive.
3. In a simple path of \(N\) consecutive departing states contained
   in such an interval, there are \(\Omega(N)\) disjoint centers in
   the \(N\)-bit word. This includes a whole primitive integer cycle of
   such width. The claim also applies separately to each fixed
   positive fraction of that path, with constants allowed to depend
   on the fraction and the width bound.
4. If the \(H\)-bit word of \(X\ge 2^{H-1}\) has \(m\) disjoint
   centers, there are at least \((3^m-1)/2\) distinct integers
   \(0<r<2^{H-1}\) with
   \[
       T^H(X+r)+T^H(X-r)=2T^H(X).
   \]
   Both neighboring positive integers make exactly the same number
   of odd departures through time \(H\) as \(X\). The same midpoint
   and count identities hold at every date outside the interiors of
   the chosen centers. In particular all but \(O(2^{0.498H})\)
   of the integers in \([2^{H-1},2^H)\) have at least
   \((3^{\eta H}-1)/2\) such symmetric pairs.

The constants are deliberately conservative. Part 4 describes actual
integer trajectories. The two endpoints may merge, and the statement
does not imply that a trajectory descends. The local count does not
guarantee many centers at any single prescribed start.

## Verification of the word count

Let \(A_j\) be the set of length-\(j\) words containing no center of
length at most 19. For \(1\le j\le19\) form \(A_j\) by appending a
bit to each member of \(A_{j-1}\), retaining a word if its suffix of
length \(j-1\) also belongs to \(A_{j-1}\) and the word itself
is not a center. This covers all proper factors. Test the last
condition against the sorted list of **all** numerators of length
\(j\) with the given weight, including those of words previously
excluded. Seeking two distinct entries with sum twice the target
by moving the two outer pointers inward is exact. When the sum is
too small, the smaller entry cannot pair with any remaining entry.
The case of a sum too large is symmetric.

Use vertices \(A_{18}\), with an edge for each word in \(A_{19}\)
from its 18-bit prefix to its 18-bit suffix. Initialize one path of
length zero at every vertex. At each step replace a vertex count by
the sum of its successors' preceding counts, once per edge.
The finite computation gives
\[
   |A_{18}|=3566,\qquad |A_{19}|=4752,\qquad
   \max_v \#\{\text{paths of length }1024\text{ starting at }v\}<2^{507}.
\]
Here the maximum has exactly 507 bits. [Centers.cpp](Centers.cpp)
recomputes the lists and path counts using standard C++17. The
numerators are bounded by \(3^{19}\), the counts use checked
512-bit additions, and the program exits with failure on a mismatch.

```sh
c++ -O3 -std=c++17 Centers.cpp -o /tmp/check-centers
/tmp/check-centers
```

For \(H\ge18\), start with 18 bits, then take
\(B=\lfloor(H-18)/1024\rfloor\) blocks of 1024 new bits, leaving a
final remainder of fewer than 1024 bits. Call a block bad if it and
its preceding 18 bits together contain a center of length at most 19.
Otherwise it has fewer than \(2^{507}\) possible continuations for
any given past, by the graph calculation. For a bad block use the
trivial bound \(2^{1024}\). Among \(b\) bad blocks at least \(b/2\)
have indices of one parity. Their enlarged intervals are disjoint.
Consequently \(b\le2M(w)\). Counting all \(2^B\) possible
patterns of bad blocks gives the bound
\[
  2^{1042+B+507B+(1024-507)2\eta H}
   \le 2^{1042+0.498H},
\]
since \(508/1024+1034\eta<0.498\). Shorter words satisfy the
bound trivially.

## Transfer to states and paths

Each word describes exactly one residue class modulo \(2^H\).
Indeed \(3^b X+C(w)\equiv0\pmod{2^H}\) has exactly one solution
class, and integrality of the final affine value forces all bits.
For the last assertion, invert the path from that value using
\(v\mapsto 2v\) or \(v\mapsto (2v-1)/3\).
Each intermediate value has odd denominator and the prescribed parity.
The forward formulas from an integer have power-of-two denominators,
so these values are integers. This also proves distinctness of all
numerators at a fixed length and weight.

In an interval of width less than \(2^H\) no two distinct integers
have that same residue, proving part 2. For part 3 discard the final
\(H-1\) start dates. The remaining dates include \(N-o(N)\) good
ones, whose windows fit entirely in the word. Group the dates by
their residue modulo \(H\). One class contains at least
\((N-o(N))/H\) good windows, all disjoint. This gives at least
\(\eta(N-o(N))\) centers. A subinterval of length at least \(cN\)
for fixed \(c>0\) inherits a quadratic width bound in its own length.

## Symmetric integer pairs

Choose one pair of alternatives for each of \(m\) disjoint centers.
Write \(w(a)\), \(a\in\{-1,0,1\}^m\), for the word obtained by
choosing the lower numerator, the original, or the higher numerator
in each position. We have
\[
     C(w(a))= C(w)+\sum_{i=1}^m a_i e_i\,2^{p_i}3^{s_i},
\]
where \(p_i\) counts all departures before center \(i\), and \(s_i\)
counts odd departures strictly after it. These exponents do not
depend on any choices. All resulting words are distinct, so the
displayed numerators and their residues modulo \(2^H\) are distinct.
For each nonzero \(a\), choose the centered representative of
\[
       r\equiv -3^{-b}\big(C(w(a))-C(w)\big)\pmod{2^H}.
\]
Negating \(a\) negates the residue, and these two residues are
distinct. In particular neither is zero or half the modulus.
Exactly one sign gives \(0<r<2^{H-1}\). The words from \(X+r\)
and \(X-r\) are then \(w(a)\) and \(w(-a)\). Their affine maps
have equal slope and opposite intercept changes at every completed
center and at every date not internal to one. This proves part 4.

### Nondegeneracy before the first descent

If additionally \(T^j(X)\ge X\) for all \(0\le j<H\), then
every pair constructed above with \(r>3^{19}H\) satisfies
\[
         T^j(X-r)<T^j(X)<T^j(X+r)
\]
at all the indicated boundary dates \(0\le j\le H\). Thus at most
\(3^{19}H\) of the pairs need be discarded to ensure strict order
whenever that extra hypothesis holds. This also applies if the first
descent occurs exactly at time \(H\).

Indeed, let \(A_j\) be the prefix slope through time \(j\) for the
original word. Multiplying the step equations gives
\[
 A_j=\frac{T^j(X)}X
       \prod_{i<j:\,w_i=1}\left(1+\frac1{3T^i(X)}\right)^{-1}
       \ge e^{-1/3}\quad (j<H),
\]
since \(X\ge 2^{H-1}\ge H\). Any modified prefix slope at time
\(j\) is at least \(3^{-19} A_j\), because only a single incomplete
center can affect the prefix weight. For any of the three trajectories
from \(Y\), with bits \(w'_i\) and prefix slopes \(A'_i\), one has
\[
       T^j(Y)/A'_j=Y+\sum_{0\le i<j}\frac{w'_i}{3A'_i}.
\]
Each sum lies between zero and \(3^{19}H\), so at common-slope
boundaries the claimed order follows.
