# An isolated denominator and the response on either side

**PROPOSED written theorems.** Work with the shortcut Collatz map
\(T(x)=(3^e x+e)/2\), \(e=x\bmod 2\in\{0,1\}\), and let
\(Q_n(x)\) count the odd inputs to its first n steps.
The question concerns positive integers. We also use the formula
for signed integers in a finite counting argument.

Take a positive integer d and put
\[
 L=2d^3,\quad R=28d^2,\quad n=L+R,\quad
 H=d^3+15d^2,\quad N=2^L.
\]
For a positive odd y, define a binary table on \(0\le t<1\) by
\[
       F_{d,y}(t)=
       {\bf1}\{Q_n(y+2\lfloor 2^{n-1}t+1/2\rfloor)\ge H\}.
\]
Write
\[
          A_{d,y}(m)=\frac1m\sum_{0\le a<m}F_{d,y}(a/m)
            \qquad (m\text{ a positive integer}).
\]
The table is a cyclic list of the odd starts in a binary period,
sampled by rounding. Its integral is \(O(e^{-c d})\) uniformly in y.

* At the **one denominator** \(m=N\),
  \[
    \lim_{d\to\infty} A_{d,y}(N)=
       \begin{cases}
       0 & \text{if y reaches 1},\\
       1 & \text{if y avoids 1 forever}.
       \end{cases}                                                \tag{1}
  \]
  There is no dependence on the stationary real density or a
  predecessor theorem in this equivalence. The gap is absolute,
  including for a hypothetical cycle of arbitrarily large minimum.
* For each \(B>0\) there is a constant \(c_B>0\) such that
  \[
   \sup_{y\text{ positive odd}}\,
   \max_{1\le |m-N|\le 2^{c_BL}} A_{d,y}(m)\ll_B d^{-B}.
                                                                    \tag{2}
  \]
  This applies to **every integer** in both adjacent intervals.
  It uses the proposed proportional source comparison in PR231.
* When the spacing varies continuously, the limiting response
  near this denominator recovers all the positive odd fates, even
  from just the tables at \(y=1\). Equation (6) below also gives a
  uniform estimate at much larger displacements.

Thus the remaining sufficient bound is
\(\liminf_d A_{d,y}(N)<1\) for every fixed positive odd y.
The exponentially many tests in (2) leave exactly the needed
integer untested. No bound at it follows by interpolation here.

The idea of using counts at individual weights came from
[PR229, Runs](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/RUNS.md)
and [Slice](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/SLICE.md).
Here we change both the observable and the scale. In particular
the near-denominator result is for this new table.

## 1. The distinguished mesh

For any signed x and integer a the first R parities of
\(x+2^R a\) are those of x. The state after R steps is
\[
                       T^R x+3^{Q_R(x)}a.                         \tag{3}
\]
This follows by induction using the odd branch multipliers.
For \(a=0,\ldots,2^L-1\) the right hand side takes every residue
modulo \(2^L\) once. The first L parities form a bijection on these
residues. Indeed adding \(2^j\) preserves the preceding bits and
flips the next bit by (3). This also gives the integral assertion,
since for uniform t every odd class modulo \(2^n\) occurs equally
often and \(H-n/2=d^2\). We use the usual binomial tail inequality.

Let \(X_L\) have the fair binomial law with L trials and put
\[
            p_d(x)=\Pr\{X_L+Q_R(x)\ge H\}.
\]
Exactly \(A_{d,y}(N)=p_d(y)\). If x reaches 1 then
\(Q_R(x)=R/2+O_x(1)\) by alternation. If x is positive and misses
1, the inequality \((3z+1)^4\le2^7z^4\) at every odd input
\(z\ge3\), together with the even rule, gives
\[
       4R\le 7Q_R(x)+4\log_2 x,\qquad
       Q_R(x)\ge16d^2-O_x(1).                                     \tag{4}
\]
Every negative x stays negative and obeys
\(1\le |T^R x|\le 3^{Q_R(x)}2^{-R}|x|\), giving the last bound
in (4) as well. Consequently for each fixed odd x,
\[
                  p_d(x)=\chi(x)+O_x(e^{-c d}),
\]
where \(\chi\) is one for negative x or for positive x avoiding 1,
and zero otherwise. Indeed the distance of the binomial cutoff
from its center is at least \(d^2/2\) eventually. This proves (1). Only the odd total up to that date enters the test.

## 2. External estimate used for the nearby mesh counts

We use the fair-bit case of
[PR231, Reverse §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/REVERSE.md)
and [Source §§2–3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/proportional/SOURCE.md)
at that same head. These written inputs include the Subspace
Theorem. The onset need not be effective.

