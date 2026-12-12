# Simultaneous smooth progressions in counted Collatz classes

**Proposed theorem with a named synchronization input.** Take the shortcut
map \(T(2n)=n,\ T(2n+1)=3n+2\). Let
\(J_t(n)=(Q_t(n),T^t n)\), where \(Q_t(n)\) counts odd departures.
Set \(t=\lfloor(\log_2 X)/2\rfloor\), and let \(D=2^i3^j\),
\(D\le A\), \(AD=X^{o(1)}\), with positive integer parameters.
Then
\[
 \boxed{\displaystyle
 {1\over X}\sum_{X\le x<2X}
 \ \sup_{\substack{d\mid D,\;D\le B\le A\\\pm}}
 {1\over B}\#\{1\le a\le B:J_t(x\pm ad)\ne J_t(x)\}=o(1).}          \tag{1}
\]
The supremum is taken **at each actual integer**, with no cost for the
number of divisors. For \(\epsilon=\sqrt{\log(2AD)/\log X}\) the bound is
\(O(\epsilon(1+\log(1/\epsilon))^3)\). Any fixed finite set of primes
in place of 2 and 3 works, adding one logarithm per additional prime.
This also controls arbitrary labels which agree on counted classes,
including labels whose time or branch counts matter.

A consequence below is a common perturbation of the literal terminal
in an entire central inverse window. The **same** perturbation induces
a different smooth displacement in each pair of clocks. It preserves
actual endpoints and both clocks in aggregate. This includes the case
of first arrivals. Formal and actual endpoints are distinguished throughout.

For comparison, the [PR222 sparse-family bound](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
already gives simultaneous fusion for **all** prescribed shifts of
size at most \(H\) in a list of length \(M\) when
\(\log(2H)\log(2M)=o(\log X)\). In particular for
\(\log D=O(\sqrt{\log X})\) and \(\log A=o(\sqrt{\log X})\)
one can ask for every \(a\) and every \(d\), even without \(B\ge D\).
Here one allows a vanishing exceptional proportion in each average,
gaining a range such as \(A=D\) with
\(\log D\asymp\log X/\log\log\log X\). The new input is the maximal
inequality for these averages.

## A maximal inequality on ordinary blocks

For \(0\le g\le1\) supported on \([X/2,3X]\), and an integer \(y\),
let
\[
 Mg(y)=\sup_{d\mid D,\ B\ge D,\ \pm}
                  B^{-1}\sum_{a=1}^B g(y\pm ad).
\]
For \(1<p\le2\) and counting measure,
\[
                 \|Mg\|_p\ll(p-1)^{-3}\|g\|_p .                     \tag{2}
\]
Split the integers into blocks \(y=uD+r,\ 0\le r<D\).
For the selected \(d,B\) the progression lies in at most
\(2+Bd/D\) consecutive blocks containing the starting block. In each
block all its terms have residue \(r\bmod d\), a cell with \(D/d\)
members. Enlarging to all such members costs at most
\((2+Bd/D)(D/d)/B\le3\) in the average. Inside one block use the
Chinese remainder theorem. Conditioning on \(r\bmod d\) is the product
of the two averaging operators retaining the specified numbers of low
binary and ternary digits. The supremum of these averages is bounded by
the composition of the two single-coordinate martingale maxima, by
positivity. Each has norm at most \(p/(p-1)\) by Doob's inequality,
including when one coordinate is trivial.

It remains to take a maximal interval average on the integer block
variable \(u\) at each fixed \(r\). Its norm is \(O(1/(p-1))\).
For completeness, a finite collection of witnessing intervals of
average above \(s\) has a disjoint subcollection whose triples cover
the union, by greedily selecting longest intervals. This bounds the
cardinality of any finite subset of the level set by \(3\|h\|_1/s\).
Discarding values of \(h\) at most \(s/2\) first gives a bound of
\(6\sum_{h>s/2}h/s\) for nonnegative \(h\). Integrating against
\(p s^{p-1}ds\) gives the claimed norm. This proves (2).

## Applying the bound to a whole counted partition

Use the counted-fusion estimate for integer translates \(h\ge0\),
\[
 {1\over X}\#\{x\in[X/3,4X]:J_t(x+h)\ne J_t(x)\}
          \ll \sqrt{(1+\log(2+h))/\log X}
                  \quad(h=X^{o(1)}).                               \tag{3}
\]
The named input is the Haar counted absorption estimate in
[PR146, growing gaps](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md),
also used in [PR219, moving bands](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md).
The length-\(t\) pairs have the same equality predicate on each full
period of length \(2^t\), since equal odd counts give equal affine
slopes and unequal counts already fail. The end remainder costs
\(O(X^{-1/2})\). This is the only Collatz input in (1).

Put \(L=AD\), and let \(g(y)\) be the fraction of \(1\le h\le 3L\)
with \(J_t(y+h)\ne J_t(y)\), restricted to \([X/2,3X]\) and set to
zero elsewhere. Its \(\ell^1\) norm is \(O(X\epsilon)\) by (3).
If \(|y-x|\le L\) in the indicated range, the two windows overlap in
at least \(2L\) cells. When the labels differ, each shared cell differs
from at least one of them. Therefore
\[
         1_{J_t(x)\ne J_t(y)}\le (3/2)(g(x)+g(y)).
\]
The normalized supremum in (1) is bounded on average by
\(O(\epsilon+(p-1)^{-3}\epsilon^{1/p})\) by Hölder's inequality and
(2), using \(g^p\le g\). Choose
\(p=1+(1+\log(1/\epsilon))^{-1}\). This proves (1).

## A simultaneous numerator identity at a prescribed terminal

Suppose \(m\) is an ordinary positive target. Take disjoint sets
\(E_{s,q}\subset[X,2X)\) with \(J_s(x)=(q,m)\) on each, and
\[
 t\le s_-\le s\le s_+,\qquad q_-\le q\le q_+,\qquad
 s_+-s_-+q_+-q_-=o(\log X).
\]
First-hit sets are disjoint even when \(m\) is periodic. Alternatively
one may assign arbitrary mutually exclusive visits. Write
\[
 D=2^{s_+-s_-}3^{q_+-q_-},\qquad d_{s,q}=2^{s-s_-}3^{q_+-q},
 \qquad r_a=m+{a3^{q_+}\over 2^{s_-}} .
\]
Choose \(D\le A\) with \(AD=X^{o(1)}\). For all but \(o(A)\) values
of \(a\in[1,A]\), simultaneously outside a set of \(o(X)\) original
integers **summed over all clocks**, the following assertions hold.
If \(x\in E_{s,q}\), let \(w\) be its \(s\)-bit ordinary parity word,
put \(x'=x+a d_{s,q}\), and let \(w'\) be the \(s\)-bit ordinary word
of \(x'\). Write the formal affine action as
\(F_w(z)=(3^q z+C_w)/2^s\). Then
\[
 \boxed{\quad
  F_w(x')=r_a,\qquad T^s x'=m,\qquad Q_s(x')=q,\qquad
  C_w-C_{w'}=a\,3^{q_+}2^{s-s_-}. \quad}                           \tag{4}
\]
Indeed apply (1) with \(d=d_{s,q}\) on the disjoint union and \(B=A\),
then Markov's inequality on \(a\). A successful pair has identical
counted labels at date \(t\), hence identical subsequent states and
labels at \(s\). The first and last formulas are exact subtraction.
If \(m\) is fixed and the original sets use first visits, the new visit
also is a first visit since \(x'\ge X\) and every state through
\(t\) is at least \(X2^{-t}\). The same argument covers negative shifts.
This is an absolute \(o(X)\) error. A single sparse row is not protected
by that error.

For fixed odd ternary unit \(m\) one may use all first hits within any central
window of width \(O(\sqrt{\log X})\) in both clocks. A positive supply
on suitable fixed-ratio shells follows from the external selected
first-landing estimate cited in
[PR220, slow-source transfer](https://github.com/GettysburgResearch/collatz/blob/330dc8f7f1f7e970ad52b2835bf151cc71e44030/research/astra-critical-rigidity-20261128/ordinary/MINIMUM_CLOCK_MOMENT_INDEX.md),
using the source interval \((X/4,X]\) and threshold \(m\). Its selected
clock is \(s=2\log X/\log(4/3)+O_m(\sqrt{\log X})\). The first-arrival
path is simple up to its terminal, so the product of
\(1+1/(3z)\) over odd states \(z\) is between one and
\(O(1)\) by the following elementary reciprocal packing argument.
In any octave \([Y,2Y)\), each state with
\(l=\lfloor(\log_2 Y)/4\rfloor\) steps still to go either has
more than \(0.60l\) odd departures in them, or has \(l\)-step image
at most \(2Y(3^{0.60}/2)^l+(3/2)^l\). The first case gives
\(O(Y e^{-c l})\) states by counting complete parity periods and
one remainder. The second gives the same order by injectivity along
a simple path. The last \(l\) states add at most \(l\), giving a
summable bound for reciprocal contributions over octaves.
Thus \(q\log 3=s\log 2-\log X+O_m(1)\). For such
shells one applies (1) on two adjacent octaves, choosing their smaller
common date. The maximal estimate and (4) do not assume any source
count theorem.

The root \(r_a\) in (4) is generally dyadic and nonintegral. Only
\(w'\) is asserted to be the actual word of \(x'\). Thus this argument
does not move an ordinary orbit between components. A use of (4) for
that purpose would need an additional constraint at the low endpoint,
or a bound on the exceptional sources at the scale of an individual
prescribed integer.
