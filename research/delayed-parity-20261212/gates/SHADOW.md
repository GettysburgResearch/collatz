# The cost of joining a climb at a specified date

**PROPOSED, written proof.** Write \(T(x)=(3^e x+e)/2\), where
\(e=x\bmod 2\), and count an odd departure whenever \(e=1\).
Use \(\gamma=\log_2 3\) and \(\kappa=\gamma-1\).
The inverse instructions are doubling and \(O(y)=(2y-1)/3\).
The latter requires \(y\equiv2\pmod3\). On a positive integer
both legal inverses are positive integers.

Suppose \(2^i\mid x+1\) with \(i\ge1\) and \(x>0\). Then
\[
                    y=T^i x=(3/2)^i(x+1)-1 .
\]
Consider a smaller positive source \(z<x\) reaching y by an
**even last departure**. Thus the last edge differs from the one
from x. Earlier joins followed by a common suffix are outside this
test. For a least date when any smaller orbit reaches the ascent,
a positive least date necessarily uses the different edge.

## An exact minimum

Run legal inverse words from the signed integer \(-1\), requiring a
doubling first, and stop just after the \(i\)-th O. Let \(E_i\) be
the minimum number of doublings. This minimum is computable. From any
ternary unit, doubling up to five times before O can make the O output
a unit, since 2 generates the units modulo 9. Start at \(-2\) after
the forced doubling. This gives a finite initial bound for enumeration.
Set
\[
                 r_i=\lfloor E_i/\kappa\rfloor+1.
\]

**Claim.** Every such visitor from z requires at least \(i+r_i\)
odd departures and \(i+E_i+r_i\) shortcut steps. Both bounds are
attained together on a progression of positive x with
\(v_2(x+1)=i\). The progression meets every sufficiently large band
\([2^k,(65/64)2^k)\). One can also prescribe any fixed number of
further native odd moves by using a deeper binary class in place of
the exact valuation.

This concerns a specified terminal edge. The minimum over the whole
ascent and a prescribed ternary ring is a different question, treated in
[PR 228](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/sibling/OPTIMAL_ANCESTORS_THROUGH_THE_FULL_ASCENT.md).
We use its signed comparison, cutting after i **odd inversions**.

**Proof.** Reverse the visitor from y. A positive inverse odd move
multiplies the value plus one by \(2/3\), while a doubling never
decreases that quantity. Thus more than i odd inversions are needed.
Through the first i of them, the same inverse instructions apply
integrally at \(-1\). The initial difference is divisible by \(3^i\),
and after each O one fewer trit is available. If E doublings have been
used at the cut and the signed track reaches \(-d\), the positive track
has reached
\[
                 w=2^E(x+1)-d, \qquad 1\le d\le2^E.               \tag{1}
\]
The upper bound uses that O does not increase the magnitude of a
negative integer. With r remaining odd moves,
\[
                x\ge z+1\ge(2/3)^r(w+1)>(2/3)^r2^E x .
\]
This proves both lower bounds.

Use a word attaining \(E_i\). Choose \(x\) by the two conditions
\[
             x+1\equiv2^i\pmod {2^{i+1}},\qquad
             2^{E_i}(x+1)\equiv d-1\pmod{3^{r_i}} .
\]
The signed word applies at y by the same divisibility argument, and
\(w+1\) is now divisible by \(3^{r_i}\). Append \(r_i\) copies
of O. The resulting positive start satisfies
\[
       z+1=(2/3)^{r_i}(w+1)\le(2/3)^{r_i}2^{E_i}(x+1)<x+1 .
\]
Both clocks have the claimed values. CRT gives the progression and
every sufficiently long interval contains a member. This construction
does not exclude another source joining at an earlier date.

## Signed paths and the growth of the price

For the above signed words,
\[
             1\le \frac{d}{2^{E-\kappa i}}\le C,\qquad
          E_i-\kappa i\longrightarrow+\infty,\qquad
          \sum_{i\ge1}2^{-s(E_i-\kappa i)}<\infty\quad(s>1).
                                                                  \tag{2}
\]
In particular a visitor requires more than \(2i+\omega(1)\)
odd departures and at least \((1+\gamma)i+\omega(1)\) raw steps,
where the excess tends to infinity. Also, for every \(\epsilon>0\),
\(E_i-\kappa i\ge (1-\epsilon)\log_2 i\) on a set of natural density
one. Indeed choose \(s>1\) with \(s(1-\epsilon)<1\) for
\(0<\epsilon<1\) and sum over each dyadic block.

Here is an elementary bound used also in the generalization below.
For a fixed positive odd integer D, apply
\[
                  u\longmapsto (3^e u-D e)/2,\qquad e=u\bmod 2
\]
on a finite segment of distinct integers \(u\ge D\).
The sum of \(1/u\) is absolutely bounded, uniformly even in D.
On the octave \([2^l,2^{l+1})\), examine the next l bits, omitting
at most l final sites. The parity map is injective modulo \(2^l\),
since differences along a common prefix are multiplied by an odd
power of three divided by the corresponding power of two. At most
\(2^{H_2(3/5)l}\) words have at least \(3l/5\) ones, with binary
entropy \(H_2\). Every other start reaches a positive integer
below \(2\cdot3^{3l/5}\), since the additive corrections are nonpositive.
These endpoints are distinct. The octave bound is summable after
division by \(2^l\). This is the signed version of the argument in
[PR 229, CLOCKS §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/CLOCKS.md).

