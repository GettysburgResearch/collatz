# The ordered set forced by an escaping component

**PROPOSED written theorem.** Suppose the odd Collatz map
\[
           Sx=(3x+1)/2^{g(x)},\qquad g(x)=v_2(3x+1)
\]
has an escaping positive integer orbit. Restrict to odd trit units,
meaning positive odd integers not divisible by three. One step from
any positive odd input gives such a unit. Two units belong to the
same component if their forward orbits meet.

A single escape would give a countable compact set of real numbers
with a specific arithmetic rule for removing its isolated points.
The rule can be iterated any finite number of times. There are two
associated sequences of minima. One has a clock increment always
between 1 and 4. The other must either follow a genuine odd step
with one of those four gaps, or ascend at least ninefold within
two dates. We give the construction, the uniformity needed at its
limit points and the constraints on both sequences. They do not
rule out escape.

## 1. Grading and a real coordinate

Choose a unit o on an escape and let C be its component among the
units. For each \(x\in C\) write \(t_i(x)=\sum_{r<i}g(S^r x)\).
Define integers b and a by choosing a meeting \(S^i x=S^j o\)
and putting
\[
             b(x)=j-i,\qquad a(x)=t_i(x)-t_j(o).
\]
The escape has no repetitions. Any other meeting is obtained by
moving the two clocks together, possibly backwards, so both
integers are well defined. They satisfy
\[
           b(Sx)=b(x)+1,\qquad a(Sx)=a(x)-g(x).
\]
Every grade b occurs. Indeed, the unit predecessors of y are
\[
       x=(2^g y-1)/3,\qquad g\ge1,\quad
                  2^g y\equiv1\pmod3,\quad 2^g y\not\equiv1\pmod9.
                                                               \tag{1}
\]
Among the first four g there is always one choice. Start with the
smaller positive g of the required parity. If \(2^g y\equiv1\pmod9\),
adding two to g changes this residue to 4. There are also
arbitrarily large choices by periodicity modulo 9.

Put
\[
 \begin{aligned}
 H(x)&=\lim_{i\to\infty}2^{t_i(x)}3^{-i}S^i x
     = x\prod_{i\ge0}\left(1+\frac1{3S^i x}\right),\\
 U(x)&=x/H(x),\qquad L=H(o),\\
 w(x)&=2^{-a(x)}3^{-b(x)}=L/H(x),\qquad
 V(x)=x w(x)=L U(x).
 \end{aligned}
\]
The product is finite, as proved below. The meeting gives the
stated expression for w. We have
\[
  0<V(x)<L,\qquad V(Sx)=V(x)+w(x)/3,\qquad
                     w(Sx)=2^{g(x)}w(x)/3.                       \tag{2}
\]
The coordinates w and V lie in \(\mathbb Z[1/6]\). In fact
\[
    v_2(V(x))=-a(x),\quad v_3(V(x))=-b(x),\quad
          w(x)=2^{v_2(V(x))}3^{v_3(V(x))}.
\]
Hence V is injective on C, with x recovered by dividing V by w.
The rule in (2) is the restriction of a single increasing-step
map on all positive elements of \(\mathbb Z[1/6]\), equivariant
under multiplication by any \(2^r3^s\) with integer exponents.

For points of one grade the intervals \([V(x),V(Sx)]\) are
disjoint or nested. In fact suppose \(V(x)<V(y)<V(Sx)\) at
equal grade. The dyadic scales must satisfy \(w(x)=2^k w(y)\)
for \(k\ge1\), since with the opposite ordering the first gap
would be at least \(w(x)\). Write \(V(y)-V(x)=j w(y)\) with
j a positive integer. Then \(3j<2^k\) gives \(3j+1\le2^k\), or
\(V(Sy)\le V(Sx)\). Equality means that the two successors
coincide. There is no endpoint equal to a same-grade start since
its trit valuation gives the next grade.

### Uniform reciprocal estimate

