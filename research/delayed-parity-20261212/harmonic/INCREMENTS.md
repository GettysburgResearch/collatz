# Detecting escape with a single entry of a ternary martingale increment

**PROPOSED written theorem.** The finite laws here are the ordinary
unbiased geometric-gap laws on successive trit grids. Take the largest
*positive* increment divided by its positive odd address. This statistic
converges. It tends to zero exactly when there is no positive escape.
The proof also identifies the entire distribution of the increments
with these weights, in a norm strong enough to control the maximum.
An upper bound tending to zero is open.

Use independent gaps \(G_i\) with \(\Pr(G_i=g)=2^{-g}\), \(g\ge1\).
Put \(s_i=G_1+\cdots+G_i\) and
\[
 Z_j=\sum_{i=1}^j3^{i-1}2^{-s_i},\qquad
 W_j(y)=3^j\Pr\{Z_j\equiv y\bmod3^j\},\qquad
 \Delta_j=W_{j+1}-W_j.
\]
Take \(W_0=1\). Inverting two modulo the odd modulus defines these
laws without using real values of \(Z_j\). Each \(W_j\) is periodic
of period \(3^j\), nonnegative and of mean one. Averaging its successor
over three lifts recovers it, so this is a martingale for Haar probability
on the ternary integers. Its finite recurrence uses initial data one and
\[
 W_{j+1}(y)=\sum_{\substack{g\ge1\\ 2^g y\equiv1\bmod3}}
             3\cdot2^{-g} W_j((2^g y-1)/3).                       \tag{1}
\]
This follows by exposing the outermost gap. At each j the summands
apart from \(2^{-g}\) are periodic in g of period \(2\cdot3^j\),
so all entries are exactly rational by geometric summation.

## Statements

On the **positive odd** addresses let
\[
       D_j(y)=\mathbf1_{y\le3^j}\frac{\Delta_j(y)}{y}.
\]
All of the following limits exist and are finite.
\[
 \boxed{\begin{aligned}
     \lim_j\sum_y D_j(y)&=\nu\bar U,\\
     \lim_j\sum_y|D_j(y)|&=L,\\
     \lim_j\max_y D_j(y)&=M,\qquad
     \lim_j\sup_y |D_j(y)|=M_* .
 \end{aligned}}                                                    \tag{2}
\]
Each limit is **strictly positive if any positive orbit escapes**,
and all four vanish otherwise. Here
\(\nu=\log2-\tfrac12\log3\) and \(\bar U\) is the logarithmic
mean of the survival product in [TRIT](TRIT.md). Every individual
fixed entry \(D_j(y)\) tends to zero unconditionally. In the two
maximum tests one may drop the cutoff entirely. In particular
\[
 \boxed{\displaystyle
   \text{every positive trajectory is bounded}\quad\Longleftrightarrow\quad
       \liminf_j\ \sup_{\substack{y\ge1\\y\ {\rm odd}}}
              \frac{W_{j+1}(y)-W_j(y)}{y}\le0 .}                   \tag{3}
\]
The supremum can always be evaluated on the least positive odd
representatives modulo \(3^{j+1}\), including zero as a candidate
value. The threshold concerns escape only. Additional cycles are
allowed on the left.

**Relation to prior work.** Section 4 recovers the raw-date
coefficient argument from [PR230, physical-clock increments](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/INCREMENTS.md)
for comparison. That note proves the raw-date escape criterion
in every coefficient norm above one and gives the full offset
profile in Hardy spaces. The main test here instead takes the
martingale of ordinary geometric-gap laws and the weighted
maximum at **odd** positive addresses. See also [PR233, all-depth comparison](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SURVIVAL.md)
and [PR232, weak first moment](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_RIESZ.md).
Here the sign comes from an exact martingale difference on the
ordinary ternary grid. The only external analytic input used is
Tao's Proposition 7.3 through [TAO](TAO.md).

## 1. The original signed trit

