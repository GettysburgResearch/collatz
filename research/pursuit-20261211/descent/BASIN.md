# Asymptotic occupation above four times the basin minimum

**PROPOSED written theorem with an exact finite replay.** Work on the
positive odd integers under
\[
 f(x)=(3x+1)/2^{a(x)},\qquad a(x)=v_2(3x+1).
\]
A component comprises all positive odd integers whose forward paths
ever meet a specified path, with separate meeting times allowed. Let m
be the minimum in the **entire component**. In particular the component
is closed under every positive odd predecessor. If the path cycles, m
can be strictly smaller than the least state on the cycle.

Set \(\gamma=\log_2 3\), \(l=\lceil\log_2(m)/(3\gamma)\rceil\),
\(n=4l\) and \(t=2^{-32}\). Call a site marked if
\[
                 x\ge4m\quad\text{or}\quad 2m-14000\le x<2m.
\]
For all sufficiently large m, the number of **distinct** x in this
component for which the sites at times 0 and n are unmarked and at
most \(tn\) of the dates \(0,\ldots,n-1\) are marked is at most
\[
                              m^{1/3-1/70000}.                       \tag{1}
\]
This statement uses the classical p-adic Subspace Theorem. There is
no upper bound imposed on the sizes of marked sites.

**Source-qualified consequence.** Put \(\delta=2^{-42}\). In all but
finitely many positive integer cycles of least odd period p,
\[
          \#\{x\text{ on the odd cycle}:x>(4+\delta)m\}>\delta p.     \tag{2}
\]
This step imports the upper bound of three on the irrationality
exponent of \(\gamma\) stated in [Chudnovsky, Theorem
11.1](https://arxiv.org/html/2610.28079v1#S11). Without importing it,
a sequence violating (2) would give rational approximations of
exponent strictly greater than three. No effective threshold follows.
This result leaves open existence of a cycle or an escape, and gives
no bound of this form relative to the minimum on a cycle alone.

The folded source and sparse exceptional dates build on
[PR228, 40982e3, physical outliers](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/PHYSICAL_OUTLIER_OCCUPATION.md)
and its [four-segment antecedent](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/EXACT_FINITE_FOUR.md).
The additional ingredient here is an inverse path restriction on
entire component words, strong enough to cross the cube-root exponent
in the four-segment estimate.

## Inverse paths at the component floor

If \(x<4m\), then \(a(x)\le2\). Otherwise \(x\equiv5\pmod 8\),
and the odd integer \((x-1)/4<m\) has the same odd successor.
We need a stronger exclusion. Consider a finite actual word of
exponents \(a_0,\ldots,a_{r-1}\) from \(\{1,2\}\) along the
sites \(x_0,\ldots,x_r\), beginning with \(a_0=2\).

Starting with \(y_r=x_r\), construct a second path backwards, with
\(y_{i+1}=2^h x_{i+1}+D\). Begin at \((h,D)=(0,0)\). To prepend a
step of exponent \(b\ge1\), set
\[
 k=h+b-a_i,\qquad
 D'=\frac{2^k+2^bD-1}{3},\qquad y_i=2^k x_i+D'.
\]
When \(k,D'\) are nonnegative integers this constructs a positive odd
integer predecessor. Indeed \(3y_i+1=2^b y_{i+1}\), so \(y_i\)
is odd and its exponent is exactly b. Use this through date 1, with
\(0\le k\le9\). If we reach \(y_1=x_1+D\) with
\(D\equiv1\pmod 3\) and \(D\le10000\), choose exponent 1 at date 0.
The result is a positive odd integer
\[
             y_0=(2y_1-1)/3=x_0/2+(4D-1)/6.
\]
Here \(x_1=(3x_0+1)/4\equiv1\pmod3\). If \(x_0<2m-14000\) then
\(y_0<m\), impossible in the component. Thus this exponent word
is forbidden at all such starts. The bound 9 only limits the finite
search for alternate paths.

[The list](basin_words.txt) contains 855 forbidden words, each of
length at most 25. The verifier independently constructs reachable
pairs \((h,D)\) from the end of each word and checks the stated
criterion. Exhaustion of all forbidden words is unnecessary.

## Folded words and the four-track count

Write \(Z_i=2^{g_i}x_i\in[4m,8m)\), with \(g_i\) an integer,
\(c_i=2^{g_i}\). Then with
\(\phi_i=\log_2(Z_i/(4m))\), the windings b satisfy
\[
 \begin{split}
   2^{b_i}Z_{i+1}&=3Z_i+c_i,\
   \phi_{i+1}&=\phi_i+\gamma+\log_2(1+1/(3x_i))-b_i,\
   a_i&=b_i+g_{i+1}-g_i.
 \end{split}                                                        \tag{3}
\]
Thus \(b_i\in\{1,2\}\) for large m. On unmarked dates
\(c_i=2+2w_i\) for a bit \(w_i=g_i-1\), with \(w_i=1\)
precisely when \(x_i<2m-14000\). Two consecutive unmarked dates
must have \(a_i=b_i+w_{i+1}-w_i\in\{1,2\}\). In particular a bit
cannot decrease on a winding 1 or increase on a winding 2. The
forbidden list applies whenever the starting bit is 1.

First consider any *ordinary rotation calendar*
\[
 b_j=\lfloor u+(j+1)\gamma\rfloor-\lfloor u+j\gamma\rfloor.
\]
On a run of r consecutive unmarked dates, count ordered quadruples
of bit words satisfying the preceding transition and forbidden-word
conditions and
\[
                w^{(1)}+w^{(2)}=w^{(3)}+w^{(4)}
                     \quad\text{at every date}.
\]
There are six possible columns, grouped as all zero, all one, and the
four mixed columns. We claim the uniform upper bound
\[
                    2^{5000}\,2^{(\gamma-1/10000)r}.              \tag{4}
\]

### Two recurrence blocks

Take \(\theta=\{13\gamma\}\), \(e=665\gamma-1054>0\) and
\(d=1539-971\gamma>0\). The interval
\(I=[\theta-e,\theta+d)\) is inside the fundamental unit interval.
Every rotation calendar enters I within 1,635 steps. In fact the
cyclic gaps of the points \(\{j\gamma\}\), \(0\le j<1636\), are
all strictly below \(e+d\). For all \(13\le j\le984\),
\(e\le\{j\gamma\}\le1-d\). Hence every start in I has the same
first 971 windings, those from \(\theta\). If the phase is less
than \(\theta+d-e\), advance 665 steps, adding e modulo one.
Otherwise advance 971 steps, subtracting d. In either case the new
phase is in I. Therefore a run consists of a bounded prefix, successive
blocks of 665 or 971 transitions, and a final remainder of less than
971 transitions. These facts are checked by
[exact integer comparisons](basin_rotation.py), using
\(2^{\{j\gamma\}}=3^j/2^{\lfloor j\gamma\rfloor}\).

### The finite transfer bound

Start each whole block with empty memory, retaining the actual
column. Count all six possible columns at the next date, rejecting
any transition with an exponent outside \(\{1,2\}\). In each track
maintain a suffix of the exponents already seen, itself a proper
prefix of a listed word, or the empty suffix. When appending an
exponent, inspect all suffixes of the resulting string. For a suffix
of length L and exponent sum S, its starting bit is exactly
\[
             w_{\rm end}+B_{j+1}-B_{j+1-L}-S,                     \tag{5}
\]
where \(B_j\) denotes the binary winding sum through j transitions,
up to an additive constant. This follows from (3). Reject a listed
word only when (5) is 1. Otherwise keep the longest available prefix
suffix with starting bit 1, or empty memory. One may omit prefixes
which already contain a listed word at the front.

To control the size of the calculation, retain one track of maximal
memory length, shortening the other three to lengths at most 11 by
the same suffix operation. Discarding memory can only let additional
words through. Every remembered suffix is genuine by induction, so
no actual permissible track is rejected. To combine equivalent
registers one may reorder the two members within either pair and swap
the two pairs. The verifier uses exactly these symmetries after every
step. For each incoming history the running permutation gives a
bijection of the six candidate next columns. Grouping histories after
permutation therefore preserves multiplicities, even with ties in the
memory rule. End counts need only the three column groups.

Use initial mass \(v=(970,1980,4780)\) on the three groups, the
mixed mass split equally. The three group counts define a nonnegative
linear upper transfer before rounding, since an empty-memory start in
any mixed column has identical canonical register. The verifier
multiplies v by \(10^{12}\), divides each outgoing weight by three
at each transition rounding **up**, and checks all three resulting
components below \(0.9\cdot10^{12}v\) at both block lengths. Here
are the integer upper counts.

| Length | All zero | All one | Mixed together |
|---:|---:|---:|---:|
| 665 | 815027482673090 | 1679645094262515 | 4046257687132408 |
| 971 | 718727774857915 | 1481162772318043 | 3568149965414833 |

The full integer replay from this directory uses Python 3 and C++17
with assertions enabled.

```sh
python3 -B basin_rotation.py
g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic basin_count.cpp -o /tmp/basin_count
/tmp/basin_count < basin_words.txt
```

[Verifier source](basin_count.cpp). The count sums have overflow
checks and the table compares full keys. The replay is a finite
computer check outside the Lean kernel.

The resulting transfer for a whole block of length L maps v below
\(0.9\,3^L v\), before the artificial division by three. Recall
\(0.9<2^{-971/10000}\). Iterate by monotonicity, forgetting all
memory at each boundary. For a prefix and suffix use at most six
choices per date. These two portions total at most \(1635+970\)
transitions, each losing at most \(1+1/10000\) bits relative to the
claimed rate. The first column and comparison with v cost at most a
factor \(6\sum v_i/\min v_i<64\). This proves (4), including
short runs.

## Counting launches

Consider an actual n-transition window in (1). Its calendar agrees
with some ordinary rotation calendar through all n transitions.
Indeed the total angular correction is at most \(n/(2m)\). Distinct
thresholds \(\{-j\gamma\}\) for \(0\le j\le n\) have spacing
greater than this for large m. To see this without an irrationality
exponent input, the p-adic Subspace Theorem gives
\(\|j\gamma\|\ge 2^{-o(j)}\). Apply it to
\((3^j,2^{\operatorname{round}(j\gamma)})\) with the first
coordinate and the difference at infinity, and the coordinates at
2 and 3. An exponentially close subsequence would lie in finitely
many rational lines, impossible by unique factorization. This also
gives \(\min_{1\le j\le n}\|j\gamma\|\ge 2^{-o(n)}\).
Thus an interval of starting phases of length \(n/(2m)\) encounters
at most one threshold, and a single shift of the starting phase
reproduces all floor decisions. At a wrap of the starting phase itself
one can keep the original phase since no positive-date threshold is
encountered. There are at most \(n+1\) calendars.

Fix a calendar and a set of h marked dates. Record whether each is
near \(2m\) or at least \(4m\). In the latter case record the true
grade, even if negative. Along any run of L high dates write the
grades as \(-d_j\) with \(d_j\ge0\). The preceding site is low
and (3) implies \(d_1=0\), \(d_{j+1}\le d_j+1\). With \(d_0=0\)
the nonnegative increments \(1+d_{j-1}-d_j\) sum to at most L,
giving at most \(\binom{2L}{L}\le4^L\) possibilities. Thus the
extra choices after fixing the positions are at most \(8^h\).
Every marked tag is now fixed. At marked positions assign the
variable bit w the dummy value zero.

Put \(B_j=\sum_{i<j} b_i\). Within one such class subtract the
recurrence for a single realized reference path. This cancels the
fixed rational tags exactly. Both endpoint labels are integers.
By iteration of (3) the initial labels satisfy the congruence
\[
        Z_0\equiv c_* - 2\sum_{i<n}2^{B_i}3^{-i-1}w_i
                             \pmod {2^{B_n}}                       \tag{6}
\]
for a common translate \(c_*\). No modulus is applied to an unfixed
rational. Every full word determines at most one actual launch,
since \(Z_0\in[4m,8m)\), \(2^{B_n}>4m\) for large m, and the
integer label determines its odd part.

Split the bits into four segments of length l. For a segment beginning
at j set \(v=j+l\), \(k=B_n-B_j\), and
\[
 C=\sum_{a=0}^{l-1}3^{l-1-a}2^{B_{j+a}-B_j}w_{j+a},
 \qquad W=[-3^{-v}C]_{2^k}.
\]
Brackets mean least nonnegative residue. The calendar gives
\(0\le C\le 2l\,3^l\). At resolution \(s=\lfloor\gamma l\rfloor\)
put \(G=\lfloor2^s W/2^k\rfloor\) in the group modulo \(2^s\).
By (6) twice the sum of the four fractions \(W/2^k\) lies modulo one
in a fixed arc of length \(4m/2^{B_n}=O(2^{-s})\).
Floor quantization adds less than four ticks to the sum error.
Consequently the sum of the four G values has only a bounded number
of allowed residues, uniformly in the class.

### A four-copy separation estimate

On each segment keep all bit strings obeying the unmarked run
conditions, fixing dummy bits at marked dates and ignoring cross-run
restrictions. At each G count the strings with multiplicity. The
fourth power of the Fourier norm, with normalized counting on the
dual and unnormalized transform, counts ordered quadruples with
signed G sum zero, signs \((+,+,-,-)\). For such a quadruple let D
be its signed C sum. The signed W sum is a multiple of \(2^k\)
plus an integer z of magnitude \(O(2^{k-s})\). Therefore
\[
              D=2^k u-3^v z,\qquad u,z\in\mathbb Z.
\]
Only \(2^{o(l)}\) distinct values of D can arise. Indeed the
difference of two such D values takes the form \(U-V\), with
\(2^k\mid U\), \(3^v\mid V\), and
\(|U|,|V|\ll l\,3^v2^{k-s}\). Here \(k\ge s\) and
\(3^v\ge 2^s\). A nonzero difference smaller than
\(2^{s-\epsilon l}\) for fixed \(\epsilon>0\) requires both U
and V nonzero. Use \(U,U-V\) at infinity and the two coordinates at
2 and 3 in the [p-adic Subspace Theorem, Theorem
1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
The product is at most
\[
             O(l\,3^v2^{k-s}2^{s-\epsilon l}2^{-k}3^{-v})
                     =O(l\,2^{-\epsilon l}).
\]
Primitive scaling cannot increase it, and the height is at most
\(2^{O(l)}\). The resulting finite union of rational lines cannot
have nonzero \(|U-V|/|U|\) tending to zero. This proves uniform
spacing at least \(2^{s-o(l)}\), as required since \(|D|\ll l3^l\).

For each fixed D the number of quadruples is bounded by that at
\(D=0\), by Cauchy applied to the multiplicities of pair sums of C.
At zero, reduction modulo three from the last digit forces the signed
bit sum at that digit to vanish since its magnitude is at most two.
Subtract and divide by three, repeating to recover pair equality
at every coordinate. Thus (4) bounds the fourth moment on each
segment by
\[
      2^{o(l)} 2^{5000 r_j} 2^{(\gamma-1/10000)l},
\]
where \(r_j\) counts unmarked runs inside that segment. Across the
four segments \(\sum r_j\le h+4\).

Fourier inversion and Hölder on the four factors bound the number
of full strings for each allowed sum by the product of the fourth
roots of these moment bounds. Sum over all classes and calendars.
Writing \(H_2\) for binary entropy, the upper bound in bits is
\[
 (\gamma-1/10000)l +1250(tn+4)+n(H_2(t)+3t)+o(l).
\]
The term \(H_2(t)\) bounds the cost of the marked positions by the
usual binomial sum, and \(H_2(t)\le34t\). With \(n=4l\) the result
is at most \((\gamma-1/12000)l\) for all sufficiently large l.
Since \(\gamma<8/5\), this proves (1).

## From launch counts to cycle occupation

Along distinct cycles the component minima tend to infinity because
their components are disjoint. Their least odd periods also tend to
infinity. A bounded period gives bounded total exponent and finitely
many words, each with at most one positive cyclic solution. By (3)
the phases become uniformly distributed around the circle. Indeed
each weak limit of their empirical measures is invariant under the
irrational rotation by \(\gamma\), as the errors tend uniformly to
zero. The nonconstant Fourier coefficients therefore vanish.

Suppose (2) fails along such a family. The states in
\([4m,(4+\delta)m]\) all have phases in an arc of length
\(\log_2(1+\delta/4)<\delta\). The number in
\([2m-14000,2m)\) is bounded absolutely by distinctness. Thus at
most \(3\delta p\) dates are marked eventually. Averaging cyclically,
the fraction failing either unmarked endpoint condition or exceeding
\(tn\) marked departures is at most \(6\delta+3\delta/t<1/2\).
Consequently \(p/2\le m^{1/3-1/70000}\) by (1).
But the total exponent A satisfies
\[
         0<A/p-\gamma
          =p^{-1}\sum_i\log_2(1+1/(3x_i)) < 1/(2m).
\]
This gives approximations with exponent strictly greater than three,
also after reduction. The reduced denominators tend to infinity since
the limit is irrational. Applying the cited exponent bound gives
(2). A component may still have arbitrarily large excursions, and
(1) alone does not imply that an arbitrary trajectory ever descends.
