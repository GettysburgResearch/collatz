# How many Collatz orbits does the centered chart carry?

**PROPOSED, with finite exhaustive computation.** Write
\(T(x)=(3^b x+b)/2\) with \(b=x\bmod2\), on ordinary integers or
on \(\mathbb Z_2\). The chart in
[T-9315](https://github.com/GettysburgResearch/collatz/blob/8538af0fd883539f7be7bc2cf3c4b15219432545/research/adelic-cusp/claims/T-9315-centered-rational-power-equivalence.md)
has arrows
\[
       64 A'=81A-17e,\qquad e\in\{0,1\},\quad A=e\bmod64.
\]
Take its full forward survivor set in \(\mathbb Z_2\), with map \(S\).
Every infinite digit sequence specifies exactly one survivor by
iterating the inverse maps \(a\mapsto(64a+17e)/81\). Different first
digits give disjoint images. Each length-h cylinder is uncountable,
and on it the input is fixed modulo \(64^h\).

## 1. Statement and ordinary consequence

Let \(F\) be any nonconstant rational function over \(\mathbb Q\)
defined and 2-adically integral on the survivor set, taking an ordinary
integer value on at least one ordinary integer where defined. Suppose
there is a fixed \(h\ge1\) such that for every survivor A
\[
                 F(S^h A)=T^{m(A)} F(A)                           \tag{1}
\]
for some nonnegative integer \(m(A)\). There is no bound or continuity
requirement on the chosen times. Then (1) holds with h replaced by
**one** and m by **six**. Up to reflecting the input \(A\mapsto1-A\),
the complete list consists of 104 maps
\[
                  F(A)=(dA-c)/17,\qquad d=c-c',\quad c>c',
                                                                    \tag{2}
\]
with \(c,c'\) from the same list
\[
       65,\ 73,\ 85,\ 89,\ 101,\ 103,\ 119,\ 125,\ 130,\ 143,\
       146,\ 170,\ 179,\ 206,\ 260.
\]
Exclude exactly the pair \((d,c)=(187,260)\). This last map works
on the chart but takes no ordinary integer value on an ordinary
integer. For all the other pairs, \(dr=c\bmod17\) for some r.

Suppose now there really is an **ordinary** survivor \(A_0\ge2\).
Then \(A_i=S^i A_0\to\infty\) since \(A_i-1\) grows at least by
the factor \(81/64\). Its residue r modulo 17 is fixed. Each
positive-slope map with \(dr=c\bmod17\) gives, from sufficiently
late dates, actual positive integers escaping under T. These are
the following numbers of maps and distinct components among them.
Two orbits are in one component if some forward iterates meet, with
no requirement on the two elapsed times.

| r | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Maps | 19 | 23 | 7 | 11 | 9 | 6 | 7 | 9 | 9 | 6 | 3 | 6 | 8 | 11 | 5 | 5 | 8 |
| Components | 9 | 11 | 5 | 5 | 5 | 4 | 4 | 4 | 5 | 4 | 2 | 4 | 4 | 4 | 4 | 3 | 4 |

For example, \(3A-10,\ 5A-10\) work for every r and are in distinct
components. The third universal integral map, \(2A-7\), goes to
\(3A-10\) in one step. To compute the table normalize each pair
\((d,c)\) until d is odd. While d is even, one T step replaces the
pair by
\[
              (3^b d/2,\ (3^b c-17b)/2),\qquad b=c\bmod2.
\]
The normalized sequences still obey the six-step relation along
the chart. If two meet with a fixed shift \(l\ge0\), then at
arbitrarily late block boundaries one is the l-step image of the
other. Pass to a subsequence with the same l-bit word of grade q
(number of ones). Comparing the leading coefficients gives
\(2^l d_2=3^q d_1\). Oddness forces \(l=0\), hence the normalized
pairs are identical. This proves the criterion in both directions.

## 2. Why arbitrary clocks and rational functions reduce to six-bit words

Fix an h-digit cylinder. Countably many choices of the elapsed
time and parity word cover it under (1). One choice therefore gives
an identity of rational functions, by infinitely many specializations.
On this cylinder \(S^h\) is an affine map of slope \((81/64)^h\).
In particular the all-zero and all-one cylinders give identities
\[
                 F(L_i x)=a_i F(x)+b_i,\qquad i=0,1,
\]
where \(L_i\) is the dilation about i with that slope, and
\(a_i\ne0\). The finite poles of F over an algebraic closure form a
finite set invariant under each dilation. Such a set must be empty.
The same reasoning applies to the zero set of the derivative by
differentiating the identities. Thus F is affine. Its values at
0 and 1 are integral at two, so its slope and intercept are too.
Reflecting the input commutes with S. Write \(F=(dA-c)/17\)
with d positive.

On any h-digit cylinder the identity of slopes forces
\(3^q/2^m=(81/64)^h\), hence \(q=4h,\ m=6h\). The same word is
followed on the whole cylinder since F preserves congruences at two.
For a word w of length l and grade j use its carry C given by
\[
  2^l T^l x=3^j x+C(w),\qquad
  C(\varnothing)=0,\qquad C(wb)=3^b C(w)+2^l b.
\]
Write \(C_j\) for the set at length six and grade j.
A six-bit word is determined by the residue
\(-3^{-j}C(w)\bmod64\) of x. The 64 residues are distinct by the
parity bijection, or by direct computation.

The entire output carry must equal
\[
       \frac{81^h-64^h}{17}c
            -d\sum_{i=0}^{h-1}81^{h-1-i}64^i e_i .               \tag{3}
\]
Keep the first \(h-1\) digits and vary the last. The first \(6h-6\)
output bits stay fixed. The last six therefore have a common grade
j and their two carries differ by d, by (3) and concatenation.
This restricts d to a list of **94 positive integers**. Now c is
integral by the ordinary value hypothesis.

## 3. A bound for the grade of every suffix

Consider any node with k input digits still to read. Its output
suffix of length \(6k\) has a fixed grade \(4k+t\), since the
output prefix is fixed and the total grade is prescribed.
Write s for its output suffix carry on the all-zero continuation
and \(z=s/81^k\). From (3), the carry on other continuations is
reduced by d times the corresponding k-digit sum. Indeed the
prefix contribution has the common suffix grade, and the suffix
carry is multiplied by \(64^{h-k}\).

At an internal node the children have excesses \(u,v\) and coordinates
\(z_0,z_1\). With \(a=3^u C,\ b=3^v C'\), one has
\[
 \begin{split}
      81z &=64z_0+a,\qquad 81z-d=64z_1+b,\\
      C&\in C_{4+t-u},\qquad C'\in C_{4+t-v}.                      \tag{4}
 \end{split}
\]
The leaves have \(t=z=0\). We claim **every node has \(t\le1\)**,
independently of h.

Here are details of the finite induction in
[check_lifts.py](check_lifts.py), including how to check that its
sets suffice. Fix d. Use \(L=0\) except \(L=1\) when \(d=34\).
Keep a finite set of triples \((t,r,D)\) for pairs of nodes at the
same depth, with excesses \(t,r\ge-L\). In this description
\(D=z-\tilde z\) is **only tracked when**
\[
                   D\in 3^{\min(0,t,r)}\mathbb Z.                \tag{5}
\]
At lower excesses just test (5). The code stores differences and
the scaled carries \(a,b\) in units of \(1/G\) for \(G=3^{L+2}\).
This suffices since a tracked parent has children of excess at
least \(-L-2\).

Start the set with \((0,0,0)\). Suppose every child has excess at
most one and \(0\le z\le118\). A parent of excess at least \(-L\)
has excess at most three. For each excess t in this range, try
every pair of choices in (4) whose child excesses are at most one.
Their sibling difference is
\[
                      z_0-z_1=(d-a+b)/64.
\]
It must satisfy (5) for \(u,v\): the displayed expression gives
the required 3-adic order, and the actual coordinates have only
powers of three in their denominators. Require membership in the
set when tracked. **No choices survive at t equal to two or three**
in the final sets. For \(t\le1\) the largest possible a is at
most 780 by the seven six-bit carry lists, since
\(u\le\min(1,5-j)\) for grade j. Hence
\(0\le81z\le64\cdot118+780<81\cdot118\), also for \(t<-L\).

For two surviving parent choices use \(u,a,v,b\) and \(w,c_0,y,f\).
Try every D satisfying (5) and \(|D|\le118\). The four child
differences, multiplied by 64, must be
\[
  81D-a+c_0,\quad 81D-b+f,\quad
  81D-a+f+d,\quad 81D-b+c_0-d .
\]
Again (5) holds for each child pair: the child excess on each side
is at most four above the corresponding parent excess, and the
factor 81 supplies these four powers of three. The other terms have
sufficient 3-adic order and the actual differences have no other
denominators. Test these four constraints and add the parent triple
if all pass. In the code the first constraint modulo 64 shortens
the enumeration without discarding a possibility.

Repeat to closure. Only finitely many triples are eligible.
There are 5,696 entries in the final sets combined over d, and
the largest set has 506. These closed sets prove the claim by
induction from the leaves. The procedure permits spurious
pairs, which is harmless for an exclusion.

## 4. The finite test of the starting map

At a node with excess t and remaining chart input A, the current
output as a function of A has form
\[
                     X=3^{-t}(dA-r)/17 .
\]
Initially \(t=0,\ r=c\). For digit e read the six output bits from
\(3^{-t}(de-r)/17\bmod64\), giving grade j and carry C. Substitution
of the two affine recurrences gives the next parameters
\[
          u=t+4-j,\qquad
          64r'=81r-17(d e+3^u C).                                  \tag{6}
\]
At depth h the parameters are exactly \((0,c)\) on every branch.
Repeat the experiment indefinitely. There are only finitely many
parameter values on the repeated tree for this fixed h. From any
node, solving (6) back along the all-zero continuation bounds
\(r\le780\), since \(3^u C\le780\) and the boundary term decays
as \((64/81)^n\). Using all ones gives \(r\ge d\).

Thus only 67,478 starting pairs remain. Starting from the singleton
\(\{(0,c)\}\), apply both arrows (6) to each member of the current
set. Discard a start if a descendant violates one of the three bounds
\(t\le1,\ d\le r\le780\). A repeated set other than a return to the
initial singleton also precludes that return, by determinism of the
set update. For these starts exact arithmetic gives

* 67,216 exclusions by a bound, all by step eight,
* 157 exclusions by repetition without a return,
* 105 returns, all at the first step.

The returned starts are precisely (2), using \(C_4\). Conversely
(3) at \(h=1\) shows that these words work: the required carries
are \(c,c-d\) and the residue condition forces those words. This
proves the classification after imposing the one-value test. Run `python -OB check_lifts.py` to
regenerate both finite checks and the component table.

## Boundary of the conclusion

This computation bounds the possible maps for **all** grouping
lengths, without a search cutoff on h. It requires the full chart
in (1). A function that works only on the words seen along one
hypothetical ordinary path need not satisfy that hypothesis.
Neither existence nor nonexistence of an ordinary survivor is
established. The argument also places no restriction on other
ways in which an integer could escape.

## Exact scope of the formal checks

[Suffix.lean](Suffix.lean) proves the unbounded-depth inference
\(\texttt{Closed}\Longrightarrow t\le1\) in §3. To simplify
the interface it uses a second version of the pair test. Require
just that **G times the difference is an integer** instead of (5).
Use \(D=Gd,\ B=118G\) in the Lean system and scale all coordinates
and first carries by G. At a node of height k the scaled coordinate
times \(81^k\) is integral by its definition. For a tracked parent
both scaled first carries are integers. Hence all the tested scaled
child differences are integral once multiplying them by 64 gives an
integer, as proved in `clear64`. The script replays this larger set
test too, with 51,128 entries in total and 4,520 in the largest set.

[Returns.lean](Returns.lean) proves (6) for arbitrary grade, the
extremum argument for the interval \([d,780]\), the inference from
a repeated set and the odd-slope test for a shift. For the extremum
argument take the finite index set of parameters in one return
tree with its last level identified with the start. Each extremum
has both successors in this set.

Replay each file under Lean 4.36.0 with Mathlib by running
`lean -DwarningAsError=true` followed by the filename. The two
finite enumerations (including the closed-set hypotheses and the
choice of the concrete six-bit lists), the translation of the
chart to the tree and the rational function argument are outside
Lean. The computation uses exact integer and rational arithmetic.
