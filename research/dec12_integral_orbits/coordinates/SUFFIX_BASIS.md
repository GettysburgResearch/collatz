# A short additive basis in the last odd states

**Finite theorem, with Lean verification of the main bounds.**
Let \(u=z_0\) be the terminal positive odd integer and let
\(z_1,\ldots,z_k\) be the previous odd states in reverse order.
Write
\[
       3z_i+1=b_i z_{i-1},\qquad b_i\in\{2,4\}.
\]
Assume no two consecutive multipliers are 4. This includes
all odd steps in every run of increasing edges in
[GROWTH](GROWTH.md). Here k counts odd departures.

For a nonnegative integer D let
\[
   E_D=\left\{\sum_{i=1}^k e_i z_i \bmod u:
                 e_i\in\mathbb Z,\ |e_i|\le D\right\}.
\]
Only the departing states are used. Once
\(k\ge\lceil\log_3 u\rceil\), one has \(E_3=\mathbb Z/u\mathbb Z\).
More precisely:

* **Seven consecutive digits suffice** as soon as
  \(u\le 1+(2k/3)3^k\). The signed range \([-3,3]\)
  can be replaced by \([0,6]\), by translation of the sumset.
* **Any fixed digit bound** D requires \(u\le 1+14Dk3^k\)
  for full coverage. Thus if these paths are sufficiently long,
  the shortest suffix giving coverage with D equal to three has
  length
  \[
       \log_3 u-\log_3\log_3 u+O(1).
  \]
  Increasing the fixed budget can save at most a bounded number
  of dates.
* **For a fixed nonempty word**, define
  \[
      A_0=0,\qquad A_i=(1+b_i A_{i-1})/3,\qquad
      S=3^k\sum_{i=1}^k A_i .
  \]
  If \(u>1\), the minimum D giving full coverage is between
  \[
       \left\lceil\frac{u-1}{2S}\right\rceil
       \quad\text{and}\quad
       \left\lceil\frac{u-1}{2S}\right\rceil+2 .                \tag{1}
  \]
  S is an integer determined by the multipliers.

In particular every hypothetical infinite increasing run
would exhibit this short basis at every sufficiently late
terminal. Indeed \(z_0+1\le (3/2)^n(x+1)\) after n odd departures
from x, so such a suffix exists.

## A grid before rounding

Put \(P_0=1,\ P_i=\prod_{j=1}^i b_j\) and \(C_i=3^i A_i\).
Iteration gives
\[
              z_i=u P_i/3^i-A_i,\qquad
              C_i=b_i C_{i-1}+3^{i-1}.                          \tag{2}
\]
Both \(P_i\) and \(C_i\) for \(i\ge1\) are trit units. One has
\(1/3\le A_i\le7\) by induction, with \(A_i\le5\) if \(b_i=2\).
The no-adjacency condition is used when \(b_i=4\).

Take all \(3^k\) choices with \(|e_i|\le1\).
The signed sums of \(uP_i/3^i\), reduced modulo u,
form exactly the grid with spacing \(u/3^k\).
Indeed if two choices differ, the largest differing index i
makes the difference of their sums, divided by u,
a rational of reduced denominator \(3^i\). Consequently
the multiset of the corresponding sums of \(z_i\)
modulo u is a perturbation of that grid by at most \(7k\).
For any arc of length L on the circle of circumference u,
the number of sums in the arc differs from \(3^k L/u\) by
at most \(14k3^k/u+2\), by enlarging and shrinking the arc.
This estimate on the signed ternary sums alone need not give
full coverage.

For arbitrary D let \(m=3^k\) and \(s=\sum e_i z_i\).
Then
\[
              u\mid ms+t,\qquad t=m\sum e_i A_i,\quad |t|\le DS.
                                                                    \tag{3}
\]
Full coverage requires \(u\le 2DS+1\), since \(m\)
is coprime to u. This proves the lower bound of (1) and the
necessity above. We next give a converse within two digits
of extra magnitude.

## Filling an interval with the correction terms

For \(i\ge1\) write
\[
   m_i=3^i,\qquad S_i=m_i\sum_{j=1}^i A_j,\qquad
   R_i=S_i+2m_i/3 .
\]
At index zero set \(m_0=1,\ R_0=S_0=0\).
We claim that with \(|e_j|\le3\) the integral values of
\(m_i\sum_{j\le i}e_j A_j\) include **every** integer in
\([-R_i,R_i]\). At \(i=1\), \(C_1=1,\ R_1=3\), as required.

For \(i\ge2\) one has
\[
       C_i\le 2R_{i-1}+1,\qquad
       R_i=3R_{i-1}+C_i.                                        \tag{4}
\]
Here is one verification of the first inequality. For \(j\ge1\)
the auxiliary bounds are
\[
 \begin{split}
     m_j &\le R_j,\qquad 5m_j+4C_j\le 6R_j+1,\\
     m_j+2C_j &\le2R_j+1,\qquad
     m_j+4C_j\le2R_j+1\quad\text{if }b_j=2 .
 \end{split}
\]
They hold at one. On passing from j to \(j+1\), the first
line follows from \(R_{j+1}=3R_j+C_{j+1}\) and \(m_j\le R_j\).
The first bound on the second line follows for the same reason.
When \(b_{j+1}=2\) the remaining bound reduces exactly to
\(5m_j+4C_j\le6R_j+1\). This proves (4) using (2).

