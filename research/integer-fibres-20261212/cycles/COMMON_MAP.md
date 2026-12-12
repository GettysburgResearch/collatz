# One integer map and exponentially many reorderings at fourfold spread

**Proposed written theorems with finite Lean checks.** Let
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), be a primitive positive odd
cycle, of odd period p, with minimum s and all states below \(4s\).
Write
\[
        A=\sum_i a_i,\qquad e=A-p,\qquad d=2e-p .
\]
For large s, \(0<3d<e\) and
\(d=(2\log_2 3-3+o(1))p\). Define two maps on the integers by
\[
   E(k)=\left\lceil\frac{9k}{8}\right\rceil,\qquad
   D(k)=\left\lfloor\frac{3k+1+\mathbf1_{3\mid k}}4\right\rfloor .
\]
Both maps are nondecreasing. D rounds \(3k/4\) to the nearest
integer with a tie going up exactly when \(3\mid k\).

We show that **the same \(d+1\) positive integers are fixed by
\(2^d\) distinct words** in E and D. All words have length e,
with d copies of D. The \(d+1\) integers are distinct under the
usual gap bound on the lifts, made explicit below. Their largest
divided by their smallest is \(9/8+o(1)\). The positions where
the words vary are specified by p and A alone, and every
intermediate value at a block boundary is common to all the
words on each of these inputs. We also give one partially
defined monotone map, invertible on its range, with the same
fixed integers and a sparse residue test at every step.

A separate theorem in §4 allows a general change of winding word
with fixed total winding. It gives a single nondecreasing
integer map of the compressed label, even when intermediate
windings cross a cut. Its hypotheses concern individual paths.
They do not require a cycle.

## 1. Sampling the winding twos