Precisely, for each \(B>0\) there is \(c>0\) such that for an
interval J of at least \(2^{(1-c)k}\) consecutive integers, any
odd \(1\le b\le2^{ck}\), any integer t and any set S of counts,
\[
 \left|\Pr_{a\in J}\{Q_k(t+ba)\in S\}
                   -\Pr\{X_k\in S\}\right|\ll_B k^{-B}.           \tag{5}
\]
For clarity, for each word of k bits the residue of a modulo
\(2^k\) is its source residue minus t, times \(b^{-1}\).
Use the comparison of the normalized residue to a uniform
variable on the circle. Membership of the count in S is
record measurable since each unresolved interchange preserves it.
Averaging the conditional error in Source (6) against the indicator
of that record event gives the required additive error, relative
to the interval length, before dividing by that length. For several
periods one may use whole periods and the absolute error in Source
§3 on the remainder, taking c smaller than the cutoff exponent.
Signed inputs are allowed by translation through a multiple of
\(2^k\). We need no estimate for an individual word.

## 3. Varying the denominator at real precision

Set \(j(u)=\lfloor u+1/2\rfloor\) and use the fixed number N of
samples in
\[
 D_{d,y}(v)=\frac1N\sum_{a=0}^{N-1}
   {\bf1}\{Q_n(y+2^R a+2j(v a/N))\ge H\}.
\]
For each \(B>0\), uniformly in positive odd y and real
\(|v|\le 2^{cL}\) with some \(c=c(B)>0\), we have
\[
   D_{d,y}(v)=\int_0^1 p_d\big(y+2j(v t)\big)\,dt+O_B(d^{-B}).
                                                                    \tag{6}
\]
To see this, divide the a interval by the value h of \(j(v a/N)\).
There are at most \(|v|+2\) subintervals. The first R steps there
are those of \(x=y+2h\), even when x is negative. The L-step
suffix starts at the progression in (3) with odd step at most
\(3^R=2^{o(L)}\). Thus (5) applies to every interval of length
at least \(2^{(1-c_0)L}\) for some \(c_0>0\). The shorter intervals
together cost \(O((|v|+2)2^{-c_0 L})\) and the rounding of the
interval lengths costs \(O((|v|+2)/N)\). Take \(c<c_0/2\).
No interchange of estimates on a rare first-R-bit event is needed.

For each fixed real v this gives the exact limit
\[
             D_y(v)=\int_0^1\chi\big(y+2j(v t)\big)\,dt .           \tag{7}
\]
It is also uniform on every fixed compact set of v, since only
finitely many signed integers occur. In particular
\[
 D_1(v)=
 \begin{cases}
    (1-1/(2|v|))_+ & v<0,\\
    0             & v=0,\\
    v^{-1}\int_0^v\chi(1+2j(u))\,du & v>0 .
 \end{cases}
\]
On \((k-1/2,k+1/2)\) for an integer \(k\ge1\), the derivative
of \(vD_1(v)\) is \(\chi(2k+1)\). The negative half is fixed
unconditionally by the negative orbits. Proving that the positive
half vanishes would suffice for all positive integers.

The corresponding real denominator in the sampling argument is
\(m=N/(1+2^{1-R}v/N)\), since
\[
  2^{n-1}a/m=2^{R-1}a+v a/N .
\]
In particular a denominator change of order \(2^{-R}\) can affect
the limiting answer. For integer m near N, take
\(v=2^{R-1}N(N-m)/m\). Extend the table periodically when necessary,
which is valid by (3). The difference between the N-term and m-term
averages is at most \(2|m-N|/\min(m,N)\).

## 4. All nonzero integer perturbations

For \(1\le |m-N|\le 2^{c_BL}\) the parameter of §3 satisfies
\[
                   2^{R-2}\le |v|\le 2^{R+c_BL}
\]
for large d. Choose \(c_B<c/2\), so that (6) applies. In the
integral the h values form an integer interval with two possible
fractional end weights. Up to \(O(1/|v|)\) it suffices to
take h uniform on that interval. The source \(y+2h\) is odd and
its next state is \((3y+1)/2+3h\). Apply (5) with
\(k=R-1\), odd step 3, to replace \(Q_R(y+2h)\) in (6)
by \(1+X_{R-1}\), independently of \(X_L\), with error
\(O_B(d^{-B})\). The new probability is
\[
               \Pr\{1+X_{n-1}\ge H\}\ll e^{-c' d}.
\]
This proves (2). The same argument covers real displacements
\(2^{(1-\eta)R}\le |v|\le2^{cL}\) for sufficiently small
\(\eta=\eta(B)>0\).

## Boundary

The central identity and dichotomy use elementary estimates.
Equations (2) and (6) use precisely the source comparison in §2.
A single unproved step remains in the proposed test, namely to
keep the exceptional denominator below the limiting value one for
each fixed y along some unbounded sequence. The adjacent tests
give no such interpolation. In fact at y equal to 1 the response
on the negative side of (7) already precludes uniform continuity
in the denominator on a fixed scale as d grows.

## Lean scope

[Weights12Mesh.lean](Weights12Mesh.lean) proves the central test
for the actual rounded grid. The theorem `odd_mesh_test` says
that every positive integer reaches 1 if and only if for every
positive odd y there are arbitrarily large d with at most half
of the N samples flagged. The proof uses the exact first two
moments on the grid. Its explicit bounds in the two cases are
\(2/d\) and \(1-2/d\) for all sufficiently large d depending on y.
The exponential estimates, the comparison away from the central
denominator and the real parameter limit are written arguments.