For positive odd x put
\[
 Sx=(3x+1)2^{-v_2(3x+1)},\quad
 V_j(x)=\prod_{i<j}\frac{3S^ix}{3S^ix+1},\qquad
 b_o(x)=\frac{\mathbf1_{x\equiv2\ (3)}-\mathbf1_{x\equiv0\ (3)}}x .
\]
The limit of \(V_j\) is the same \(U(x)\) as for the shortcut
\(T(2x)=x,\ T(2x+1)=3x+2\). There is an exact expansion
\[
      \frac{\Delta_j(y)}y
          =\sum_{\substack{x>0\ {\rm odd}\\S^jx=y}} b_o(x)V_j(x)
                       \qquad(y>0\ {\rm odd}).                    \tag{4}
\]
Indeed \(W_1\) has values \(0,1,2\) on classes \(0,1,2\)
respectively, so (4) holds at zero. The inverse
\(x=(2^g y-1)/3\) is a positive odd integer whenever integral
and gives the actual gap g since y is odd. The coefficient
\(3\cdot2^{-g}/y\) in (1) after division is
\(V_1(x)/x\). Iteration proves (4). At every fixed j,y
absolute convergence follows from (1) applied to the bounded
absolute initial discrepancy.

The total signed weight in the limit is
\[
                  \sum_{x>0\ {\rm odd}} b_o(x) U(x)=\nu\bar U .    \tag{5}
\]
To check the ordering, sum \(D(x)U(x)\) of [TRIT §3](TRIT.md)
by extracting \(x=2^a u\) with u odd, initially up to a finite
cutoff. The inner signed sums for u are bounded uniformly in
the cutoff and a by the same one-trit estimate on odds, detailed
below. Their prefactors \(2^{-a}\) are summable. Since
\(U(2^a u)=U(u)\), one may pass to the limit and the two geometric
sums according to the parity of a give exactly \(b_o(u)\).
This proves (5).

## 2. A uniform tail before or after taking the absolute values in y

Define \(B_j^{>X}\) by the formula for \(D_j\) with only
\(x>X\) in (4). For any \(A>0\),
\[
                   \sup_j\sum_y|B_j^{>X}(y)|
                           \ll_A(1+\log X)^{-A}.                   \tag{6}
\]
One may enlarge the cutoff \(3^j\) on y to \(6\cdot3^j\) here.

Work on an octave \(2^i\le x<2^{i+1}\) of odd inputs.
For \(i\le4j\) set \(r=\lfloor i/4\rfloor\).
The output \(S^j x\) is determined by \((q_r(x),T^r x)\).
Here \(q_r\) counts odd departures in the first r shortcut steps.
There cannot have been more than j such departures before date r.
If there have been exactly j, finish by removing the remaining
halvings up to the odd state. Otherwise continue to the desired
odd depth. The contribution to \(1-V_j\) from the discarded
first r shortcut steps is at most \(2^{r-i}/3\), since
\(T^l x\ge2^{-l}x\). Thus \(V_j\) can be read from the pair
up to this pointwise error.

Apply the odd-input version of [TAO (1)](TAO.md) on subintervals
of the octave to any bounded test of the output, including any
choice of signs on the possible y, times the retained part of
\(V_j\). That version follows from (5) of TAO by taking
\(\lfloor(\log_2 H)/32\rfloor\) odd steps on an interval of H
integers. Discarding the exponentially small long-gap event leaves
a deterministic continuation to date r. The proof in TAO §3 works
for each centered residue modulo three, hence also for their
differences. Partial summation gives a bound
\(O_A((1+i)^{-A-2})\) for every full or partial octave.
This also explains the uniform estimate used in (5), taking
\(U(T^r x)\) as the approximate mark there.

For \(i>4j\) we can estimate the tail by absolute values even
in x. If \(S^j x\le 6\cdot3^j\) then the elapsed shortcut time
through j odd transitions is at least \(i-\log_2 6\), by the
affine lower bound \(S^j x\ge3^j2^{-s}x\) at elapsed time s.
Thus among the first \(i-3\) shortcut updates there were at
most j odd ones. The binary period test gives an exponentially
small proportion for large i by the binomial tail.
The reciprocal weights cost \(O(e^{-ci})\) on that octave.
Summing proves (6), by choosing all output signs at once.

