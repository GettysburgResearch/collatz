# A rotated trit limit at zero detects every positive exception

**PROPOSED written theorems.** Write f for the specified real
density of the stationary pair \((R,Z)\) under the two fair
affine maps \(x/2,(3x+1)/2\). At a positive odd integer x,
write \(\nu_x\) for the conditional law of \(x-Z\) at \(R=x\)
defined in [PR 229, Sections §1](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Singular.md).
Use U for the next-odd map, and \(A_d(x)\) for the total
number of halvings in d odd steps. Put
\[
   \mu=\sum_{x>0\ {\rm odd}} f(x)\nu_x,\qquad
   Q_d=3^d\,(4^d/3^d)_*\big(\mu|_{3^d\mathbb Z_3}\big),\qquad
   \overline Q_N=\frac1N\sum_{d=1}^N Q_d.
\]
Thus we retain d zero digits, remove them, and multiply by
the ternary unit \(4^d\). All these measures have mass \(1/2\).
Let H be Haar probability on the ternary integers,
\(B\) the positive odd integers never reaching 1, and
\[
             F=\sum_{x\in B} f(x),\qquad
             \alpha=\log_2(6/5).
\]

* If every positive integer reaches 1, the \(Q_d\) converge
  in total variation to a **singular** measure.
* Otherwise \(F>0\), and **every** weak subsequential limit of
  \(\overline Q_N\) dominates \(\alpha F H\). Moreover the
  \(Q_d\) cannot converge even weakly. For all sufficiently
  large fixed k the mean sum norm of the changes at trit
  depth k has strictly positive lower limit.
* This gives a test using only nonnegative rational masses
  on \(O(\sqrt N)\) cells, specified in Section 4. Under
  universal arrival almost all the mass fits in a vanishing
  fraction of the cells. With any exception the same test
  loses at least \(\alpha F\) in the limit.

The inputs from [Overlap](OVERLAP.md), Sections and
[Diagonal](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md)
include the real density and the external estimates used there.
The unresolved step is to prove singularity of some averaged
limit, or equivalently to reach the full mass in the finite
test. We do not prove either condition.

## 1. The exact change of scale

Let C be any set of positive odd integers with
\(x\in C\Longleftrightarrow Ux\in C\). Write
\(\mu_C=\sum_{x\in C} f(x)\nu_x\).
For every \(d\ge0\),
\[
 \boxed{\quad
  3^d(4^d/3^d)_*(\mu_C|_{3^d\mathbb Z_3})
       =\sum_{x\in C} f(x)(2^{b_d(x)})_*\nu_x,\qquad
              b_d(x)=2d-A_d(x).
 \quad}                                                         \tag{1}
\]
Indeed at an odd y in C, peel d outer reverse gaps.
If s is their total and P their affine offset, the
preimage is \((2^s y-P)/3^d\). The d zero trits say exactly
that it is an integer x. It is then positive odd, with
\(U^d x=y,\ A_d(x)=s\), by the inverse calculation of
Diagonal §2. In particular \(x\in C\). Its weight in
\(f(y)\nu_y\) is \(3^{-d}f(x)\), and the trit difference
at y is \(3^d2^{-s}\) times the fresh difference at x.
Conversely every x in C occurs once. This gives (1).
In particular
\[
               \mu_C(3^d\mathbb Z_3)=3^{-d}\mu_C(\mathbb Z_3).
                                                                    \tag{2}
\]
For all odd x the total mass is \(1/2\) by Diagonal (4).

On the basin of 1 the integers \(b_d(x)\) are eventually
constant for each x. Thus (1) on that set converges in
total variation by summability. Its limit is singular as
a countable sum of unit translates of the singular sections.
Under universal arrival this proves the first assertion.

## 2. A lower bound from first passages through the integers

For every \(x\in B\),
\[
  b_0(x)=0,\qquad b_{d+1}(x)\le b_d(x)+1,\qquad
  b_d(x)\ge \alpha d-\log_2 x .                                  \tag{3}
\]
In fact all visited odds u are at least three, hence
\(3u+1\le(10/3)u\). Multiplying this inequality through
d odd steps gives \(2^{A_d(x)}\le (10/3)^d x\).
In particular the exponents in (3) visit every positive
integer through \(\lfloor\alpha N-\log_2 x\rfloor\)
by time N. They need not be increasing.

