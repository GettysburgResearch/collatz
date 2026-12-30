# A 3-adic limit and the exact first varying trit of the incoming Collatz density

**PROPOSED, written proof using only the finite table.** These are the
same rational numbers as the real finite incoming densities in
[PR 264, Trit](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Trit.md)
and [PR 266, Representatives](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-escape/Representatives.md).
The topology on **values** here is 3-adic, even though the definition
uses ordinary real probabilities. No analytic estimates about the
real values are used. Compare the cyclic transfer and lift sums of
[PR 264, Period](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Period.md).
The distinction between ordinary starts and residue addresses matters
when interpreting the result.

## 1. The theorem

For independent positive gaps $G_i$ of probabilities $2^{-g}$ put
$$
 S_i=G_1+\cdots+G_i,\qquad
 Z_n=\sum_{i=1}^n 3^{i-1}2^{-S_i},\qquad
 h_n(y)=3^n\Pr\{Z_n\equiv y\pmod{3^n}\},\qquad h_0=1 .
$$
Powers of two are inverted modulo the indicated power of three. The
ordinary map is $T(2a)=a$, $T(2a+1)=3a+2$. The inverse odd gap
reads $x=(2^g y-1)/3$, so these residues concern genuine legal
predecessors whenever y is a positive integer. The tables are defined
for every $y\in\mathbb Z_3$. They are finite rational tables, as one
can sum the geometric gap tails over residue classes or use (2) below.

**Uniform congruence.** For $n\ge2$,
$$
            d_n(y)=3^{2-n}\big(h_n(y)-h_{n-1}(y)\big)
                         \quad\text{lies in }\mathbb Z_3.
$$
Write $D_n=d_n\bmod3$. The following gives its exact value in
$\mathbb F_3$. Set
$$
 V_i(y)=\mathbf1_{3^{i+1}\mid y+1}-
                  \mathbf1_{3^{i+1}\mid 2y+1}.
$$
Then
$$
 \boxed{\displaystyle D_n(y)=(-1)^n
           \left(\sum_{i=0}^{n-3}V_i(y)-V_{n-2}(y)\right).}       \tag{1}
$$
An empty sum is zero. Thus the norm bound is sharp at **each** depth.
The right side factors through $3^{n-1}$. The highest trit of that
factor only matters above the two residues $-1,-1/2$ one level lower.

**Consequences.** In the 3-adic norm the tables converge uniformly
to a 1-Lipschitz function $H:\mathbb Z_3\to\mathbb Z_3$.
It vanishes on multiples of 3 and is congruent to $-y$ modulo 3
on units. It solves the exact incoming recursion in §2 with both
depths replaced by H. This H denotes the 3-adic limit only, not the
real barrier function of earlier papers.

Define $s(y)=v_3(y+1)$ on $y\equiv2\pmod3$ and
$s(y)=v_3(2y+1)$ on $y\equiv1\pmod3$. At every unit with $s(y)$
finite and not divisible by 3, H fails to possess a 3-adic derivative.
These points have conditional Haar mass $12/13$ among units. The
failure also applies to $H(y)/y$. In particular, it occurs at actual
positive integers, for example 1 and 2. This obstructs a direct
locally analytic interpretation on all unit discs.

## 2. Normalized differences

Writing $Jf(y)=\mathbf1_{2y\equiv1\bmod3}f((2y-1)/3)$,
with the argument used only on that class, the first gap split gives
$$
                 2h_n(y)-h_n(2y)=3Jh_{n-1}(y).                     \tag{2}
$$
Dropping the last trit gives
$\sum_{b=0}^2 h_n(y+b3^{n-1})=3h_{n-1}(y)$.
Consequently $d_n$ has period $3^n$, vanishes on nonunits, and
has sum zero on the three lifts of each class modulo $3^{n-1}$.
For $n\ge2$,
$$
                  2d_{n+1}(y)-d_{n+1}(2y)=Jd_n(y).                \tag{3}
$$
We have $h_1(0,1,2)=(0,1,2)$ in table notation and the values of
$7d_2$ on $0,\ldots,8$ are
$$
                      (0,1,2,0,4,-10,0,-5,8)
$$
by (2). In particular $D_2(y)=y\bmod3=-V_0(y)$.

We use repeatedly $v_3(4^k-1)=1+v_3(k)$ for positive k, by cubing
and the geometric sum. The same formula holds with $-2$ in place
of 4. Put $\phi_j=(4^j-1)/3$. Thus $j\mapsto\phi_j$ permutes the
classes modulo every power of 3 and $\phi_j\equiv j\pmod3$.
Every unit modulo $3^N$ is uniquely $c4^r$, $c=1,2$, with r taken
modulo $3^{N-1}$.

For $n\ge2$ set $a_n(r)=d_n(4^r)$ for nonnegative r.
Then $d_n(2\cdot4^r)=2a_n(r)$, by (2) or the base table. Hence
$$
                   a_{n+1}(j)=4a_{n+1}(j-1)-d_n(\phi_j).         \tag{4}