The signed forward path from \(-d\) first reaches \(-1\) at its
end, because its final predecessor is \(-2\). It has no repetition.
Apply the bound with \(D=1\) to the magnitudes. The odd multipliers
are \((3/2)(1-1/(3u))\). Their correction product is bounded below
by a positive absolute constant. This proves the comparison in (2).
Across **all** i and words, each d occurs at most once. Its path
to first arrival is determined. Hence the minimizing d tends to infinity,
and even the sum in (2) with every word included is bounded by
\(C^s\sum_{d\ge1}d^{-s}\).

An optional upper bound uses the proposed uniform trit result
[PR 231, UNIVERSAL](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md).
Applied after the forced doubling at the unit \(-2\), it gives
\(E_i\le(1/\theta_*-1+o(1))i\), where
\(H_2(\theta_*)=\gamma\theta_*\) and \(\theta_*>1/2\).
This input is unnecessary for all lower bounds here.

## Any periodic word with multiplier greater than one

Fix a nonempty binary word with multiplier \(3^q/2^l>1\).
Its prescribed affine composition has a unique fixed point \(-a\),
a negative rational with reduced denominator D coprime to six.
Indeed the denominator divides \(3^q-2^l\). The point follows the
prescribed parity word in the rationals with odd denominators, since
the equation for the composition gives the input residue modulo
\(2^l\) of that word. Equivalently one can solve for each cyclic
shift, obtaining odd-denominator points at every date, which forces
the specified parity at the preceding date.
Every cyclic magnitude \(a_j=-T^j(-a)\) is at least one. In reverse,
the positive magnitudes evolve by \(v\mapsto2v\) or
\(v\mapsto(2v+1)/3\), so a positive minimum below one cannot recur.

Write n for the length of a prefix of the infinite repetition, K for
its number of ones and \(M=3^K2^{-n}\). Let x be any positive lift
of that prefix, so
\[
                  T^n x=M(x+a)-a_n .
\]
Require that a visitor use a different last departure, meaning
opposite parity. If that inverse is illegal on \(-a_n\), no such
visitor exists for \(K\ge1\). Otherwise define B to be the minimum
raw length of a legal signed inverse from \(-a_n\), starting with
the other edge and stopping at its K-th O. If there is no such
path set \(B=\infty\). Legality means remaining in
\(D^{-1}\mathbb Z\). A finite search suffices. A nonunit after the
first edge permits no further O. From a unit the preceding residue
modulo 9 construction applies, as D is coprime to three.

For all sufficiently large n, a smaller visitor requires at least
\[
        K+\left\lfloor\frac{B-n}{\kappa}\right\rfloor+1
                    \quad\text{odd departures},                   \tag{3}
\]
with impossibility at infinity. If B is finite the bound is attained
on a progression, with raw cost B plus the extra odd count. Along
these n, \(B-\gamma K\to+\infty\). Constants may depend on the
fixed periodic word.

**Proof.** For any inverse through \(j\le K\) odd moves and length t,
the signed point \(-d\) and physical point w are related by
\[
              w=R(x+a)-d,\qquad R=M2^t3^{-j}.
\]
This uses divisibility of the starting difference by \(3^K\) in
\(D^{-1}\mathbb Z\). After departing from the cycle backwards, the
signed path is simple, by determinism and the different last edge.
All magnitudes are at least one. The signed numerator estimate above
gives, with constants depending only on the cycle,
\[
                       d\asymp 2^t3^{-j}.
\]
Indeed the odd correction factors on numerators u are
\(1-D/(3u)\), whose product is bounded below uniformly for fixed D.
Thus \(R\gg M\) and \(d/R\ll1/M\). For large n,
\(w\ge R x>x\). The visitor must pass the K-th odd cut.
There \(R=2^{t-n}\), so the same argument with \(z+1\) proves (3).

For attainment choose a minimizing path. The value
\(w=2^{B-n}(x+a)-d\) varies by a unit modulo three as x varies
over its native binary class, in the sense that the slope in the
integer progression parameter is \(2^B\). Hence one can require
\(w+1\) divisible by \(3^r\) for the extra count r in (3).
After r further O instructions, the slope in x is strictly less than
one. Every sufficiently large such lift works. Finally, the signed
numerator Dd determines a unique path to first entry into the fixed
cycle. As K tends to infinity these numerators tend to infinity,
giving the claimed excess.

The assertion at fixed n requires a lift of the prefix only. The
infinite periodic completion is negative. None of these constructions
gives a positive orbit following the repetition for all time.