Set \(D=3^k,\ T=2\cdot3^{k-1}\). Denote by \([k]\)
projection to residues modulo D. Averaging the powers of
2 over T consecutive exponents gives the uniform law on
each valuation shell, fixing zero. Thus by (2) the same
average applied to \(\mu_B^{[k]}\) gives \(F H^{[k]}\).
Keep just complete runs of T first-passage exponents
from each source in B. For every set A of residues,
\[
 \boxed{\qquad
       \overline Q_N^{[k]}(A)
         \ \ge\ \alpha F\frac{|A|}{D}-O(D/N).
 \qquad}                                                         \tag{4}
\]
The loss is bounded by
\(N^{-1}\sum_{x\in B} f(x)(T+1+\log_2 x)\),
using (3), also when the number of complete runs is zero.
This is finite by the inverse-square bound. At fixed k
the estimate passes to every weak limit and cylinders
determine the asserted measure domination.

## 3. Mean changes at fixed resolution

Suppose \(x\in B\) is fixed. In the notation of
[Overlap (7)](OVERLAP.md) let \(B_{x,v}\) be the lists of
compressed residues for this x. Their union S satisfies
\[
              f(x)\nu_x^{[k]}(S)\ge f(x)-O(1/\sqrt k),
             \qquad |B_{x,v}|\ll D3^{-v}/\sqrt k .
\]
Take k large enough that the first bound is at least
\(f(x)/2\). Let \(d_i\) be the first date \(b_{d_i}(x)=i\),
for \(1\le i\le m=\lfloor\alpha N-\log_2 x\rfloor\).
For N large these are strictly increasing dates at most N.
Writing \(P_i=Q_{d_i}^{[k]}\), (1) gives
\[
                        P_i(2^i S)\ge f(x)/2.
\]
For a fixed b in a retained valuation shell v,
membership \(b\in2^i S\) uses at most \(|B_{x,v}|\)
classes of i modulo \(2\cdot3^{k-v-1}\).
Apply [Overlap (9)](OVERLAP.md) with clock i and weights
\(P_i(b)\), then sum over b. Since the table masses are
\(1/2\), we get
\[
       \frac{mf(x)}2\ \ll\
       \frac{m}{\sqrt k}
       +\frac{D}{\sqrt k}\left(1+
            \sum_{d<N}\|Q_{d+1}^{[k]}-Q_d^{[k]}\|_1\right).
\]
Here the variation along a subsequence is no larger than
the full one. For sufficiently large fixed k this proves
the claimed positive lower mean change. In particular
vanishing lower mean change on every fixed projection is
equivalent to universal arrival.

## 4. A finite concentration test

Use integers N tending to infinity,
\[
    k=\lfloor\tfrac12\log_3 N\rfloor,\quad D=3^k,\quad
                       h=\lfloor D k^{-1/4}\rfloor .
\]
Use N large enough that \(k\ge1\). For each date
\(k^2\le d\le N\) take \(n=128d\), and all binary
words w of length n. Set
\[
             P_w=\sum_{i<n} w_i2^i3^{\sum_{i<j<n}w_j}.
\]
If there is an odd positive y satisfying
\[
         0<2^n y-P_w\le2^{n-2d},\qquad
                         3^d\mid 2^n y-P_w,                       \tag{5}
\]
it is unique. In that case add mass \(12^d/(N2^n)\) to
the entry
\[
               4^d\,2^{-n}(2^n y-P_w)/3^d\bmod D.                 \tag{6}
\]
No other words contribute. Write \(C_N\) for the sum of the
h **largest** entries after all dates. Then
\[
 \begin{array}{ll}
 B=\varnothing &: C_N\longrightarrow 1/2,\\[2pt]
 B\ne\varnothing &: \displaystyle\limsup_N C_N\le1/2-\alpha F.
 \end{array}                                                       \tag{7}
\]
The table size in this statement does not bound the work of
enumerating the words.

First prove the statement for the table \(\overline Q_N^{[k]}\).
If \(B\ne\varnothing\), use (4) on the complement of any
h cells. If \(B=\varnothing\), (1) gives a fixed limit in
total variation, with each x contributing one unit translate
of its section. At depth k this limit is concentrated, up to
\(O(k^{-1/2})\), on \(O(D/\sqrt k)\) cells. Indeed translate
each list of Overlap (7) by the corresponding power of 2,
the same power for all rational preimages of a given x.
The discarded mass does not change. For large k the number
of cells fits the chosen h. Total variation convergence
also controls the projected averages at this moving k.