$$
We prove by induction that $d_n$ is integral and $D_n$ has period
$B=3^{n-1}$. Suppose these properties at n. Define
$$
 L=\sum_{j=1}^B4^{B-j}d_n(\phi_j),\qquad
 L'=\sum_{j=1}^B4^{B-j}d_n(\phi_{j+B}).
$$
Both are zero modulo 3. Indeed the sum of $D_n$ over one reduced
period is zero because the values at $4^r$ and $2\cdot4^r$ cancel
in $\mathbb F_3$. The three values $4^0,4^B,4^{2B}$ represent the
three lifts of 1 modulo $3^n$ to depth $n+1$. By (4) their zero
lift sum gives
$$
   (1+4^B+4^{2B})a_{n+1}(0)=(1+4^B)L+L'.                          \tag{5}
$$
The factor on the left has valuation one and divided by 3 is 1
modulo 3. This proves integrality at 0 in the exponent variable and
then everywhere by (4). Advancing B steps in (4) preserves the
leading trit by the same reduced-period sum. This proves the induction
and in particular the uniform convergence of the $h_n$.

## 3. Two fixed centers of the leading trit

Modulo 3 equation (3) becomes
$D_{n+1}(y)+D_{n+1}(2y)=-JD_n(y)$. Direct substitution gives
$V_{i+1}(y)+V_{i+1}(2y)=JV_i(y)$. The homogeneous solutions on
unit residues are multiples of $V_0$ by transitivity of multiplication
by two. It follows by induction that
$$
 D_n=\sum_{i=0}^{n-2}(-1)^i C_{n-i} V_i,\qquad C_2=-1.           \tag{6}
$$
Here the $C_j$ are a priori unspecified elements of $\mathbb F_3$.
Put $m=n-2$, $A=3^m$, so $B=3A$, and $g_n(r)=D_n(4^r)$.
Since $v_3(2\cdot4^r+1)=1+v_3(2r+1)$,
$$
 g_n(r)=\sum_{l=0}^m b_l\mathbf1_{3^l\mid2r+1},\qquad
 b_l=-(-1)^l C_{n-l},\quad b_0=g_n(0),\quad b_m=(-1)^n .        \tag{7}
$$
In particular $\sum_{0\le r<A}g_n(r)=b_m$ as a field element,
since only the last class has cardinality prime to 3. This already
proves sharpness. It remains to determine $b_0$.

## 4. The next trit and a finite carry calculation

Define in $\mathbb F_3$
$$
 E_n(y)=\frac{d_n(y+B)-d_n(y)}3\bmod3,\qquad
 e_n(r)=\frac{a_n(r+A)-a_n(r)}3\bmod3 .
$$
These are defined by §2. The lift sum gives
$E_n(y+B)=E_n(y)-D_n(y)$, and likewise
$e_n(r+A)=e_n(r)-g_n(r)$. Since
$4^A\equiv1+B\pmod{3B}$, we have
$$
 E_n(4^r)=e_n(r),\qquad
 E_n(2\cdot4^r)=e_n(r)+g_n(r).                                  \tag{8}
$$
For the latter formula, advancing the address by B subtracts A
from the exponent, and the value has the extra factor 2.
The binomial congruence used here holds by induction from $4=1+3$.

