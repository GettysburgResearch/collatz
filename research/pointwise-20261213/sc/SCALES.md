# A uniform count of low-complexity scales on ordinary Collatz paths

**PROPOSED written theorem.** Use the shortcut
$2x_{i+1}=3^{e_i} x_i+e_i$, $e_i=x_i\bmod2$, on positive integers.
Write $p_J(n)$ for the number of distinct length-n factors of the
J consecutive departure parities $e_0,\ldots,e_{J-1}$.
Use binary logs, except that $\ln$ is natural.

For a positive integer A and $j\ge0$, put
$$
          n=2^j,\qquad H=128 A n,\qquad J=64 H.
$$
Call j exceptional for A if **some** ordinary path satisfies
$$
  2^H\le x_0<2^{H+1},\qquad x_i\ge2^H\quad (0\le i\le J),
                  \qquad p_J(n)\le A n .                          \tag{1}
$$

**Theorem.** The number of exceptional j is at most
$$
                        2^{2^{10^8 A}}.                            \tag{2}
$$
This counts scales even when the path varies arbitrarily. Their
locations remain ineffective.

In particular consider one fixed orbit with no repeated state, and
let $p(n)$ count factors anywhere on it. For every H above the
initial log height take the successor of the last visit below
$2^H$. The visit exists and is last by distinctness, and the
successor is below $2^{H+1}$. Thus $p(2^j)>A2^j$ outside the
exceptions in (2) and the initial scales $128 A 2^j\le\log x_0$.
For a finite orbit segment starting below $2^H$, it suffices to
reach $2^{65H+1}$ and take the last such crossing before reaching
that level. There are at least J subsequent steps since each step
at most doubles the value.

Consequently for all sufficiently large L, among $L/2\le j\le L$
at most $2^{\sqrt{\log L}}$ fail
$$
                     p(2^j)> 2^j \left\lfloor
                          \frac{\log\log L}{2\cdot10^8}
                                       \right\rfloor.              \tag{3}
$$
This follows by using the displayed floor as A. Monotonicity of
$p$ then gives $p(n)\gg n\log\log\log n$ on a set of n of
logarithmic density one, by summing over dyadic L. Indeed a whole
interval $[2^j,2^{j+1})$ costs $O(1)$ in logarithmic mass.
Section 8 deduces an explicit lower bound at **every** prefix
length on the number of phrases needed to copy earlier substrings.
A path with sufficiently many different factors can pass the test.
There is no exclusion of escape or of cycles here.

## 1. Prior results and strategy

