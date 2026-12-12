# A Poisson equation on successive ternary grids

**PROPOSED written results, with input boundaries below.** We classify
a family of signed arrays and give a one-sided test for positive integer
escape. The arrays are indexed on complete grids. No individual
trajectory or prescribed subset of starting points enters the test.
There is also a finite obstruction to local feasibility, from a
specific positive integer whose trajectory must continue to grow in
corrected height. No uniform obstruction is proved.

Take $L=3^k$ at level $k\ge0$. Always represent residues by
$a\in\{1,\ldots,L\}$. Define two successors by
$$
             b=[(a+1)/2]_L,\qquad c=[3a/2]_{3L},
 \qquad (P R)_k(a)=\tfrac12 R_k(b)+\tfrac12 R_{k+1}(c).
$$
Brackets mean inversion of two in the odd modulus and then the
specified representative. Write $\nu=\log 2-(\log 3)/2$.

## 1. Statements

The positive shortcut map is $T(2x)=x,\ T(2x+1)=3x+2$.
An escape is a positive orbit tending to infinity, equivalently one
without repetitions. A component groups starts whose trajectories meet,
allowing different meeting times. Write $\mathscr E$ for the set of
escaping components. With $Q_t(x)$ the number of odd departures before
date $t$, put
$$
 U(x)=\prod_{i\ge0:\ T^i x\ {\rm odd}}
            \frac{3T^i x}{3T^i x+1}.
$$
On escapes $U$ has an absolute positive lower bound, by simple-segment
reciprocal packing as recalled in [STRIP](STRIP.md). It vanishes on
all other positive inputs.

**Signed classification.** Consider all real arrays with
$$
 \begin{split}
 R_0(1)&=0,\qquad PR-R=\lambda \quad\text{for some constant }\lambda,\\
 3R_k(a)&=R_{k+1}(a)+R_{k+1}(a+L)+R_{k+1}(a+2L),\\
 |R_k(a)|&\le C(L/a+k)
 \end{split}                                                       \tag{1}
$$
for some $C<\infty$. These form a linear space in bijection with
$\ell^\infty(\mathscr E;\mathbb R)$. In particular the dimension is
zero exactly in the absence of escape. For the weight $w$ on
components, set $f(1)=0$ and
$$
 f(x+1)=
   \begin{cases}
      w(C)U(x)/x,& x\in C\in\mathscr E,\\
      0,&\text{otherwise}.
   \end{cases}
$$
The exact transforms are
$$
 \begin{split}
 R_k(a)&=\lim_{X\to\infty}\sum_{1\le n\le X}
           \big(L1_{n\equiv a\bmod L}-1\big) f(n),\\
 f(a)&=\lim_{k\to\infty} 3^{-k} R_k(a),\\
 \sum_{n\le X}f(n)&=A\log X+O(1),\qquad \lambda=\nu A .
 \end{split}                                                       \tag{2}
$$
The discrepancy is summed in ordinary increasing order. Uniformly
over the entire level,
$$
              R_k(a)=L f(a)-A\log L+o(k).                         \tag{3}
$$
For every nonzero nonnegative $w$ one has $A>0$.

**One-sided test.** An escape exists if and only if, for some $C>0$,
there are real arrays with
$$
       R_0(1)=0,\qquad PR-R\ge1,\qquad R_k(a)\le C\,L/a.          \tag{4}
$$
There is no lower bound or trit consistency requirement in (4).
The implication **from** (4) uses elementary integer arithmetic only.
For the other direction take a single escaping component in (2).
Then (3) gives the upper bound in (4) after scaling to drift one.

**Inputs.** We use the following proposed written results, with the
analytic and arithmetic inputs specified in those sources.