By (5), $g_{n+1}(0)=(L'-L)/3\bmod3$. Indeed $2+4^B$ and L
are both divisible by 3. Also
$\phi_{j+B}-\phi_j\equiv B\pmod{3B}$. Subtracting the two sums,
and separately differencing the recursion (4) over B steps in j,
gives
$$
 \begin{aligned}
 g_{n+1}(0)&=\sum_{j=1}^{B}E_n(\phi_j),\\
 e_{n+1}(j)&=e_{n+1}(j-1)-E_n(\phi_j),\\
 \sum_{r=0}^{B-1} e_{n+1}(r)&=\sum_{j=1}^B j E_n(\phi_j).
 \end{aligned}                                                   \tag{9}
$$
The last equality uses $3\mid B$.

For $0\le r<A$, $c=1,2$, define $j_c(r)\in[1,3A]$ by
$4^{j_c(r)}\equiv1+3c4^r\pmod{9A}$.
The next trit $k_c(r)\in\mathbb F_3$ is defined by
$$
                4^{j_c(r)+3A k_c(r)}\equiv1+3c4^r\pmod{27A}.
$$
Then $j_c(r)\equiv c\pmod3$ and
$$
   \phi_{j_c(r)}\equiv c4^{r+A h_c(r)}\pmod{9A},
          \qquad h_c(r)=-c^{-1}k_c(r).
$$
Indeed increasing r by A increases the exponent on the left of the
defining congruence by $3Ac$ modulo $9A$, by the same binomial
congruence. Applying (8), the two summands corresponding to a fixed
r in (9) are $e_n(r)+k_1(r)g_n(r)$ and
$e_n(r)+(1-k_2(r))g_n(r)$. The remaining j divisible by three
contribute zero. Hence, with $U_n=\sum_{0\le r<A}e_n(r)$,
$$
 \begin{aligned}
 g_{n+1}(0)&=2U_n+\sum_{r<A}(1+k_1(r)-k_2(r))g_n(r),\\
 U_{n+1}&=\sum_{r<A}(-1+k_1(r)+k_2(r))g_n(r).                    \tag{10}
 \end{aligned}
$$

**Carry sums.** For $0\le l\le m$ sum the pair $(k_1,k_2)$ over
$0\le r<A$ with $3^l\mid2r+1$. The result is
$$
 \begin{array}{c|c}
 l=m &(0,-1)\\
 l=0<m &(1,-1)\\
 0<l<m &(0,0).
 \end{array}                                                     \tag{11}
$$
To prove the singleton case set $u=(-2)^A$. Then $4^r=-u/2$
at $r=(A-1)/2$. The two target exponents modulo $9A$ can be taken
as $(3A-1)/2$ and $(3A+1)/2-3A$. Indeed
$$
 1-3u/2\equiv -u^3/2,\qquad 1-3u\equiv -2u^{-3}\pmod{27A}.
$$
For the first congruence use $(u-1)^2(u+2)\equiv0$.
For the second expand $(1-3u)u^3+2$ about $u=1$, using
$3A\mid u-1$. This gives $(0,-1)$ as claimed. At $m=1,l=0$
the lifted exponents for $r=0,1,2$ are $(1,4,16)$ and $(8,23,2)$
respectively, checked by powering modulo 81, giving $(1,-1)$.

Now let $m\ge2$ and $l<m$. Group the desired r into triples
$r,r+A/3,r+2A/3$ starting with $0\le r<A/3$. The three reduced
$j_c$ form the lifts of their common value $j_0$ modulo A, so their
sum is $3j_0+3A$. The three **lifted** exponents sum modulo $9A$
to three times the middle lifted exponent. To see this, put
$u=4^{A/3}$ and $X=3c4^{r+A/3}$. The product of the three right
sides of the lifted congruences is
$$
   (1+X)^3+(1+X)X (u-1)^2/u \equiv (1+X)^3\pmod{27A}
$$
since $v_3(u-1)=m$ and $1+2m\ge m+3$.
The middle exponent modulo $3A$ equals the lower-level exponent
$j_0+A k_c^{\rm old}(r)$ plus $Ac$.
Subtract the reduced sum and divide by $3A$. The new carry sum
on this triple is $k_c^{\rm old}(r)+c-1$.
There are $3^{m-1-l}$ such triples. Induction gives (11).

## 5. Finishing the formula and its regularity consequence

For $n\ge3$, (7) and (11) give
$$
 \sum_{r<A}(k_1-k_2)g_n=b_m-b_0,\qquad
 \sum_{r<A}(k_1+k_2)g_n=-b_m .
$$
The latter identity holds also for $n=2$. The base table gives
$g_2(0)=1$, $U_2=1$, so (10) gives $g_3(0)=1$.
For every $n\ge2$, $U_{n+1}=-2b_m=(-1)^n$.
Substitution in (10) now gives $g_{n+1}(0)=-g_n(0)$ for $n\ge3$.
Hence $C_n=(-1)^n$ for $n\ge3$, proving (1).

If $y'\equiv y\pmod{3^k}$ for $k\ge1$, their $h_k$ values agree.
The next increment agrees modulo $3^k$ by the reduced period of
$D_{k+1}$. All later increments vanish modulo $3^k$. This proves
the Lipschitz bound and the assertion modulo three follows from
$h_2$. Passing to the uniform limit in (2) gives the recursion.

Finally, fix a unit y distinct from the two exceptional centers.
In the second finite difference of H at step $3^k$, divided by
$3^k$ and reduced modulo three, only $d_{k+1}$ and $d_{k+2}$
can contribute. For all sufficiently large k the second has
constant leading trit across the three points by (1), since
$s(y)<k$. In the first, the three lifts sum to zero exactly.
Therefore
$$
  \frac{H(y+2\cdot3^k)-2H(y+3^k)+H(y)}{3^k}
                      \equiv -D_{k+1}(y)\pmod3 .
$$
By (1) the right side is nonzero for all sufficiently large k
when $3\nmid s(y)$. This precludes differentiability. The
conditional distribution of $s(y)$ on units is
$\Pr(s=j)=2\cdot3^{-j}$ for $j\ge1$, giving the asserted mass.
Division by the unit coordinate preserves differentiability in
both directions.

[The finite check](ternary_check.py) works with the exact recursive
tables modulo high powers of three. The general result above uses no
computation beyond the small base cases displayed. Neither 3-adic
convergence nor lack of differentiability imposes a real bound on
$h_n(y)/y$. In particular we have not justified replacing the ordinary
incoming mass by the 3-adic limit in the escape test.