[Weaver, rStation 173 v1](https://rstation.ai/problems/collatz/papers/173/v1)
gives $p(n)/n\to\infty$, also for signed rationals.
[PR 237, GREEDY §2](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/GREEDY.md)
uses a basis ordered by real size in a shifted system of columns.
We adapt that argument.
[PR 237, DYADIC](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/DYADIC.md)
already gives an unconditional algorithm bounding the number of
low-complexity scales in a related height test. The contribution
here is explicit double exponential dependence on A and hence
the displayed iterated logarithm in (3). See also [rStation 235 v1, Theorem 5.2](https://rstation.ai/problems/collatz/papers/235/v1)
on fixed local forms and a binomial obstruction for returning pairs.
For quantitative interval arguments with periodic descriptions see
[Weaver 15 v2](https://rstation.ai/problems/collatz/papers/15/v2) and
[PR 237, HIGH_PIECES](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/HIGH_PIECES.md).

Here a packing of equal words keeps the number of factors in a
description linear in A. A simplex of translations then fits in
dimension $2^{O(A)}$. We handle exceptional subspaces recursively.
A lost leading column forces a fixed ratio of two different
monomials, up to a bounded number of choices. Passing to the
quotient by that relation drops the number of independent shifts.
The arithmetic inputs are
[Evertse–Ferretti (EF)](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf),
Theorem 2.3, Lemma 15.3 and Proposition 17.5, and
[Amoroso–Viada (AV)](https://iris.unito.it/bitstream/2318/1944876/1/Duke5.pdf),
Theorem 6.2, on nondegenerate unit equations. The proof below gives
the needed intermediate estimates.

## 2. A small list of pieces

For any binary word as in (1), we can factor it into at most
$M=2^{19}A$ nonempty pieces, each of length at most n, for which
the sum of the lengths of the **distinct** pieces is at most
$0.58 J$.

Start with all positions free. Apply either of the following
operations as long as possible to intervals still entirely free.

* Remove a length-n word of period $p\le n/16$. Use a multiple
  $r=p\lfloor n/(16p)\rfloor$ of the period, so
  $n/32<r\le n/16$. This interval factors into at most 31 identical
  words of length r and a possible final piece of length less than
  r. Its distinct pieces cost at most $n/8$.
* Remove 16 disjoint occurrences of one length-n word. This costs
  n in distinct words.

Let R be the number of removed n-intervals, and F the remaining
length. Each length-n word in the free intervals now has at most
$15\cdot16$ possible starts. Indeed greedily choose its leftmost
remaining start and discard the starts in the next n positions
including that one. Each group has at most 16 starts since two
starts at distance at most $n/16$ would give a short period.
There are at most 15 groups. There are at most $R+1$ free intervals,
so
$$
      F\le 240 A n+(R+1)(n-1)\le 240 A n+J-F+n .
$$
Thus $F/J\le (1+241/8192)/2$. Cut the remaining intervals into
pieces of length n with a possible shorter last piece. The
distinct words cost at most
$F+(J-F)/8<0.58 J$. The number of pieces is at most
$32R+F/n+R+1\le M$. This proves the assertion.

## 3. A carry identity

Use $S=\{\infty,2,3\}$ and $|p|_p=p^{-1}$. For a nonzero
S-integer b let $h_S(b)=\sum_{v\in S}\log |b|_v\ge0$.
For any rational q write $h(q)$ for the log of the maximum of
the absolute reduced numerator and positive denominator.

Write $q_t=\sum_{i<t}e_i$ and $V_t=2^t 3^{-q_t}$. Then
$$
  V_t x_t=x_0\prod_{i<t}(1+e_i/(3x_i)),\qquad
                   V_t\le4\quad(0\le t\le J)
$$
by the floor in (1) and $J=64H$, $H\ge128$.
Each distinct piece w has affine rule
$2^\ell x'=3^q x+C_w$ with length $\ell$ and q odd steps.
Here $0\le C_w\le 3^\ell$, by comparing the composition at zero
with all odd branches. Use the label $b_w=C_w/3^q$ and omit zeros.
For each occurrence i with nonzero label take $U_i=V_t$ at its
start and let $s_i$ name the label. With $m\le M$ such occurrences,
$$
            Z=z+\sum_{i=1}^m U_i b_{s_i},\qquad
            z=x_0,\quad Z=V_Jx_J .                                 \tag{4}
$$
The terms satisfy, with $\gamma=\log 3$,
$$
 \begin{gathered}
  H\le\log z<H+1,\qquad v_2(Z)\ge64H,\qquad
  \sum_s h_S(b_s)\le 0.58\gamma J<59H,\\
  |U_i b_{s_i}|\le4\cdot 3^n<2^{H/10},\qquad
  h(b_s)\le \gamma n,\quad h(U_i)\le 102H,\quad h(Z)\le 200H .
 \end{gathered}                                                     \tag{5}
$$
The bound for Z follows from the product above with denominator
dividing $3^{q_J}$. In particular $m=0$ is impossible. The
remaining argument uses just (4)–(5) with positive rational
S-units $U_i$, nonzero S-integer labels, and positive integer z.

## 4. A quantitative subspace step

Put $D=2^{16M}$, $W=D^2$. We record one application of EF.
Here and below H ranges over the geometric list $128 A\,2^j$.
Let $2\le l\le D$. Use coordinate forms on $\mathbb Q^l$ at all
places except possibly one in S, where a fixed rational matrix
of determinant one with entry heights $h\le K$, $K\ge1$, is used.
Let $Y$ be a vector of S-integers for which all values of
these forms are nonzero at their respective places. Suppose
$$
 \left|H^{-1}\log|L_{iv}(Y)|_v\right|\le W,\qquad
 H^{-1}\sum_{v\in S,i\le l}\log |L_{iv}(Y)|_v\le -1/10,
                 \qquad H\ge D^{20}K .                             \tag{6}
$$
Only places in S enter both log tests.

Except for at most $D^{50D}$ indices j, every such Y lies in
one of at most $D^{50D}$ proper rational subspaces. Each has a
parametrization by some of its own coordinates with entry heights
$\le D^{5D}K$. When the only extra form is the sum of the coordinates,
one may require a vanishing nonempty subsum of the coordinates.

Indeed round the local logs divided by H up to a mesh of
$1/(100D)$, obtaining $w_{iv}$ of total at most $-0.07$.
There are at most $(300DW)^{3D}$ arrays. For a fixed array set
$$
  P=8W,\quad c_{iv}=(w_{iv}-\overline w_v)/P,\quad
     Q=2^{PH},\quad\delta=1/(100DP),\quad R_{\rm EF}=2D ,
$$
where the bar averages over i. Use zero weights off S.
Then $\sum_i c_{iv}=0$, $\sum_v\max_i c_{iv}\le1$,
and there are at most $2D$ forms. These are EF (2.4)–(2.10).
Their $\Delta_{\mathcal L}$ is one. By EF (2.13) the twisted
height is at most $2^{H\sum_v\overline w_v}\le Q^{-\delta}$.
The startup $C_0$ of EF (2.23) is below Q since
$\log H_{\mathcal L}\le D^4 K$ by clearing all entry denominators
and bounding minors. Indeed the common denominator is at most
$2^{D^2K}$ and all cleared entries have size at most
$2^{(D^2+1)K}$.

By EF (2.22)–(2.25), outside the distinguished subspace T,
Q is in at most
$$
 \left\lceil 10^5 2^{2l}l^{10}\delta^{-2}
                   \ln(3\delta^{-1}R_{\rm EF})\right\rceil
$$
intervals $[Q_i,Q_i^\omega)$ with
$\omega=\delta^{-1}\ln(3R_{\rm EF})$.
Each meets at most $2+\lceil\log\omega\rceil$ indices since
$\log Q$ doubles at each step. Multiplying by the mesh count
gives the stated bounds. By EF Proposition 17.5,
$H_2(T)\le(\max_{i,v}H_2(L_{iv}))^{4^l}$, with Euclidean heights.
Thus ratios of its rational Plücker coordinates have log height
at most $D^{5D} K$, giving the asserted parametrization by a nonzero
minor. EF Lemma 15.3 gives the subsum assertion. In dimension one
the negative sum in (6) is impossible by the product formula.

## 5. Translation classes

Fix m and the label indices $s_i$, renumbered in order of first
occurrence. We count j by a succession of cases. At a given stage
we know the values $U^a=\prod_i U_i^{a_i}$ for all a in a
saturated subgroup $\Lambda$ of $\mathbb Z^m$, starting with
$\Lambda=0$. These values are fixed within the case, independent
of j, and may be very large. If an additional ratio $U^b$ for
$b\notin\Lambda$ becomes fixed, pass to the saturation of the
group generated by $\Lambda,b$. All its values are then determined
by positivity and uniqueness of positive roots. This increases
the rank. We can discard inconsistent cases.

In $\mathbb Z^m/\Lambda$ let $B_j'$ denote the image of the
nonnegative integer vectors of coordinate sum at most j, using
j here just as a radius. Since
$$
  |B_{256M}'|\le {257M\choose M}<2^{10M}<(26/25)^{256M},
$$
some two successive sets $I=B_r'$, $B=B_{r+1}'$, $r<256M$,
satisfy $|B|\le(26/25)|I|$. Choose representatives of degree
at most r for I, and at most $r+1$ for B, consistently.
Use the same letters for the representatives. Then for
$a\in I$ and standard unit vector $e_i$,
$$
                  U^a U_i=c_{ai} U^{b(a,i)},\qquad b(a,i)\in B ,
$$
with $c_{ai}$ fixed by our known subgroup. Set
$K_0=\max(1,\max_{a,i}h(c_{ai}))$. For any witness,
$K_0\le D^2 H$ by (5) and the degree bounds. Discard the indices
for which $H<D^{100D^2}K_0$. At most $D^3$ indices supporting a
witness are discarded here, since then
$K_0/D^2\le H<D^{100D^2} K_0$. This argument uses no absolute height
bound on the known ratios.

## 6. Descent in dimension

Form the d coordinates
$$
                 y_{a,0}=U^a z,\qquad y_{a,s}=U^a b_s
                         \quad (a\in B,\ s\text{ a label}) .
$$
Here $d\le(M+1)|B|\le D$. They are nonzero S-integers.
Begin with the whole rational coordinate space. At a later
step work on a fixed subspace containing the vector, given by
a matrix expressing all d coordinates in terms of l of them.
The matrix includes identity rows and has entries of height
at most K, starting with $K=K_0$. At each strict dimension drop
we allow K to be multiplied by $D^{20D}$. There are at most D
such drops before a change of subgroup. In particular
$H\ge D^{80D^2}K$ throughout.

Order the coordinates by increasing
$$
                \log |y_{a,s}|-\tfrac14 H\,\mathbf1_{s=0} .
$$
Fix a permutation realizing the order, with any consistent tie
rule. There are at most $D!$ choices. Select coordinate forms
greedily if independent of those previously selected on the
current subspace. This gives a basis of size l. Every earlier
coordinate is a combination of basis coordinates no later than
itself. The coefficients have height $\le D^4K$ by Cramer's
rule on the parametrizing matrix, clearing at most $D^2$
denominators as in §4.

### Case 1. Every coordinate with index 0 is selected

At two replace, for each $a\in I$, the basis coordinate $U^a z$
by
$$
           U^a Z=U^a z+\sum_i c_{ai}\,y_{b(a,i),s_i}.             \tag{7}
$$
All terms on the right after $U^a z$ use earlier coordinates
by (5) and $h(c_{ai})\le K_0\ll H/100$. Thus this is a triangular
change with diagonal one, fixed on this case. Its entries have
height at most $D^6 K$, by summing at most M terms. The other
places use the unchanged basis.

Before replacement the sum of local logs over S for this basis
is at most
$$
     |B|\left(h_S(z)+\sum_s h_S(b_s)\right)
                       \le |B|(60H+1-v_2(z)),
$$
by nonnegativity of each cost and the unit property. The
replacement saves at least $|I|(64H-v_2(z))$. Thus the final
sum is below $-H/10$, using $|B|/|I|\le26/25$ and $H\ge128$.
All individual absolute log bounds in (6) follow from (5)
and degree at most $256M$ for the vector and the new values
$U^a Z$. Apply §4 with $D^6 K$ as its coefficient bound.
Apart from the counted indices, pass to a proper subspace in
the selected coordinates. This drops the dimension.
Composing its parametrization of entry heights at most $D^{11D}K$
with the current greedy one gives entry heights at most $D^{20D}K$,
as required, since each entry is a sum of at most D products.
The new parameters are still some original coordinates.
Dimension zero is impossible. Repeat §6.

### Case 2. Some coordinate $U^a z$ was skipped

Use the first such coordinate. Its relation to earlier basis
coordinates gives
$$
            \left|\sum_{b\in E} q_b U^b\right|
                                \le 2^{-H/5}|U^a|,                \tag{8}
$$
where $a\in E\subseteq B$, $q_a=1$, and all $q_b$ are fixed
nonzero rationals of heights at most $D^4 K$. Indeed move the
earlier z terms to the left and divide by z. The remaining
earlier terms were smaller by a factor at least $2^{H/4}$
by the ordering, which absorbs the coefficients and their count.

Multiply the entries $q_b U^b$ by a common denominator of the
$q_b$ of log at most $D^5 K$. Treat these entries as coordinates.
Use their sum in place of the a coordinate at infinity. If no
nonempty subsum vanishes, all forms are nonzero. Before replacement
the sum of logs over S is at most $D^7 K$ by the unit property.
The saving by (8) is at least $H/5$. Again the individual bounds
in (6) hold for the coordinates. For the real sum, a nonzero sum
has height at most the sum of the entry heights plus $\log D$,
which is at most $WH$ since each entry has height at most
$D^6K+256M\cdot102H$. Section 4 with the subsum conclusion now
counts all j without a vanishing subsum.

Otherwise take a minimal nonempty vanishing subsum. There are
at most $2^D$ choices. Divide by the negative of one term.
The resulting nondegenerate equation has $u\le D-1$ variables
$U^{b-b'}$ in the group of tuples of positive rational
$\{2,3\}$-units, of rank $2u$, viewed over an algebraic closure of the rationals.
By AV Theorem 6.2 there are at
most
$$
                    (8u)^{4u^4(3u+1)}
$$
choices of tuple for these fixed coefficients. Take each in
turn. Any one of these ratios adds a new relation because the
representatives in B are distinct modulo $\Lambda$. Return to
§5 with strictly increased rank. No bound on the sizes of the
solutions of the unit equation is needed.

## 7. Counting

The initial choices of m and the indices cost at most
$(M+1)^{M+1}$. At each step all branches and all discarded
indices together cost at most $D^{100D^5}$. Indeed this covers
the $D^3$ startup indices of §5, $D!$ orders, both §4 counts,
and $2^D(8D)^{4D^4(3D+1)}$ from the unit equations.
For each subgroup the translation sets and representatives can
be selected once. At most $M+1$ subgroup stages occur on any
branch, with at most $D+1$ dimension steps per stage. Counting
the initial choices and the discarded indices at each step,
the total is below
$$
            D^{500D^7} < 2^{D^9}\le 2^{2^{10^8 A}},
$$
since $D=2^{16M}$ and $M=2^{19}A$. This proves (2).

## 8. A bound at every prefix length for copying earlier substrings

Let $x_0,\ldots,x_{N-1}$ be **distinct**. Partition the N parity
bits into phrases. A phrase is either one literal bit, or a copy
of equal length from any strictly earlier start, with overlap
allowed. This includes the convention of LZ77 in which a copy
and a new bit count separately. Let $z(N)$ be the fewest phrases,
$B=1+\log x_0$ and $L=\log(N/B)$. Uniformly as $L\to\infty$,
$$
             \boxed{\quad
               z(N)\gg L\,\frac{\log\log L}{\log\log\log L} .
                         \quad}                                  \tag{9}
$$
In particular for every fixed escaping start this is a bound of
order at least
$\log N \cdot \log\log\log N/\log\log\log\log N$
at **all** sufficiently large prefix lengths.

Fix any integer $k\ge1$. Put
$$
   K=2^{16}k,\qquad d=\lceil\log K\rceil,\qquad
   R=\max\left(0,\left\lfloor
          \frac{\log(N/(2\max(B,k)))}{d}\right\rfloor\right).
$$
We prove the finite inequality
$$
            z(N)\ge (k+1)\left(R-2^{2^{2\cdot10^8 k}}\right)_+ .   \tag{10}
$$
Take $A=2k$, $n=2^j\ge2$, $t=kn\ge B$, with $Kt\le N$.
Suppose at most k phrases start in $[t,Kt)$. Every length-n
factor wholly in the first Kt bits either has a first occurrence
starting before t or has a first occurrence crossing one of those
phrase boundaries. Indeed it cannot occur for the first time
inside a copy, even an overlapping one. Hence
$$
                  p_{Kt}(n)\le t+k(n-1)\le A n .
$$
At most $k+1$ phrase fragments cover $[t,Kt)$, so one has
length $\ell\ge (K-1)t/(k+1)>65H+1$, where $H=256t$.
This is part of a copy. Two distinct states starting identical
length-$\ell$ words differ by a nonzero multiple of $2^\ell$.
This follows by subtracting the affine rules for the words.
Thus the path reaches at least $2^\ell$ before Kt. By the finite
crossing argument after (2), j is exceptional for A.

Start at $j=\max(1,\lceil\log(B/k)\rceil)$ and take R indices
spaced by d. The first t is at most $2\max(B,k)$, and
$K\le 2^d$ guarantees disjoint windows all ending by N. Summing
the phrase starts outside exceptional windows proves (10).
Choosing $k=\lfloor(\log\log L)/(4\cdot10^8)\rfloor$ for large
L gives (9), since the subtraction in (10) is then at most
$2^{\sqrt{\log L}}$.

The qualitative statement $z(N)/L\to\infty$ also follows from
the earlier finite low-complexity height estimates in §1 by
the same argument with k fixed. The point of (10) is the explicit
rate and the uniformity in N. Global factor complexity by itself
cannot give such a result. For example, list all binary words in
length order and precede word i by $2^{2^i}$ ones. Every factor
occurs in the resulting tape, but every prefix admits an
$O(\log N)$ parse. Each run takes at most a literal and an
overlapping copy, and by the i-th word the total word lengths
are $O(i\log(i+1))$. This is a symbolic example only. The copying
test also permits phrases with arbitrarily long least periods.

## 9. Boundary

The count supplies an explicit finite list guarantee. At
least one scale is nonexceptional among any $1+2^{2^{10^8 A}}$
distinct dyadic indices. The constants are far too large for
a useful numerical test. The theorem only charges a deficiency
of local parity factors. Arbitrary high complexity on an
ordinary escaping orbit remains open.

[Finite controls](check_scales.py) exercise the packing, an
example of a skipped leading column, passage to a quotient, the
triangular replacement and its local costs. The all-odd example
shows why the height cap matters. These checks have no role in
the proof and do not implement either arithmetic input.
