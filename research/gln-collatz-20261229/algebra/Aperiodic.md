# Irrational directions passing the competing-row tests

**Explore · PROPOSED.** We keep the definitions of [Local §1](Local.md).
Here the binary coordinate can be **irrational**, with no periodic
tail. The construction works for uncountably many itineraries.
It supplies controls for the local obstructions in [Branches](Branches.md),
without giving an ordinary escape.

## 1. Statement

Let $d_1=2$ and choose any sequence of positive integers with
$2d_j\le d_{j+1}\le3d_j$. Put $g_i=2$ at the $d_j$ and
$g_i=1$ at all other positive dates. Use these gaps to define
the odd binary coordinate, and take a Haar ternary coordinate.
For almost every ternary choice this simple path has all of
the conclusions of [Local §1](Local.md), with the periodic
growth condition replaced by
$$
         A=3/2,\qquad L_i=A^i 2^{-\#\{j:d_j\le i\}}.
$$
As there, attaining the maximum against all inverse words may
use a finite change of initial segment. This keeps a tail of the
prescribed gaps and preserves irrationality. In particular
every positive p is allowed in the summability assertion there.
Each fixed finite table admits terminating ordinary realizations.

To construct the odd binary coordinate, apply the successive
inverses $I_{g_1}\circ\cdots\circ I_{g_k}$ to the odd binary
ball. The nested balls shrink to a point since the total binary
cost tends to infinity. The inverses give exactly the prescribed
gaps. The resulting forward path in the binary coordinate is
simple, since a repetition would force an eventual period.

If this point were $a/b$ for odd integers a and b with $b>0$,
every forward value $x_i$ would have denominator dividing b.
As a real number it would satisfy $|x_i|+1\le A^i(|x_0|+1)$.
The run of at least $d_j-1$ ones starting just after $d_j$
requires
$$
                2^{d_j-1}\mid b(x_{d_j}+1)
$$
by the identity $S_1(x)+1=A(x+1)$ with $S_g(x)=(3x+1)/2^g$.
For large j the right side must vanish by the size bound.
This gives all ones forever, a contradiction. Distinct
sequences give distinct binary points. Even after finite changes
there are uncountably many possible tails, by the binary branching
of choices and countability of each tail equivalence class.

## 2. Size bounds for the unrestricted rows

For a ternary input z write $h_r(z)$ as in [Branches §4](Branches.md).
We will use
$$
   \sup_z h_r(z)\ll (1+r) A^r,\qquad
          h_r(x)\ll x^2\quad (x\text{ a positive integer}).     \tag{1}
$$
For the first inequality take a positive odd lift y modulo $3^r$.
Each inverse word of length r and total cost s has source
$$
              2^s3^{-r}(y-Z),\qquad
    0\le Z\le\sum_{j=1}^r3^{j-1}2^{-j}=A^r-1 .
$$
At fixed s the sources are distinct by determinism. They occupy
an interval of length at most $2^{s-r}$, giving weight
$O(A^r)$ in all. Sum through $s\le16r$, with the higher totals
exponentially small by the geometric tail calculation of
[Predecessors §3](Predecessors.md).

For the second inequality first take x positive odd. The terms
from first visits to x cost $O(x)$, uniformly in the length,
by [Branches (1)](Branches.md) on the singleton path and
$3^r2^{-s}\le x/\text{source}$. Earlier visits require a cycle
through x. Each additional lap has weight at most
$(1+1/(3x))^{-1}$ by multiplying the odd recurrence on the lap.
The geometric sum costs at most $3x+1$. For $x=2^a y$ with y
odd and r positive, increase the first inverse gap by a to see
$h_r(x)\le2^a h_r(y)$. This proves (1). We also have
$h_r(0)=0$ for $r>0$.

Write $C_r(z;g)$ for the competing numerator with previous
gap g, so $C_0=1$, and for $r>0$ it excludes precisely
that first gap in $h_r(z)$. Write $C_r(z;*)=h_r(z)$ when
no exclusion is imposed. For $0\le k\le r$ the split after
k inverse gaps gives
$$
         C_r(z;g)\ll C_k(z;g)(1+r-k)A^{r-k},                   \tag{2}
$$
also for $g=*$. The row at k depends only on $z\bmod3^k$.
In particular, using [Local (3)](Local.md) for the period one,
$$
  z\equiv -1\pmod{3^l}\quad\Longrightarrow\quad
      C_r(z;1)\ll(1+r)^2 A^{(r-l)_+}.                          \tag{3}
$$

## 3. Two rational templates

Set
$$
                v_m=-1+A^m/2,\qquad w_m=-1+A^{m+1}.
$$
These ternary units arise after the latest change at a date
$d_j$, or after a competing reset just past it. We claim
$$
   C_r(v_m;1)\ll27^{m+1}\quad (m\ge2),\qquad
       h_r(w_m)\ll27^{m+1}\quad(m\ge0),                       \tag{4}
$$
uniformly in r.

Read a legal inverse gap h as $h-1$ letters E followed by U,
where $E(z)=2z$ and $U(z)=(2z-1)/3$. If $r<m+1$ use (1).
Otherwise cut after $k=m+1$ letters. For a word of k letters
with e occurrences of E, the address x there satisfies
$$
          x+1=2^k3^{-(k-e)}(z+1)-D,\qquad
          D=\sum_{j:\,E}2^{k-j}3^{-\#\{U\text{ after }j\}}.
$$
This follows from $U(z)+1=(2/3)(z+1)$ and $E(z)+1=2(z+1)-1$.
Thus $0\le D\le2^e-1$ by bounding each term by two to the
number of later E letters. The address x is an integer because
the dyadic denominator of z has been cleared and ternary
legality clears every factor of three.

For $w_m$ we have $x+1=3^e-D$ so $x\ge0$. For $v_m$ the
first gap is odd since $m\ge2$, and excluding one forces the
first two letters to be E. Here $x+1=3^{e-1}-D$. For $e\ge3$
this gives $x\ge3^{e-1}-2^e\ge1$. In the case $e=2$ the
first two E letters are followed by $m-1$ letters U. Hence
$D=2^{m-1}/3^{m-2}$, which can be integral only at $m=2$,
where $x=0$.

In both cases $0\le x\le3^k$. The remaining sum is bounded by
$h_{r-(k-e)}(x)$, even if cut inside a gap, since one can
continue with any nonnegative number of E letters before the
next U. If no U remains we only need the empty word bound.
This costs $O(9^k)$ by (1). Each prefix has weight at most
$A^k$ and there are at most $2^k$ prefixes. This proves (4).
The restriction $m\ne1$ for $v_m$ is essential to this proof,
since $4v_1=-1$.

## 4. Uniform bound through depth i

Write $Y_i$ for the ternary coordinate at i. We prove for an
absolute $c>0$, uniformly in the initial ternary coordinate,
$$
     \max_{0\le r\le i} C_r(Y_i;g_i)/L_i\ll e^{-ci}
                                        \qquad(i\ge1).          \tag{5}
$$
We may discard finitely many initial sites. Let $d=d_j$ be the
latest change, $d'=d_{j-1}$, $d''=d_{j-2}$, and $m=i-d$.
We have $d\le i<3d$, $d/3\le d'\le d/2$, $d''\le d'/2$
and $2^j\le i$. Thus $L_i^{-1}\le iA^{-i}$. All polynomial
factors in i below can be absorbed into an exponential saving.
The gap-one map applied t times gives $-1+A^t(z+1)$, so
$$
        Y_i\equiv v_m\pmod{3^{i-d'}},\qquad
        Y_i\equiv -1\pmod{3^m}.
$$
Indeed replace $Y_{d'}$ by $-1$ for the first congruence.
All forward maps are ternary contractions of factor $1/3$.

If $m>d/100$ use (3). The resulting bound in (5) is a
polynomial times $A^{-m}$. If $2\le m\le d/100$, use (4) at
depth $\min(r,i-d')$ and (2) for the rest. The resulting bound
is a polynomial times $27^{m+1}A^{d'-i}$, exponentially small
since $\log 27/100 < (\log A)/2$.

If $m=0$, the gap at i is two. All legal first gaps are
even. For $r\ge1$ shorten the first gap by one, giving
$$
                  C_r(Y_d;2)=\tfrac12 C_r(2Y_d;1).
$$
Since $2Y_d\equiv-1\pmod{3^{d-d'}}$, (3) again suffices.

The remaining case $m=1$ is the only one needing the next
earlier change. All legal competing first gaps are odd and at
least three, so at $r\ge1$ shorten by two to obtain
$$
              C_r(Y_{d+1};1)=\tfrac14 h_r(4Y_{d+1}).
$$
Set $t=d-d'$, $F_l=-1+A^l\,3(Y_{d'}+1)$ for $0\le l\le t$.
Then
$$
    4Y_{d+1}=F_t,\qquad F_l\equiv-1\pmod{3^l},\qquad
          F_l\equiv w_l\pmod{3^{d'-d''+l+1}} .
$$
For the first identity use $4S_1(S_2(y))+1=3A(y+1)$.
For the last congruence use $Y_{d'}\equiv-1/2\pmod{3^{d'-d''}}$.

Take $n=\lfloor d'/100\rfloor$ and $s=\min(r,t-n)$. Retrace up
to s gap-one edges in the row at $F_t$. This gives the exact sum
$$
    h_r(F_t)=\sum_{q=0}^{s-1} A^q C_{r-q}(F_{t-q};1)
                         +A^s h_{r-s}(F_{t-s}).
$$
After division by $L_i$ each term of the sum costs at most
a polynomial times $A^{-n}$, by (3) and
$q+(r-t)_+\le i-n$. If $s=r$ the last term obeys the same
bound. Otherwise $t-s=n$, $r-s\le d'+1+n$. Use (4) for
$w_n$ through depth $d'-d''+n+1$, and (2) for the at most
$d''$ further levels. The normalized cost is at most a
polynomial times
$$
                      27^{n+1}A^{d''-d'-1-n}.
$$
This is exponentially small in i because $d'\ge i/9$.
The case $r=0$ is immediate throughout. This proves (5).

## 5. Beyond depth i

The proof of [Local §§3–5](Local.md) now applies. More explicitly,
the retained prefixes w of length i have total weight divided
by $L_i$ bounded by (5). After the prefix the trit address is
Haar since the linear coefficient on the initial coordinate is
a power of two. Thus
$$
     \mathbb E|b_i(i+t+1)-b_i(i+t)|
                     \ll_B e^{-ci}(1+t)^{-B}
$$
for all $i,t\ge0$, by [Local (2)](Local.md), enlarging the
constant at zero. Through depth i use (5) directly. Jensen,
summation, the almost sure maximum and the finite lifts in
that note require only these bounds, simplicity and
$L_i\to\infty$. This proves the statement.

## 6. Slower spacing and a separate arithmetic check

More generally fix $\lambda>1$ and $K\ge\lambda$. Take any
increasing integer sequence with $\lambda d_j\le d_{j+1}\le Kd_j$,
starting at any positive $d_1$. All the row estimates hold as
before. Indeed in §4 put $\rho=1-1/\lambda$, replace the two
fractions $1/100$ there by $\rho/100$, and use
$$
 d'\ge i/K^2,\qquad d-d'\ge\rho d,\qquad
 d'-d''\ge\rho d',\qquad 2^j\ll i^{\log_\lambda 2}.
$$
The exponential savings are still strict since
$(\log 27)/100<\log A$. The gap-one runs can now be chosen
much shorter than the binary log of the previous gain.

**SOURCE-QUALIFIED arithmetic exclusion.** In this generality
the binary point is even transcendental over $\mathbb Q$,
using the [p-adic Subspace Theorem, Theorem 11.1.2][st].
To see this, write $u=x_0+1$ for the shifted binary point and
$$
                       t_j=2^{d_j+j-1}3^{-d_j}.
$$
The gap-two update adds $1/2$ in the shifted variable after
the multiplicative update, while the gap-one update adds zero.
Multiplying each by $L_i^{-1}$ and telescoping in
$\mathbb Q_2$ gives
$$
                    u+\sum_{j\ge1}t_j=0 ,
$$
since $L_i^{-1}(x_i+1)$ tends to zero there. The positive
series also converges over the reals because $d_j$ grows
at least geometrically and $t_{j+1}/t_j\to0$.

Suppose u is algebraic. Choose a fixed integer $l\ge1$ with
$\lambda^{l+1}>\gamma$. For each $j>l$ form the integer vector
$$
          3^{d_j}\big(1,\ \sum_{k\le j-l}t_k,\
                                 t_{j-l+1},\ldots,t_j\big).
$$
Use the coordinate forms at infinity, two and three, except
at two replace the second coordinate by u times the first
plus the sum of all the others. Each system is independent
and the two-adic coefficient is algebraic under the assumption.
The first and last l coordinates each have product one over
these places. For the second form the real size is
$O(3^{d_j})$, the three-adic size is at most
$3^{-(d_j-d_{j-l})}$, and the two-adic size of the replacement
is at most $2^{-d_{j+1}-j}$. Thus the full product is at most
$$
                       C3^{d_{j-l}}2^{-d_{j+1}-j},
$$
a negative power of the vector norm by choice of l.
The theorem forces a fixed nonzero rational relation on an
infinite subsequence.

Divide out $3^{d_j}$ and take the real limit in that relation.
Subtracting the limit gives a fixed linear combination of
$t_{j-l+1},\ldots,t_j$ equal to a fixed multiple of
$\sum_{k>j-l}t_k$. Absorb the displayed l terms from this
tail into the combination. If any coefficient remains nonzero,
the earliest such term dominates all later terms since
$t_{k+1}/t_k\to0$. Otherwise positivity of the tail beyond j
forces its multiplier to vanish. In either case a nontrivial
relation is impossible. This proves the exclusion, preserved
under any finite change of initial segment since the relation
between initial points is affine rational with nonzero slope.

Thus a contradiction from competing rows, all-clock tests
and aperiodicity alone is unavailable. The separate arithmetic
restriction is powerful on these particular controls. For
ordinary paths the related [length budget](Windows.md)
also applies to many patterns beyond sparse changes of ones.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2

## 7. Controls obeying the ordinary window restrictions

One can remove all **macroscopic** runs from the examples.
Choose
$$
       d_j-d_{j-1}=1000j+e_j,\qquad
       d_0=0,\qquad e_j\in\{0,1\}
$$
with arbitrary choices at every j. All but countably many of the
resulting binary points are transcendental, simply because the
sequences determine distinct points. We do not identify which
ones are exceptional. The following estimates hold for every
one of these itineraries, including any exceptional choices.

The argument of §§2–5 applies with the through-depth bound (5)
replaced by
$$
       \max_{0\le r\le i} C_r(Y_i;g_i)/L_i\ll e^{-c\sqrt i}
                                       \qquad(i\ge1).           \tag{6}
$$
To check it write $d,d',d'',m$ as there, $\Delta=d-d'$ and
$\Delta'=d'-d''$. Keep $L_i^{-1}=2^j A^{-i}$ exactly.
Now $i\asymp j^2$, $\Delta\ge1000j$ and
$\Delta'\ge1000(j-1)$. Up to polynomial factors in i the
costs in the four cases of §4 become as follows.

* For $m>\Delta/100$ the bound is $2^j A^{-m}$.
* For $2\le m\le\Delta/100$ it is
  $2^j27^{m+1}A^{-\Delta-m}$.
* For $m=0$ it is $2^j A^{-\Delta}$.
* For $m=1$ use $n=\lfloor\Delta'/100\rfloor$ in the
  expansion at $F_t$. The bound is
  $2^j(A^{-n}+27^{n+1}A^{-\Delta'-1-n})$.

Each is exponentially small in j, using $A^{10}>2$ and
$27<A^{100}$. This proves (6). Its p-th powers against
any polynomial in i are summable for every positive p,
as needed in §5. All the local conclusions follow again,
including the finite change needed for the all-clock
maximum and the finite terminating lifts.

On the **raw** clock through N shortcuts the zeros of the
parity sequence occur once per gap-two event. Their successive
spacings are strictly increasing, with maximum spacing and
maximum initial or terminal wait $O(\sqrt N)$ for large N.
A window of period p therefore has length
$$
                            \le p+O(\sqrt N).
$$
Indeed a longer overlap of the window with its translate by
p would contain two successive zeros and duplicate their
spacing, which is impossible. A fixed change at the start
only enlarges the implied constant. Consequently these
binary itineraries pass the length restrictions of
[Windows](Windows.md), even in the stronger sense that
any fixed number of windows of sublinear period covers
$o(N)$ departure dates. For the budgets of
[WindowScales](WindowScales.md) with $k=o(\sqrt N)$ the
total length is at most $\eta N/(10^5 k)+o(N)$. To cover
all but $n^\alpha$ dates with periods at most $n^\alpha$
takes at least order $\min(\sqrt n,n^{1-\alpha})$ windows.
The number of parity changes is of order $\sqrt N$.

Thus these controls simultaneously pass the row bound at
every positive exponent, the all-clock comparison after
a finite change, the stated low-period window tests and
the lower bound of [PR 265, Scales][scales] on the number
of parity changes. For the transcendental binary examples
the failure of ordinary realizability is already known
independently. None is evidence for an ordinary escape.

[scales]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/grid/Scales.md