On every injective shortcut trajectory, the sum of reciprocals of
the states at least X is \(O(X^{-\eta})\) for some absolute
\(\eta>0\). Here the shortcut is \(T(2x)=x,\ T(2x+1)=3x+2\).
To see this on \([R,2R)\) with large dyadic R, inspect
\(r=\lfloor(\log_2 R)/2\rfloor\) parities. Each parity string
specifies one residue modulo \(2^r\), by lifting one bit at a
time. The two lifts give outputs after r steps differing by an
odd power of three or by one, hence they split on the next bit.
By the binomial upper tail, only \(O(R e^{-cr})\) possible
starts have more than \(.60r\) ones. The other outputs after r
steps lie below
\[
             2R(3^{.60}/2)^r+(3/2)^r=O(R^{1-\eta'}).
\]
The outputs on one trajectory are distinct. Divide both counts by
R, then sum dyadically, also covering the first partial octave.
This is the packing in [PEAKS §4](PEAKS.md) with its tail retained.

Each trajectory from C has an injective shortcut expansion.
The estimate therefore gives convergence of the product and
\[
       \sup_{x\in C:\ b(x)\ge B}|1-U(x)|\longrightarrow0
                                   \quad(B\to+\infty).           \tag{3}
\]
Indeed for a fixed Y the finitely many members of C below Y
have grades bounded above, and all future odd states have
strictly increasing grades. The product estimate for U then
uses only states above Y, uniformly. Let Y tend to infinity.

## 2. The closed sets and their derived sets

For every integer B put
\[
                K_B=\{V(x):x\in C,\ b(x)\ge B\}\cup\{L\}.
\]
Write \(K'\) for the set of real accumulation points of a set K.
Then
\[
 \boxed{\qquad K_B\ \text{is compact and well ordered in increasing order},
          \qquad K_B'=K_{B+1},\qquad \bigcap_{j\ge0}K_{B+j}=\{L\}.
         \qquad}                                                 \tag{4}
\]
In particular the number of iterations of deletion of isolated
points through which a point \(r<L\) survives is exactly
\(-v_3(r)-B\), counting membership initially as zero. Every
accumulation below L is from the left. The endpoint is left
after all finite iterations, whether or not L itself is rational.

**Proof.** Take distinct points \(V(x_n)\) tending to r below L.
By (3) we can pass to a subsequence of constant grade \(c\ge B\).
Each orbit must meet the same finite range of odd states. Indeed,
if all its odd states were at least Y, the reciprocal estimate
would give \(V(x_n)\ge L\exp(-O(Y^{-\eta}))\), excluding a fixed
neighborhood of r for Y large enough. The possible grades in the
finite range are bounded above, so the meeting occurs within a
bounded number of steps. After passing to a subsequence, there
are an integer \(d\ge1\) and a point \(y\in C\) with
\(S^d x_n=y\) for all n. Take d least for which such a
subsequence exists. Then \(S^i x_n\to\infty\) for every \(i<d\),
since a bounded subsequence at any such i would permit a further
constant subsequence. By (2),
\[
     0<V(y)-V(x_n)=\frac13\sum_{i<d} w(S^i x_n)
                      \le\frac L3\sum_{i<d}\frac1{S^i x_n}
                      \longrightarrow0.
\]
Thus \(r=V(y)\) with \(b(y)=c+d\ge B+1\), and the subsequence
approaches from below. Applying the argument to a subsequence
above r excludes any accumulation from the right.

Conversely each \(V(y)\) of grade at least \(B+1\) is approached
from below by the predecessors (1) in \(K_B\), by (2). The orbit
of o approaches L by (3). This proves the derived set assertion,
closedness and compactness. A strictly decreasing sequence would
have a limit from the right. Thus every nonempty subset has a
least member. The intersection follows from injectivity and the
finite grade of every member below L.

## 3. Two different minima

The minimum of H at grade B exists because \(H(x)>x\). Call it
\(M_B\). The values of H at that grade are dyadic multiples of
\(3^B L\). In particular
\[
              M_{B+1}=\frac3{2^{d_B}}M_B,
                       \qquad 1\le d_B\le4.                     \tag{5}
\]
For the upper bound on the ratio, take the actual successor of a
minimizer. For the lower bound, take a predecessor in (1) with
gap at most four of a minimizer at grade \(B+1\). One has
\(M_B\to\infty\) as B increases, since each finite range of x
has bounded grades. The unbounded gap of an arbitrary actual
step has disappeared from (5).

The minimum of V in \(K_B\) is attained uniquely at some
\(x_B\) of grade B. Indeed every higher grade point has a smaller
predecessor or, for L, smaller members of all grades. Write
\(l_B=V(x_B)\), so \(l_B\uparrow L\) by (3). There is an exact
alternative for successive minimizers.

* Either \(x_{B+1}=S x_B\) with \(1\le g(x_B)\le4\).
* Or there are \(k\ge1\) and an odd integer \(v\) with
  \[
       0<v<2^k,\quad x_{B+1}=3\cdot2^k x_B+v,\qquad
              \max(x_{B+1},x_{B+2})\ge9x_B+2.                    \tag{6}
  \]

**Proof.** The gap at \(x_B\) is the smallest g in (1) for its
actual successor. A smaller g would give a predecessor of the
same grade with a larger w and hence a smaller V by (2). This
proves the bound of four, including at a change of minimizer.

Now \(0<l_{B+1}-l_B\le w(x_B)/3\). With
\(d=a(x_B)-a(x_{B+1})\in\mathbb Z\) this says
\[
               0<2^d x_{B+1}-3x_B\le1.                          \tag{7}
\]
If \(d\ge0\) the difference must equal 1. Oddness forces
\(d=g(x_B)\) and this is an actual edge. For \(d=-k<0\),
(7) gives the formula in (6), with strict upper bound by oddness.
If \(k\ge2\) it gives the ninefold bound immediately. At \(k=1\)
the partner is \(6x_B+1\). Its genuine next odd state is
\(9x_B+2\). Any further change in (6) from that partner gives
an even larger value.

This gives a restriction on the original escape. Either its gaps
are eventually at most four, or (6) occurs infinitely often in
its component. Otherwise the sequence of minima from some point
onward follows actual steps. Its orbit meets the original orbit
with matching grades by definition. In the second alternative
(6) concerns the minimizing states in the component and need not
occur on the original orbit itself.

## 4. Formal scope

[Ordered.lean](Ordered.lean) verifies (4) and existence of a
first point at the initial grade for an abstract graded map.
The hypotheses are listed in `OddComponent.Data`. In this
application use C, S, V, L and b above. The field `uniform`
follows from (3), `back` from (1)–(2), and `exists_high`
from the orbit of o. For `jumps`, each increment at least
\(\epsilon>0\) forces \(x\le L/(3\epsilon)\) by (2), a finite set.
The Lean proof obtains a local one-sided gap by descending through
finitely many grades, using finiteness of large increments.
The auxiliary results `step_or_jump` and `jump_ascent` check the
integer deductions from (7), with a dyadic factor \(2^p/2^q\).
The construction of C and the verification of the hypotheses in
this application are written arguments, as are the bound of four
and (5).

Run with Lean 4.36.0 and Mathlib available.

~~~sh
lean -DwarningAsError=true Ordered.lean
~~~

The seven axiom reports use only `propext`, `Classical.choice`
and `Quot.sound`.