* For construction of (1) and (2) we use the pure ternary case of
  [PR225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
* For uniqueness we use [MARKED](../section/MARKED.md) with a fixed
  number of extra trits. The short extension is explained in §5.
  Positivity of $A$ uses [STRICT](../section/STRICT.md), in turn
  using MARKED.
* The improvement from an $O(k)$ error to (3) uses the smooth
  progression comparison and precritical estimates of
  [PR230, PAIR](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/PAIR.md),
  hence its named inputs including a rational $S$-adic Subspace
  Theorem.

## 2. Reading a witness from the inequalities

For odd $a$, the first successor is $(a+1)/2$ and the other one
is $(3a+3L)/2>3L/2$. For even $a$, the second successor is
$3a/2$ and the other one is $(a+1+L)/2>L/2$. Thus the successor
whose formula needs **no added period** is always
$T(a-1)+1$, extending $T$ by $T0=0$. Its level increases by one
exactly at an odd departure of $a-1$. The remaining successor has
value at most $2C$ under (4).

From level zero take a larger-valued successor at each step to get
$R_k(a)>2C$ within $m=\lfloor 2C\rfloor+1$ steps, with $k\le m$.
This cannot be $a=1$, since then the first successor is the same
node and (4) would require the other value to exceed $2C$.
Set $x=a-1>0$. Now take the successor with no added period
at every step. Its excess above $2C$ is at least twice the former
excess plus two. Hence
$$
    2^t(R_k(a)-2C)
      \le R_{k+Q_t(x)}(T^t x+1)
      \le C\,\frac{3^{k+Q_t(x)}}{T^t x+1}.                        \tag{5}
$$
In particular $3^{Q_t(x)}2^{-t}$ stays above a positive constant.
This is impossible on an eventually periodic positive orbit. Each
period has a positive affine intercept because it contains an odd
departure, so its multiplier must be strictly below one.

For a finite version, impose (4) at levels $0,\ldots,N$, with
the drift requirement only at levels below $N$. For $N>m$ the
same construction gives a witness $1\le x<3^m$ and (5) through
$t=N-m$, with initial excess at least $m-2C>0$. Thus feasibility
to arbitrarily large finite depths at one fixed $C$ already forces
escape, by taking a repeating choice of x along those depths.
At any fixed rational $C$ and depth this is an ordinary rational
linear feasibility problem.

## 3. Building the array from pointwise equations

The shifted sequence $f$ obeys
$$
       2f(2n-1)=f(n),\qquad 2f(2n)=3f(3n),\qquad f(n)=O(1/n).
                                                                    \tag{6}
$$
Indeed $U(x)/x$ is multiplied by $3^{x\bmod2}/2$ when expressed
in terms of $U(Tx)/(Tx)$. Conversely any real solution of (6)
has $f(1)=0$, vanishes on eventually periodic positive starts
after unshifting, and has the stated form. On escapes
$x f(x+1)/U(x)$ is constant on each component and is bounded by
the simple-segment estimate.

Write $S(X)=\sum_{1\le n\le X} f(n)$ and let $D_k(a;X)$ denote the
first sum in (2) before passing to the limit. For each $B>0$
there is $\eta_B>0$ such that, uniformly in $L\le Y^{\eta_B}$
and every subinterval $I$ of $[Y,2Y)$,
$$
       \left|\sum_{n\in I}
          (L1_{n\equiv a\bmod L}-1)f(n)\right|
                       \ll_B(1+\log Y)^{-B}.                       \tag{7}
$$
Here and below constants scale by $\sup n|f(n)|$ where relevant.

To see this set $x=n-1$ and $h(x)=x f(x+1)$. At date $t$ write
$y=T^t x=3^{Q_t}2^{-t}x+\beta_t$, where
$0\le\beta_t\le (3/2)^t-1$. Then
$$
              h(x)=(1-\beta_t/y)h(y).                             \tag{8}
$$
Partition the octave into $\lceil(1+\log Y)^{B+2}\rceil$
near-equal blocks of length $H\asymp Y/(1+\log Y)^{B+2}$.
At $t=\lfloor(\log_2 H)/4\rfloor$, the relative error in replacing
the multiplier in (8) by one is controlled in absolute value by
$3^t/(Y-1)$. Apply PR225 on each whole block to $h(y)$, taking
$\eta_B$ sufficiently small. Normalizing the class by $L/H$
instead of its actual count costs $O(L/H)$ in the block mean.
Freeze $1/x$ on each block and bound either clipped block trivially.
This gives (7).

Summing (7) on octaves proves existence of $R_k(a)$, with grouped
tails $O_B((1+\log Y)^{1-B})$ for $B>1$ in the same range. Up to
$Y=L^{1/\eta_B}$, the ordinary sum is $O(1+\log L)$. The class
sum after removing $L f(a)$ is also $O(1+\log L)$ by the harmonic
series. Thus $R_k(a)=L f(a)+O(1+k)$. Root normalization and trit
consistency are immediate.

Splitting the class into odd and even integers and using (6) gives
$$
 D_k(a;X)=\tfrac12 D_k(b;X/2)+\tfrac12 D_{k+1}(c;3X/2)
           +\tfrac12 S(X/2)+\tfrac12 S(3X/2)-S(X)+O(L/X).
$$
For the even part, $2n\equiv a\bmod L$ becomes
$3n\equiv c\bmod 3L$. For the odd part the exact cutoff
$(X+1)/2$ was replaced by $X/2$. At the root $D_0=0$, hence
$$
        S(X)-\tfrac12 S(X/2)-\tfrac12 S(3X/2)
            =R_1(3)/2+O((1+\log X)^{-2})
$$
for $X\ge2$, using (7) at level one. This yields the constant
drift $\lambda=R_1(3)/2$ in every cell. Integrate this last
display with $X=e^s$ from $\log 2$ to $t$. The left side is
$\nu S(e^t)+O(1)$ by the bounded change of $S$ over fixed ratios.
The right side is $\lambda t+O(1)$. This proves (2).

If $f\ge0$ is nonzero then $A\ge0$. In case $A=0$ the whole sum
of $f$ is finite. Choose an escaping positive odd y prime to three
with $f(y+1)>0$, by taking a further odd arrival in the same
component if needed. At each odd depth j, every legal inverse
word at y gives an ordinary positive odd x, with
$f(x+1)=3^j2^{-t}f(y+1)$ for its total time t. The x are distinct
over words and depths because y never returns to itself. Restrict
to the strict words of STRICT. Their weight sum is bounded below
for all large j at this unit y. This contradicts finiteness.

## 4. Uniform refinement on the upper rows

To prove (3), fix $0<\epsilon<1$ and a large constant $D$.
For
$$
               L e^{\epsilon k}\le Y\le L e^{D k}
$$
the left side of (7) is $o(1)$, uniformly over all such octaves
and subintervals. Here only a qualitative limit is claimed.

In fact partition an octave into a fixed large number M of blocks,
each of length $L V$ with $V=\lfloor Y/(ML)\rfloor$, leaving at
most $O(ML)$ terms. For a whole block take $x=n-1$. Apply PAIR to
the one chosen residue and the full block. Along any sequence
pass to a subsequence with $\log L/\log V\to A_0<\infty$.
Take $j=\lfloor(A_0+1/4)(\log V)/\nu\rfloor$. The late comparison
applies with a fixed positive margin, while the estimates at this
precritical time used in PAIR also give, on each population,
$$
         3^{Q_j}2^{-j}x\ge V^{3/4+o_{\Pr}(1)},
         \qquad \beta_j\le(\log V)^{O(1)}
                  \quad\text{with probability tending to one}.
$$
Indeed $x\asymp_M LV$ and $Q_j=j/2+O_{\Pr}(\sqrt{\log V})$.
Thus (8) and the comparison of the pair laws give $o(1)$
difference of the normalized means of h. Freezing $1/x$ and
allowing clipped blocks costs $O(1/M)$ in total. Let M grow.
The argument is uniform by the subsequence criterion.

Summing over this middle range costs $o(k)$ for fixed $\epsilon,D$.
Take D large enough to use (7) with $B=3$ in the remaining tail.
Between $L$ and $L e^{\epsilon k}$ the two unsigned sums are
$O(1+\epsilon k)$. Through $L$ the exact discrepancy is
$L f(a)-S(L)$. Letting $\epsilon$ decrease to zero gives (3).

## 5. Every array is recovered

Given (1), trit consistency implies
$$
  \frac{R_k(a)}{L}-\frac{R_{k+1}(a)}{3L}
      =\frac{R_{k+1}(a+L)+R_{k+1}(a+2L)}{3L}
      =O((1+k)/L).
$$
Thus the atom limits in (2) exist, satisfy $|f(a)|\le C/a$, and
give $R_k(a)=L f(a)+O(1+k)$ uniformly. Divide the drift equation
by $L$ at fixed a and let k tend to infinity. The successor
needing an added period has size $O(1+k)$ by (1). We get exactly
(6). Subtract the constructed array of §3. It remains to show
that a trit-consistent array Z with $Z_0(1)=0$,
$PZ-Z=\delta$ constant and $\max_a|Z_k(a)|\ll1+k$ vanishes.

Run independent fair choices at P until N choices of the second
branch have occurred. The mean stopping time is $2N$. Up to this
time the level is at most $k+N$, so stopping first at a finite
cap and then letting the cap grow gives
$$
             \mathbb E_{k,a} Z_{k+N}(Y)=Z_k(a)+2N\delta.            \tag{9}
$$
Let $G_1,\ldots,G_N$ be the independent geometric waiting times
between successive second choices, including the initial wait,
and $s=\sum_i G_i$. In the shifted coordinate,
$$
     Y\equiv 1+3^N2^{-s}(a-1)
                   +\tfrac12+\tfrac32 Z^*_{N-1}
                           \pmod{3^{N+k}},
\qquad
 Z^*_{N-1}=\sum_{j=1}^{N-1}3^{j-1}2^{-(G_N+\cdots+G_{N-j+1})}.
$$
Indeed after unshifting the two maps are $v/2,(3v+1)/2$,
and the final step is the second one.

For each **fixed** k the law of $Z^*_{N-1}$ modulo $3^{N-1+k}$,
retaining s, may be replaced by the uniform lift of its first
$N-1$ trits with error $O_{k,B}(N^{-B})$ in total variation, for
every fixed B. This is the fixed-extra-trit version of MARKED
§§2–3. In its primitive-character estimate at conductor h, the
number of available gaps can be $h-k,\ldots,h$ by omitting the
last at most k contributions. At most k pairs in the white-point
bound are lost, a fixed multiplicative constant. In the Plancherel
step the same deficit at most k remains after removing the stopped
prefix, and the remaining conductor is still at least $.1h$.
Telescope the last k levels. The independent $G_1$ can be restored
to the sum of gaps without increasing the error.

Consequently Y can be replaced at the same cost by a uniform
lift of its residue through N trits. This residue has exactly
the law of the terminal point from the root. By trit consistency
the expectation on the lift equals the expectation of $Z_N$
from the root. Since the cost against $Z_{k+N}$ is $o(1)$,
subtracting the root version of (9) gives $Z_k(a)=0$.
The drift also vanishes. This proves the classification.

The unresolved step in (4) is to rule out feasibility for all
fixed C. The root drift alone does not give the required upper
bound, and the counting argument in §2 only converts it to an
ordinary growth witness when that bound already holds.

## 6. Finite verification in Lean

[TritPoisson.lean](TritPoisson.lean) uses $x=a-1$ on each grid
and writes the two successors as ordinary shortcuts from $x$ and
$x+3^k$, whose parities are opposite. It checks the one-sided
implication by a stronger finite estimate. For any integer
$m>2C$ and feasibility to depth $m+t+1$ one has a positive
$x<3^m$ with
$$
   1+\sum_{\substack{0\le i<t\\ T^i x\ {\rm odd}}}\frac1{3T^i x}
          \le \frac{C\,3^m}{m-2C}.
$$
In fact at a node of excess above $2C$, the positive quantity
$(R_k(x+1)-2C)x/3^k$ is bounded by C. Along the successor with
no added period it grows by a factor at least $1+1/(3x)$ at odd
departures, and at least one otherwise. Multiply these bounds
and drop higher cross terms. The file also proves that arbitrarily
deep finite feasibility at fixed C implies an escaping x below
$3^m$, using eventual exit from every bounded interval as the
definition. Run `lean -DwarningAsError=true TritPoisson.lean`.
No reverse implication or analytic input is used in that file.