### Replacement by ordinary real windows

For clarity, before word truncation consider the table
\[
 W_{d,k}(b)=\frac{3^d}{\epsilon_d}
       \sum_{y>0\ {\rm odd}}\Pr\big\{
        0<y-R\le\epsilon_d,\quad y-Z\in3^d\mathbb Z_3,\quad
          (4^d/3^d)(y-Z)\equiv b\pmod D\big\},\qquad
                 \epsilon_d=4^{-d}.
\]
We claim
\[
     \sup_{d\ge k^2}
        \|W_{d,k}-Q_d^{[k]}\|_1\longrightarrow0
                         \quad(k\to\infty).                       \tag{8}
\]
The total mass tends to \(1/2\) as d grows, by peeling the
first d gaps. Indeed at odd preimage x the term is the mean
of \(f(x-u)\) for
\(0\le u\le \epsilon_d\,2^{A_d(x)}/3^d\le x/3^d\).
Use continuity and the summable inverse-square majorant.

Peel k more gaps, with notation \(p,x,s,B(p)\) from
Overlap §1. For the indicated p, the cell is
\(2^{2d-A_d(x)}B(p)\bmod D\) both for the real experiment
and in (1). In the real experiment the mass is
\[
 \frac1D\int_0^1 f\left(\frac pD-
           \frac{2^{s+A_d(x)}\epsilon_d}{D\,3^d}u\right)\,du .
\]
This follows by the same affine substitution as in (1).
Only positive p can contribute because the displacement
has the displayed sign. Compare with \(\pi(p)=f(p/D)/D\).
Restrict first to \(p\le K D,\ s\le3k\) for K fixed.
Since \(x\le p+D\), the shift is at most
\((K+1)2^{3k}3^{-d}\), tending uniformly to zero.
The sum of absolute errors on these p tends to zero.
Indeed f is bounded and Riemann integrable on every
compact interval by Density. The mean oscillation on
mesh points of spacing \(1/D\), over neighborhoods of
radius tending to zero, tends to zero. To see this,
fix a finite partition with small upper-minus-lower
integral, and discard mesh points within that radius
of its boundaries. The other points use the oscillations
within the partition intervals.

The discarded ideal mass is \(O(1/K)+o(1)\) by the
inverse-square bound and Sections (10) for the centered
clock. As both total masses tend to \(1/2\), nonnegativity
also controls the discarded real mass. Let K grow to
obtain (8).

### Removal of the stationary seed

Truncate the stationary series after n outer bits.
Both coordinates with seed zero are represented by
\(P_w/2^n\) with the bits in order of application.
Their observed event and label are exactly (5)–(6).
The trit residue is unchanged to depth \(d+k\) unless
there are fewer than \(d+k\) ones. This costs at most
\(2^{d+k}(3/4)^n\) by the expectation of the inverse
power of two of their count. The real tail exceeds
\(2^{-4d}\) with probability at most
\[
              2^{2d}
       \left(\frac{1+\sqrt3}{2\sqrt2}\right)^n\mathbb E\sqrt R .
\]
Both errors are \(o(12^{-d})\) uniformly for \(k\le d\).
The boundary intervals at the two real endpoints around
each positive odd y cost \(O(2^{-4d})\) in total by the
inverse-square bound on f. On all other samples the event
and the label agree. Since each sample contributes to at
most one cell, these bounds control the **sum norm** after
normalization, uniformly in the number of cells.
Together with (8) and the negligible \(O(k^2/N)\)
initial part of the ideal average, this proves (7).

## Verification boundary

[Weights12Scenery.lean](Weights12Scenery.lean) checks the
growth and record argument of (3) for finite chains of the
odd-step equations with departure values at least three.
The threshold m there is specified by the cleared comparison
\(2^m 5^N x\le6^N\). It also checks the weighted clock
estimate used in Section 3. Measure statements, the use
of the external estimates and the limiting test remain
written mathematics.

Run `lean -DwarningAsError=true Weights12Scenery.lean` with
Lean 4.36.0. The six printed axiom lists use only the
standard axioms.