## 3. The limiting atoms

Group the odd starts by the equivalence relation
\[
          x\sim x' \quad\Longleftrightarrow\quad
                 S^l x=S^l x'\ \text{for some common }l\ge0 .
\]
The requirement of **the same** l matters. Denote a class by C and
put
\[
                        a_C=\sum_{x\in C} b_o(x)U(x).               \tag{7}
\]
The sums use increasing x. They define a vector in sum norm,
\(\sum_C |a_C|<\infty\). Indeed membership is determined by
\(q_r(x),T^r x\), since these determine the odd state at any
specified sufficiently late common odd depth, for instance r.
Apply the first octave argument of §2 with arbitrary signs on the
classes and the approximate mark \(U(T^r x)\). Thus tails after
grouping are uniformly small in sum norm. All nonescaping classes
have zero coefficient by \(U=0\) there.

For each fixed **finite** collection of x, at sufficiently late j
every output lies below \(3^j\), since
\(S^j x+1\le(3/2)^j(x+1)\). Two of these outputs eventually
coincide exactly when their inputs belong to the same class.
The contributions from the finite collection in (4) therefore
have the same limiting masses as their class sums with \(V_j\)
replaced by U. Send the finite cutoff to infinity using (6)
and the sum norm convergence in (7). The three remaining limits
in (2) are
\[
                   L=\sum_C |a_C|,\quad
                   M=\sup_C (a_C)_+,\quad M_*=\sup_C |a_C| .
\]
The same proof works with enlarged cutoff \(6\cdot3^j\).
This covers all least positive odd representatives modulo \(3^{j+1}\),
proving (3). Formula (5) gives the first limit in (2).
On escape \(\nu\bar U>0\) by TRIT (2), which forces a positive
entry in (7), and hence all three norms are positive. The assertion
about each fixed address follows by the same finite truncation,
since the escaping outputs leave every bounded set and all other
factors \(V_j\) tend to zero.

One quantitative feature of this proof is that for any
\(\epsilon>0\) the sum norm outside the outputs of at most K
ordinary inputs is at most \(\epsilon\), uniformly in j,
for a sufficiently large K depending only on \(\epsilon\).
A bound on individual low trits, or almost-everywhere convergence
of the martingale on Haar sampling, leaves open the possibility of
mass at such moving addresses.

## 4. A raw-date version

Define for every integer y
\[
 R_j(y)=\sum_{\substack{w\in\{0,1\}^j\\r_w\equiv y\pmod{3^{|w|_1}}}}
      \frac{3^{|w|_1}}{2^j}.
\]
Here \(r_w\) is the modular calculation of [TRIT](TRIT.md) and
\(|w|_1\) counts ones. This row has period \(3^j\) and mean one.
Equivalently start at \(R_0=1\) and use
\[
 R_{j+1}(y)=\tfrac12 R_j(2y)+
               \tfrac32\mathbf1_{y\equiv2\bmod3} R_j((2y-1)/3).
\]
It is a different finite row from \(W_j\). The limits and
conclusions (2)–(3) hold upon replacing \(W_j\) everywhere by
\(R_j\), now using **all** positive addresses. The first limiting
constant is unchanged and the other three use the corresponding
same-date classes for T.

Indeed the analogue of (4) has \(T^j x=y\) and
\(D(x)U_j(x)\) from TRIT in the summand, with all positive inputs.
This follows at \(j=0\) from \(R_1-1=xD(x)\), then by the displayed
recurrence. If \(y\le6\cdot3^j\), necessarily
\(x\le6\cdot6^j\), so the first octave argument of §2 covers all
large indices i with \(r\le j\). Use TAO (1) without the odd
restriction. The remaining assertions follow exactly as in §3.

[Exact finite checks](check_increments.py) compare forward and
inverse residue recursions, three-lift averaging, raw word counts
and small positive-address increments. They do not test the limits.