Use the rank equations of [RANK_MASK §1](RANK_MASK.md).
Order the lifts \(Y=cx\in[2s,4s)\) with \(c\in\{1,2\}\) and
write \(Y_r,c_r\) for rank \(0\le r<p\). The successor is
\(r\mapsto(r+e)\bmod p\), with \(\gcd(e,p)=1\). Its winding b is
1 below rank \(p-e\) and 2 at or above. At each edge use
\[
             2^b Y'=3Y+c,\qquad 2^b c'\ge 2c.                    \tag{1}
\]
In particular \(b=1\) implies \(c\le c'\). The bound
\(0<A/p-\log_2 3\le 1/(3s\log 2)\), with natural log in the
denominator, gives \(0<3d<e\) eventually. As usual p tends to
infinity by irrationality.

Sample the e ranks \(r=p-e+q\), \(0\le q<e\), having winding two.
Their next sampled rank is
\[
                          q'=(q+d)\bmod e.
\]
Indeed for \(q<e-d=p-e\) the next rank is q with winding one,
and the rank after that is \(q+e\). For \(q\ge e-d\) the next
rank q already has winding two. Thus the sampled map has two
cases, E with windings \(2,1\), and D with winding 2 alone.
It visits every q because \(\gcd(e,d)=1\).

At each sampled rank put
\[
                   k_q=\left\lfloor Y_{p-e+q}/4\right\rfloor.
\]
Equation (1) forces \(Y_{p-e+q}=4k_q+c_{p-e+q}\).
If the endpoint tags of a sampled step are a and b, the
integer equations for the new k are
\[
 \begin{array}{ll}
 D:&4k'=3k+a-b,\\
 E:&8k'=9k+3a+h-2b,\qquad 1\le h\le b ,
 \end{array}                                                       \tag{2}
\]
where h is the intervening tag. To see this the first update
gives \(3k+a\), and in the second case the second update divides
\(3(3k+a)+h\) by two. Since \(|a-b|\le1\) and
\(0\le3a+h-2b\le5\), the actual updates are exactly D and E.
A D is always followed by at least two E's, since \(3d<e\).

We use the finite hypothesis that successive fundamental Y's
are separated by at least four. For large s this follows from
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
with its external arithmetic input. Indeed that result gives
strict increase of the integer gaps through the gap at p,
which is twice the initial gap. So the initial gap is at least p,
and \(s\gg p^2\). One can supply these bounds as hypotheses.
The gap condition makes all the \(k_q\) distinct. From
\(Y_r=2s\,2^{r/p}+O(p)\) of RANK_MASK we get
\[
            k_0=2s/3+O(p),\qquad
            k_d/k_0=2^{d/p}+O(p/s)=9/8+O(p/s).
\]

## 2. Interchanging two consecutive maps

At **every** genuine DE or ED position with initial value k,
\[
                         E(D(k))=D(E(k)).                         \tag{3}
\]
Here and below words are read in chronological order.
The tie choice in D is important. For a DE position use
(2) for both steps with the shared intermediate tag. For an
ED position also use that the preceding sampled step is E.
In fact if the initial tag of this ED is 1, the preceding
E has intervening tag 1 by (2), so reduction modulo three gives
\(k\equiv1\pmod3\).

Here is a short finite check of the rest of (3). When testing
a DE let a,b,c be its three sampled tags and h the intervening
tag of E. For an ED use the same names in chronological order.
For each row of the following table run through
\(a,b,c\in\{1,2\}\), the indicated h, and \(0\le k<96\).
Keep the integral pairs y,z from the displayed equations.

| order | first step | second step | extra test | maximum of \(\lvert E(D(k))-D(E(k))\rvert\) |
|---|---|---|---|---:|
| DE | \(4y=3k+a-b\) | \(8z=9y+3b+h-2c\) | \(1\le h\le c\) | 0 |
| ED | \(8y=9k+3a+h-2b\) | \(4z=3y+b-c\) | \(1\le h\le b\), \(a=1\Rightarrow k\equiv1\pmod3\) | 0 |

Adding 96 to k changes both final values by 81. Alternatively
[CommonMap.lean](CommonMap.lean) proves the assertions directly over
the integers by splitting the binary tags.

On a genuine pair, in either order, the carry
\(R=32z-27k\) belongs to
\[
       \mathcal R=\{-2,0,3,4,6,7,8,9,11,12,13,15,16,17,20\}.
                                                                    \tag{4}
\]
The two formulas for R are \(9a+3b+4h-8c\) in the DE case
and \(9a+3h+2b-8c\) in the ED case. The span of this set
is 22, smaller than both 27 and 32. Hence the paired map B and
its inverse on this domain are
\[
         z=B(k)=\left\lfloor(27k+29)/32\right\rfloor,\qquad
         k=\left\lfloor(32z+2)/27\right\rfloor.                 \tag{5}
\]
A solitary E has \(8z-9k\in\{0,\ldots,5\}\) and inverse
\(k=\lfloor 8z/9\rfloor\) on this domain.

## 3. A common family of fixed points

At times \(0\le t<e\) write \(q_t=td\bmod e\). Start a
two-step block at each t with
\[
                     e-2d\le q_t<e-d .
\]
There are exactly d such times. Their successors have
\(e-d\le q_{t+1}<e\), so the blocks are disjoint and none
crosses the end of the word, since \(q_{e-1}=e-d\).
All remaining singleton times have \(q_t<e-2d\).

Now take any \(0\le j\le d\) and run the true sampled path
starting at \(k_j\). Its positions are \((q_t+j)\bmod e\).
At every singleton the true update is E. At the beginning of
each block, \(q_t+j<e\). If \(q_t+j<e-d\), the true pair is ED.
Otherwise it is DE. By (3) either order gives the very same
terminal integer. Thus for each j the trajectory returns to
\(k_j\) for **every independent choice** of order in the d
blocks. This proves the fixed point assertion.

Equivalently, use one word with the \(e-2d\) singletons E and
the d blocks B. Require the residue tests in §2, so that both
updates are injective on their restricted domains. For each j
all these tests hold and the same initial value recurs. This
condition does not require choosing a starting rank separately
for each test. The freely reordered intermediate integers need
not themselves encode Collatz steps.

## 4. Allowing arbitrary winding changes between the sampled ends

Fix a slope \(3/2<\beta<2\), an integer \(n\ge1\), and an
integer total winding H. Use any collection of integer paths
of (1) of length n, with tags in \(\{1,2\}\) equal to the
lowbits of their labels, in the sense that tag 1 means odd
and tag 2 means 2 modulo four. The windings have the form
\[
        b_t=\lfloor u+(t+1)\beta\rfloor-\lfloor u+t\beta\rfloor
\]
for a phase \(u\in[2-\beta,1)\) that can depend on the path.
Require \(\lfloor u+n\beta\rfloor=H\) and
\(Y_n=4k_n+c_n\). At the initial end
\(Y_0=4k_0+c_0\) follows from \(b_0=2\).

**Common map theorem.** There is one nondecreasing integer
function F on the integers such that all these paths satisfy
\[
                k_n=F(k_0),\qquad F(j+2^H)=F(j)+3^n.             \tag{6}
\]
In particular, if initial k values agree modulo \(2^H\), the
terminal difference is exactly \(3^n/2^H\) times the initial
difference. This holds even when the words differ.

**Proof.** Order any two phases \(u\le v\). Their cumulative
windings differ by zero or one. Double the second label and its
tag at every date where the second cumulative winding is larger.
Write the resulting labels X,Z in the two columns. They now
use the same winding b from the lower phase, with tags a and c
respectively in \(\{1,2\}\) and \(\{1,2,4\}\). When the larger
tag alphabet is needed, the lower angular position is at least
\(1-(v-u)>2-\beta\), so b is two. A winding one therefore uses
the two ordinary alphabets. In all cases a tag equal to \(2^b\)
forces an even next label since the next tag is at least two.

The following relation is preserved by a step.
\[
          |Z-X|\le1\quad\text{or}\quad
          (|Z-X|=2\text{ and both labels are even}).              \tag{7}
\]
For \(b=1\) the second case is impossible, since both even
labels would be 2 modulo four. The next distance is at most two,
and equality requires a current tag 2, forcing an even next
label and hence both even. For \(b=2\), the next distance is
at most \((3\cdot2+3)/4\), hence at most two by integrality.
A next distance two requires a current tag 4, again giving
evenness. This proves (7). Also the weak order of the two
labels in either direction is preserved. A nonzero difference
cannot change sign strictly since the absolute tag difference
is at most three. Equal labels have the same tag by their residues.

Equal initial compressed labels imply (7) initially. At the
terminal date no doubling is present since both windings sum to
H. Distinct compressed labels would give distance at least
three, impossible. Strict order of the initial compressed
labels gives weak order of their terminal counterparts.

Finally the first label at each t may be translated by
\[
                 4j\,3^t 2^{H-\lfloor u+t\beta\rfloor},
                    \qquad j\in\mathbb Z .
\]
These are multiples of four satisfying the homogeneous recurrence,
so all comparisons remain valid without positivity of the translated
labels. This extends the order and uniqueness to all input copies
shifted by \(2^Hj\) with output shift \(3^nj\). On this periodic
domain extend by the value at the nearest domain integer on the
left, giving (6). In the empty case use \(F(j)=\lfloor3^nj/2^H\rfloor\).
This proves the theorem.

## 5. The undivided terminal label

Whenever \(H<2n\) the common map in (6) has a stronger version.
There is one nondecreasing integer map G with
\[
                Y_n=G(k_0),\qquad G(j+2^H)=G(j)+4\cdot3^n.       \tag{8}
\]
Thus the compressed input determines the **entire** terminal
label, including its tag, despite the change of calendars.
For example in the cycle application this applies to each
interval of at least three steps with the sampled endpoints and
fixed winding total, since \(A/p<5/3\) and three consecutive
twos are then impossible.

To prove the additional assertion use the same two paths and
translations as in §4 with equal initial compressed labels. They
satisfy (7) throughout. Suppose the terminal labels differ.
The terminal compressed labels agree, so their distance is one
and the smaller label is odd. We show that this condition forces
the preceding winding to be two and the same condition to hold
one step earlier.

Equal predecessors are impossible. Predecessors at distance two
would both be even, hence have tags 2 and 4. The winding is two.
If the larger predecessor has tag 4, the next distance is two.
If the smaller has tag 4, its successor is even, contrary to
oddness of the smaller successor. So the predecessors have
distance one. For a winding one the tag of the smaller predecessor
would have to exceed the other by one, since the numerators differ
by exactly two. Thus that tag is 2, again forcing the smaller
successor to be even. For a winding two the tag of the larger predecessor
exceeds the other by one, since the numerators differ by four.
The tags are then 1 on the smaller and 2 on the larger, as
required. Iterating would give only winding twos, impossible
when \(H<2n\). This proves equality of the full terminal labels.
The remaining order and extension argument is the one for (6).
In the empty case take \(G(j)=\lfloor 4\cdot3^n j/2^H\rfloor\).

There is also an explicit decoding rule for a cycle, involving
only a small modulus. At **every** sampled rank,
\[
          c_{p-e+q}=1
          \quad\Longleftrightarrow\quad
          k_q\equiv1\pmod3\quad\text{or}\quad k_q\equiv3\pmod9.
                                                                    \tag{9}
\]
If the incoming step is E then (2) gives
\(8k_q\equiv3a+h-2b\pmod9\). Here b is the current tag.
The right side is between zero and five, and is 2 modulo
three exactly when \(b=1\). Thus \(k_q\equiv3\pmod9\) is
excluded and \(k_q\equiv1\pmod3\) decides the tag. On an
incoming D let j be the preceding compressed label. Then
\(4k_q=3j+a-b\). A nonzero residue of \(k_q\) modulo three
decides b as asserted. At residue zero, \(a=b\) and
\(j=4k_q/3\). The step into j was E, so \(a=1\) precisely
for \(j\equiv1\pmod3\), equivalently \(k_q\equiv3\pmod9\).

## Status

[CommonMap.lean](CommonMap.lean) proves the two compressed updates,
commutation on the stated pairs, their residue and inverse checks,
the slot inequalities and the arbitrary-length comparison with
translations, including the final equality in §5.
Lean 4.36.0 with Mathlib and warnings as errors
reports only propext, Classical.choice and Quot.sound among
the printed axioms. The rank application and assembly of the
words are written proofs. No upper bound excluding this many
simultaneous fixed points is asserted. Fourfold cycles remain open.