Now let \(0\le t\le R_i\). Choose \(d\in\{1,2,3\}\)
with \(t-dC_i\) divisible by three. It is at most
\(3R_{i-1}\). If it is below \(-3R_{i-1}\), replace d
by \(d-3\). The new difference is nonnegative, and at most
\[
           -3R_{i-1}-3+3C_i\le3R_{i-1}
\]
by (4). Thus \(t=d C_i+3t'\) with \(|d|\le3\)
and \(|t'|\le R_{i-1}\). Reflection handles negative t.
This proves the interval claim by induction.

For any \(D\ge3\), adding the same digit e to all three-bounded
coefficients, with \(|e|\le D-3\), adds \(e S\) to t.
As \(S\le R_k\), these intervals overlap. Thus (3) can be
realized for every integer t with
\[
                   |t|\le R_k+(D-3)S .                          \tag{5}
\]
Once twice the right side plus one is at least u, coverage follows.
Indeed choose \(t\equiv-ma\bmod u\) inside this interval for the
desired residue a. Equation (3) gives \(s\equiv a\bmod u\).
This proves (1). Since \(k m/3\le S\le7 k m\), the seven-digit
sufficiency and the shortest suffix formula follow as well.

## Spread of individual states after an arbitrary rescaling

Here is a related consequence of the grid calculation, using only
the three digits \(-1,0,1\). Suppose \(k\le\log_3 u\).
No value of the signed sum modulo u can have more than
\[
                  M=1+\lfloor 14k3^k/u\rfloor                   \tag{6}
\]
representations. Indeed the unperturbed grid point must lie
in a closed arc of length \(14k\) about that value.
In particular all \(3^k\) sums are distinct modulo u
whenever \(u>14k3^k\). This injectivity holds up to
\(\log_3 u-\log_3\log_3 u-O(1)\) dates, within a constant
of the coverage threshold above.

Let \(1\le q\le u\) and let v be any unit modulo q.
Suppose j of the numbers \(v z_i\bmod q\), \(1\le i\le k\),
lie in a union of r translates of \(\{0,\ldots,h-1\}\),
where \(r,h\ge1\). Then
\[
 \boxed{\quad
 3^j\le M(1+40u/q)(1+2j(h-1))(1+2j/r)^r .\quad}                \tag{7}
\]
For \(q=u\) omit the factor \(1+40u/q\).
For example when \(u>14k3^k\), an arithmetic progression of
length h with invertible difference modulo u contains at most
\(\log_3 h+O(\log\log(3h))\) of these states, uniformly in u.
With \(k=\lfloor\log_3 u\rfloor\), for every
\(q\ge u^\epsilon,\ h\le q^{1-\eta}\), a union of \(o(k)\)
such translates captures at most
\((1-\epsilon\eta)k+o(k)\) dates for fixed \(0<\epsilon,\eta\le1\).

To verify (7), restrict the signed ternary sums to the selected
indices, padding all others with zeros. One has
\[
     \sum_{i=1}^k z_i
      \le u\sum_{i=1}^k P_i/3^i <20u ,
\]
since each pair of factors contributes at most \(8/9\)
and an extra factor contributes at most \(4/3\).
Thus each residue modulo q can occur for at most
\(1+40u/q\) integer sums, with at most M representations
per sum. Multiplication by v merely permutes these residues.
For \(q=u\) use (6) directly. In the other direction, assign
each selected state to one of its covering translates.
If a translate has n such states, their coefficients sum to
one of \(2n+1\) integers. The offsets within the translates
contribute between \(-j(h-1)\) and \(j(h-1)\).
Multiplying the counts and applying the arithmetic-geometric
mean inequality proves (7).

For full coverage by seven digits even an ordinary interval
can be reached by including the endpoint. Indeed every
\(0\le a<u\) is a sum with the stated digits and an additional
coefficient on u of magnitude at most 60, by the same
bound on \(\sum z_i\).

These results are compatible with a single exceptional path.
The ternary sums are an auxiliary family made from one orbit.
Their distribution does not impose a frequency law on the
individual gap symbols.

## Formal scope

From this directory with Lean and Mathlib 4.36.0 run

~~~sh
lean -DwarningAsError=true SuffixBasis.lean
~~~

[SuffixBasis.lean](SuffixBasis.lean) lists multiplier and state
pairs in physical order. The theorems `interval`, `coverage` and `short`
give the interval lifting step, the radius threshold and
the simple \(3^k\ge u\) criterion. The theorems
`span_bounds`, `necessary` and `sufficient` give the bounds
on S, the lower threshold \(u\le2DS+1\), and the sufficient
threshold from (5), respectively. The asymptotic statements,
the grid discrepancy and (6)–(7) are written deductions.
