# Two finite sums on the central binomial layer

**Proposed written criterion.** The following uses only positive
integer arithmetic on subsets of size n of a set of size $2n$.
The two tests separate extra cycles from unbounded orbits, even
if both kinds of exceptions coexist.

For $n\ge 2$ put
$$
       h=\lfloor\sqrt n\rfloor,\quad a=\lfloor\sqrt h\rfloor,
       \qquad R=4^n/3^n .
$$
For each $0\le i_1<\cdots<i_n<2n$ form
$$
    B_j=2^{i_j}3^{n-j},\qquad B=\sum_{j=1}^n B_j,\qquad
    x=(-B(3^n)^{-1})\bmod 4^n,\qquad y=(3^n x+B)/4^n .           \tag{1}
$$
Use the least nonnegative residue. Discard $y\le2$.
Define two nonnegative rational numbers
$$
 \boxed{\displaystyle
 C_n=\sum_{R3^{-h}\le x\le R3^{-a}}\frac1x,\qquad
 E_n=\sum_{R<x\le R3^h}\frac{\max_j B_j}{x(3^n x+B)}.}           \tag{2}
$$

| Behavior being tested | Absent | Present |
|---|---|---|
| A positive cycle other than the standard one | $C_n=0$ eventually | $\liminf C_n>0$ |
| An unbounded positive trajectory | $E_n\to0$ | $\liminf E_n>0$ |

Both sequences are bounded. In particular **a common subsequence
on which their sum tends to zero would settle Collatz**. So would
separate such subsequences. An unbounded trajectory need not have
any specified growth rate. The weights in $E_n$ use the largest
single term, which matters because small terms could accumulate
over many laps of a large cycle. The results do not give either
required subsequence unconditionally.

## 1. Arithmetic interpretation

Use $T(2v)=v,\ T(2v+1)=3v+2$, and $Q_t(x)$ for the number
of odd departures among the first t. The positions in (1) are
exactly the odd departures of x. In fact, for a proposed word
of length t with q ones, the equation
$$
        2^t y=3^q x+\sum_{j=1}^q2^{i_j}3^{q-j}                   \tag{3}
$$
forces the first bit by reduction modulo two. Remove it and
divide by two to obtain the equation for the remaining word
starting at $Tx$. Conversely the true word gives (3).
Thus x is positive, all x in (1) are distinct, and for large n
since $R3^h<4^n$ we see **every** start in either range with
$Q_{2n}(x)=n$ and $T^{2n}x\ge3$.

For $t=2n$, at an odd departure $u=T^{i_j}x$ we have
$$
   \frac{B_j}{4^n y}
     =\frac{3^{n-j}}{2^{2n-i_j}y}
     =\frac1{(3u+1)W_{\rm after}},\qquad
   W_{\rm after}=\prod_{\substack{i_j<k<2n\\T^kx\ {\rm odd}}}
                 \left(1+\frac1{3T^k x}\right).                    \tag{4}
