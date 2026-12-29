# Prescribing the residue and both ordinary clocks

**Explore · PROPOSED.** This strengthens the ordinary placement
argument of [Residues](../exceptions/Residues.md). It uses the same
finite graph. Two equal-cost options give a controllable translation
modulo the part prime to six. Independent choices of suffix totals
then give full residue coverage with few letters.

## 1. Statement

Let $T(2v)=v,\ T(2v+1)=3v+2$, let $Q_S$ count odd departures during
$S$ steps, and put $\gamma=\log_2 3$. There is an absolute $C$ such
that for every modulus $M\ge1$ and residue $s$ there is an integer
$$
             1\le J=J(M,s)\le C\log^3(2M)
$$
with the following property. For **every** positive odd $z$ prime
to three and **every** integer $S\ge C M^\gamma$, there is a
positive $w\equiv s\bmod M$ such that
$$
                  T^S(w)=z,\qquad Q_S(w)=J .
$$
Thus the full unshortened clock is $S+J$. The assertion concerns
a visit, which need not be the first one.

Here are precise bounds, including flexible control of the size
relative to the leading coefficient. Take $0\le s<M$ and write
$$
 M=2^m3^v q,\quad (q,6)=1,\quad p=Q_m(s),\quad u_*=T^m(s),
$$
extending $T$ to zero. Let $d$ be the order of two modulo $q$,
with $d=1$ at $q=1$, and put
$$
 r=1+\max(p+v,v_3(d)),\qquad L=\operatorname{lcm}(2\cdot3^{r-1},d),
 \qquad N=1+\lceil\log_2 q\rceil .
$$
We can take $J=p+D$ with $5\le D\le29N^3$, independent of $z,S$.
For any integer $b\ge12$, the conclusion holds whenever
$$
                   S\ge m+D(m+b+3L),                             \tag{1}
$$
and the witness satisfies
$$
          (1-6\cdot2^{-b})\,2^S z/3^J\le w<2^S z/3^J.             \tag{2}
$$
To deduce the initial bound set $b=12$. In fact
$L\le2\cdot3^{p+v}d\le 2(2^m3^v)^\gamma q$ and
$qN^3=O(q^\gamma)$. Thus (1) costs $O(M^\gamma)$.

## 2. The graph and short loops

The ternary vertices are the units modulo $P=3^r$. A letter
$g\bmod L$ goes from $x$ to $y$ when
$$
                 2^g x\equiv1+3y\pmod P .
$$
In parallel it applies the permutation $A_g(t)=(2^g t-1)/3$ on
$\mathbb Z/q$. Every ordered pair of ternary vertices has an
edge since two has order $2\cdot3^{r-1}$ modulo $P$. Moreover
$v_3(2^L-1)=r$ by $v_3(4^j-1)=1+v_3(j)$. Thus at an actual odd
positive integer source $a\equiv x\bmod P$, one of three consecutive
positive lifts of the label, spaced by $L$, attains the specified
$y\bmod P$ after the inverse letter $I_g(a)=(2^g a-1)/3$.
Indeed increasing $g$ by $L$ changes the numerator modulo $3P$
by $P$ times a fixed unit modulo three.

At ternary vertex $1$ we have two kinds of loops.

* **Adjusting a total.** For any $H\bmod L$ choose $k$ with
  $2^k\equiv2^H-12\bmod P$. The right side is a unit. The two
  labels $H-k,k$ take $1$ through $4\cdot2^{-k}$ and back to $1$.
* **Switching the output.** For every prime $\ell\mid q$ there
  are two loops of the same length at most four and the same label
  sum modulo $L$, whose affine actions on $\mathbb Z/q$ differ by
  a translation $\Delta_\ell\ne0\bmod\ell$.

For the second fact, a ternary loop $B$ of length at most three
based at $1$ must move $1$ modulo $\ell$. Otherwise define $f(x)$
over $\mathbb F_\ell$ by taking $1$ to the coordinate reached on
any single edge from $1$ to $x$. The value is independent of that
edge by attaching a common return edge and using invertibility.
We have $f(1)=1$ and $f(y)=A_g(f(x))$ on every edge, by paths
$1\to x\to y\to1$. As in [Residues §3](../exceptions/Residues.md),
$f$ descends one trit whenever $r>1$. Vertices equal modulo
$3^{r-1}$ share every incoming edge, and any edge on the smaller
modulus lifts by choosing $y$ and setting $x=2^{-g}(1+3y)$.
At modulus three this makes $f$ constant one. The edge from two
with label one would require $1=A_1(1)=1/3\bmod\ell$, impossible.

Now the one-letter loop of label two acts by $A_2$, fixing one.
The two orders of $B$ and this loop have the same multiplier.
Their difference at one is $(B(1)-1)/3$, nonzero modulo $\ell$,
as required.

## 3. Choosing the suffix totals

Take one edge from $z\bmod P$ to $1$. At $1$ put
$4N^2$ switches of §2 for each distinct prime dividing $q$,
in a fixed order. Put a two-letter adjusting loop before the
switches and one after **each** switch. After these loops take
one edge to $(1+3u_*)/4\bmod P$, then a final letter of label
two. On the final letter only the output modulo $P/3$ is needed,
so it may give a nonunit. The number $D$ of all letters is at most
$5+6\cdot4N^2\,\omega(q)\le29N^3$ where $\omega$ counts distinct
prime factors. Fix the switches and their lengths solely in terms
of $M,s$.

For each switch $j$, prescribe arbitrarily the sum $H_j\bmod L$
of all labels **strictly after** that switch. This can be done
simultaneously by choosing the adjusting loops from right to left.
The initial adjusting loop makes the grand total $S-m\bmod L$.
These sums do not depend on the choice of either order in a switch.

With this template fixed, choose the two orders in every switch
independently with probabilities $1/2,1/2$. The final coordinate
modulo $q$ is a fixed shift of
$$
             \sum_j B_j\,\Delta_{\ell(j)} 2^{H_j}3^{-t_j},
$$
where $B_j\in\{0,1\}$ is the choice and $t_j$ the number of letters
strictly after switch $j$. In fact the suffix multiplier does not
depend on any choices. It is exactly $2^{H_j}3^{-t_j}$.

For $q>1$ we show there is a template in which these sums cover
all of $\mathbb Z/q$. Randomize the $H_j$ independently and
uniformly modulo $L$. At frequency $a\ne0\bmod q$ the absolute
Fourier coefficient of the law over the $B_j$ is
$$
     \prod_j\left|\cos\left(\pi a\Delta_{\ell(j)}
                            2^{H_j}3^{-t_j}/q\right)\right| .
$$
Here inverse powers of three stand for integer representatives
modulo $q$. Choose a prime $\ell$ dividing $q/\gcd(a,q)$. On every
switch assigned to $\ell$, the starting phase before multiplication
by $2^{H_j}$ is nonzero modulo one. In any $N$ consecutive doublings
of such a phase, at least one has distance from the nearest integer
at least $1/4$. Otherwise the distance, initially at least $1/q$,
doubles each time. Averaging over shifts of this string in the cycle
of length $L$ gives probability at least $1/N$ of such a phase.
Thus the expected cosine factor is at most $1-1/(4N)$.

Independence gives expected absolute Fourier coefficient at most
$(1-1/(4N))^{4N^2}\le e^{-N}$. The sum over nonzero frequencies
has expectation below one since $q e^{-N}<1$. For some template
this sum is below one, so Fourier inversion gives positive mass
to every coordinate. In particular we can arrange the final
coordinate $u_*\bmod q$. For $q=1$ use only the initial adjusting
loop and no switches.

## 4. Actual integer lifts

Lift the first $D-1$ letters in $[m+b,m+b+3L)$ using §2.
Take the last letter to bring the sum to exactly $S-m$. It is
at least $m+b$ by (1) and has label two. Thus the resulting
positive odd integer $u$ satisfies
$$
              u\equiv u_*\pmod{3^{r-1}q}.
$$
Set $w=s+2^m(u-u_*)/3^p$. This is integral and in the required
class modulo $M$. Write $\Delta=u_*-3^p s/2^m$.
By expanding the first $m$ steps we have
$0\le\Delta\le(3/2)^m$. The bound
$u\ge(2^{m+b}-1)/3$ gives $\Delta/u\le4\cdot2^{-b}$.
Hence $w=2^m(u-\Delta)/3^p$ is positive. Its first $m$ parities
match those of $s$ since it has the same residue modulo $2^m$.
Consequently $T^m(w)=u$, with $p$ odd steps.

All $D$ inverse letters came from positive odd sources $a$,
so reversing them realizes exactly $S-m$ shortcuts with $D$ odd
departures through the visit to $z$. Each inverse letter contributes
a factor $1-1/(2^g a)$ relative to its leading term. Sources more
than double successively, so the product is at least
$1-2\cdot2^{-b}$. Combining with $1-\Delta/u$ proves (2).

## 5. Finite checks

Run `python -B check_exact_adjustment.py` from this directory.
The script constructs actual integer witnesses and verifies the clocks,
congruences and sizes in (1)–(2) over 51 test cases, with 26,667
inverse letters and 1,599,012 shortcuts. It checks the translation
and doubling properties directly. Template sampling uses a fixed
seed and tests coverage by exact finite subset sums. This exercises
the construction on examples. The existence guarantee for all
inputs is the Fourier argument in §3.