$$
The telescoping identity here also gives
$R y/x=\prod_{k\ {\rm odd\ departure}}(1+1/(3T^kx))$.
On a path of distinct states this product is bounded by an
absolute $C_0$ by
[PR 230, DENSITY (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/DENSITY.md),
by summing the reciprocal packing bound in octaves.

## 2. A uniform bound on the entire layer in this range

We claim for any prescribed count q, uniformly in q,
$$
      \sum_{\substack{R3^{-h}\le x\le R3^h\\ Q_{2n}(x)=q}}
                  \frac1x\ll 1 .                                  \tag{5}
$$
Put $A=\lfloor R3^{-h}\rfloor$, $s=\lfloor n/4\rfloor$,
so $2^s=o(A)$. Integrate over $A\le z<3A$ against $dz/z$.
At each z take the arms $x_k=\lfloor3^k z\rfloor$ for
$0\le k\le 2h+1$. They cover all the required integer cells,
since the corresponding real intervals tile $[A,3^{2h+2}A)$.
Each x receives mass $\log(1+1/x)\ge1/(2x)$.

Fix the fractional part $\beta$ of z. The arms are
$3^k\lfloor z\rfloor+\lfloor3^k\beta\rfloor$.
Call two arms joined at s if their states agree and their
effective counts $k+Q_s(x_k)$ agree. This condition only uses
the lowest s bits of $\lfloor z\rfloor$, by the affine lift
formula. For each adjacent pair the chance of not joining is
$O(1/\sqrt s)$ under uniform low bits, by
[PR 222, mixed families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
The grade gap is one, there are two arms, and both centered
offsets are bounded by one, independently of k. The same
upper bound holds up to a constant for the integral since
each residue occurs at most $2A/2^s+1$ times and $1/z\le1/A$.

A joined class contains **at most one** arm with final
ordinary count q. Its final effective counts are equal and the
initial grades k are distinct. Thus the number with prescribed
count is bounded by one plus the number of adjacent failures.
Integrate and use $h=O(\sqrt s)$ to get (5). This is why taking
one central layer at a single date still allows bounded mass
over a logarithmic width of order $\sqrt n$.

## 3. If a type of exception is absent

Without extra cycles any segment ending at $y\ge3$ is simple.
Then $x\ge R y/C_0$ excludes the entire first range for large n.

Without unbounded trajectories every fixed positive b has a
finite forward orbit. Fix $L>0$. In the second range,
any odd departure $b\le L$ must be within a bounded number of steps of the end. Indeed
let i be the remaining duration including that departure.
By the product identity before b and $Q_{2n}=n$,
$$
              x/R\le b\,3^{Q_i(b)}2^{-i}
                      =T^i b/W_i(b) ,                             \tag{6}
$$
where $W_i$ is the product through i departures including
even steps with factor one. For each such b the right side
tends to zero, since the endpoint is bounded and the product
grows on repeated laps. This bounds i by a constant depending
on L. For bounded i the endpoint is also bounded. To see the
vanishing contribution we use the fixed first-visit bound below.

Use the following input from
[PR 233, GRADES (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/GRADES.md),
including its marked mixing estimate and external positive
predecessor theorem. For a fixed odd b prime to three, take
the population with **first** visit to b at step r with j
odd departures. For $|j-r/2|\le 2\sqrt r$ and $r\to\infty$,
put $H=b\,2^r3^{-j}$. Then
$$
      H/C_0\le x\le H,\qquad
      \#\{\text{such starts}\}\asymp_b H/\sqrt r,\qquad
      \sum_{\text{such starts}}1/x\asymp_b 1/\sqrt r .             \tag{7}
$$
The last estimate follows from the first two. The first also
follows directly from simplicity up to that visit. For the
second use the cited binomial formula and Stirling's estimate.

Take the **first** visit to b in (6), so $r=2n-i$ and
$j=n-Q_i(b)$. The possible bounded i give total reciprocal
mass $O_L(n^{-1/2})$ by (7). A b divisible by three has only
dyadic predecessors, incompatible with this j for large n.
All other starts, having no odd departure at most L, contribute
$O(1/L)$ by (4)–(5). Letting L increase proves $E_n\to0$.
This direction permits infinitely many distinct cycles.

## 4. A single exceptional orbit suffices for a positive gap

Choose an odd b prime to three on the exceptional orbit,
in the cycle itself for the first test. Such a site occurs
after taking an odd step and stripping powers of two.
For **every** integer $h/4\le i\le h/2$ apply (7) with
$$
     r=2n-i,\qquad j=n-Q_i(b),\qquad
     H=R\,b3^{Q_i(b)}2^{-i}=R\,T^i b/W_i(b).
$$
The central restriction holds since $|j-r/2|\le i/2$.
All these populations are disjoint by the first-visit
requirement, including for a periodic b. All have final
odd count n and endpoint $T^i b\ge3$. Uniformly they lie in
$[R3^{-h},R3^h]$ for large n, by
$$
            b\,2^{-i}/C_0 \ \le\ x/R \ \le\ b(3/2)^i .
$$
Each supplies reciprocal mass $\gg_b 1/\sqrt n$.

* On a nonstandard cycle $T^i b/W_i(b)$ decreases at least
  exponentially up to a fixed prefactor since each lap
  multiplies W by a fixed factor greater than one. Thus
  $x/R\le3^{-a}$ uniformly for large n. This yields
  $\liminf C_n>0$.
* On an unbounded trajectory there are no repeats and
  $T^i b\to\infty$, while $W_i(b)\le C_0$. Thus
  $x/R\ge T^i b/C_0^2>1$ eventually throughout this range.
  The single departure at the first visit to b supplies in
  (4) a fraction at least $1/((3b+1)C_0)$. This yields
  $\liminf E_n>0$.

The argument needs no effective onset for (7). It gives no
uniform positive gap over unknown choices of b. The independent
arithmetic question is whether the residues in (1) can sustain
either of these two concentrations at **every** large n.

## 5. Finite replay

[Balanced.lean](Balanced.lean) proves decoding in both directions
for arbitrary bit words, the count formula, the cross-multiplied
monomial identity and upper bound, the injection inside one joined
class, and disjointness at different suffix lengths. The distribution
estimates, external inputs, sums and limiting deductions are written
arguments. Replay with Mathlib and the current directory on LEAN_PATH.

~~~sh
(cd translates && lean -DwarningAsError=true -o ../spectrum/Translate.olean Translate.lean)
(cd spectrum && lean -DwarningAsError=true Balanced.lean && python -OB check_balanced.py)
~~~

[The script](check_balanced.py) independently compares the modular
formula and direct iteration, including the peak in (4) for each
retained entry. It checked every central word at $2\le n\le11$
(956,382 words altogether). This is a test of the identities
only.
