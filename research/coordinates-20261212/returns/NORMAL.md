# A block of departures seen from several earlier and later dates

**PROPOSED.** Work with positive ordinary odd cycles
\[
           2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad
 s=\min_i x_i,\quad p=\text{least odd period}.
\]
Take distinct cycles with $\#\{i:x_i>(4+o(1))s\}=o(p)$. All logs
are base two. Put
\[
 \gamma=\log 3,\qquad L=\lfloor\log s\rfloor,\qquad
 u=\frac{(2-\gamma)\log 3+2\gamma-3}{\gamma}=0.522248\ldots .
\]

Choose a uniform date i. Give an observer one **actual block of
halving exponents**
\[
                       W=(a_i,\ldots,a_{i+l-1}).
\]
The observer must determine certain ordinary digits on either side.
Those digit blocks are chosen to be the ones which become determined
by the departures on reading through W, forwards from an earlier date
or backwards from a later one.

For every fixed $r\ge1$ take r distinct fractions
$0<\theta_1<\cdots<\theta_r<1$ and specify either direction at each
fraction. There is a sufficiently small constant $\tau>0$ such that
the following holds with
\[
       l=\lfloor\tau L/\gamma\rfloor,\quad m=\lfloor\gamma l\rfloor,
       \qquad h_j=\lfloor\theta_j L/\gamma\rfloor .
\]
Count positions from zero at the low end. The j-th target $V_j$ is
one of the following.

* **From the left.** Use the m binary digits of $x_{i-h_j}$
  immediately below position $K_j=\lfloor\gamma(h_j+l)\rfloor-4$.
* **From the right.** Use the l ternary digits of $x_{i+l+h_j}$
  immediately below position $K_j=h_j+l$.

The following statements hold on a set of $p-o(p)$ dates. Side
information $\mathcal C$ of size $o(L)$ bits is provided freely,
including the folded windings, marked locations and grades there
as specified in §1. Conditional probabilities and entropies below
use the uniform law on that set.

1. Each target is determined by $\mathcal C$, W and the intervening
   h departures on its own side. Before W is given, those intervening
   departures and $\mathcal C$ leave **at most**
   $2^{um+O(1)}$ possibilities for the target.
2. For $V=(V_1,\ldots,V_r)$, every value has probability
   $O(2^{-rm})$. In particular, in Shannon entropy,
   \[
           H(V\mid W,\mathcal C)\ge(r-u)m-o(L).                     \tag{1}
   \]
   Even after revealing the other $r-1$ targets, each remaining
   target has conditional entropy at least $(1-u)m-o(L)$.
3. More strongly, if W and $\mathcal C$ are supplemented by a
   summary of at most $(r-u-\epsilon)m$ bits, the chance of
   recovering all r targets is at most $2^{-\epsilon m+o(L)}$.
   The summary can be any function of the path. In particular
   separate procedures reading the intervening departures and then
   W must retain at least $(1-u/r)m-o(L)$ bits **per procedure
   on average** at the cut if they succeed jointly with probability
   bounded away from zero.

The dependence measured in (1) is on the paths outside W. For
example, take one binary and one ternary block at different
fractions. They contain $2m+O(1)$ bits between them. Even with
the middle departures supplied, the two outside intervals must
supply at least $1.4777m-o(L)$ bits of information to recover
these specific digit blocks. In §4 we express that information by
integer quotients of **actual short carries**, with no unspecified
state functions.

The [rotation estimate in DIGITS §2](../section/DIGITS.md#2-returning-from-angles-to-ordinary-digits)
already gives normality for fixed words on the comparable rows in
this regime, even with the other heights unbounded. We use its
real-frequency bound for **joint** probes and a separate conditional
count for the decisions. The external approximation input is the
[Baker–Wüstholz bound cited there](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf).
No upper bound three on an irrationality exponent is required.

## 1. The folded calendar and conditional counts

Distinct cycles have $s\to\infty$. We can take the marks to be
exactly $x_i\ge4s$. Indeed the phases $\{\log(x_i/s)\}$ advance
by $\gamma+O(1/s)$ modulo one, hence their empirical probabilities
tend weakly to Lebesgue by irrational rotation. The slack in the
threshold can add only $o(p)$ visits, in a shrinking arc at zero.
In particular $p=O(s)$ by distinctness of the unmarked states.

Use the folded calendar of
[PR 229, DIRECTIONS](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/DIRECTIONS.md#actual-cycle-application).
Here are details, with starts sampled uniformly from the cycle.
Use the window from $i-h_r$ to $i+l+h_r$ of length $N=2h_r+l$.
Index it temporarily from zero and write
\[
 Z_j=2^{g_j}x_j\in[4s,8s),\qquad b_j=a_j+g_j-g_{j+1},\qquad
 2^{b_j}Z_{j+1}=3Z_j+2^{g_j},\qquad B_j=\sum_{h<j} b_h.
\]
The exponents $g_j$ are integral and may be negative. On unmarked
dates $g_j=1,2$. The $b_j$ are one or two, with no adjacent ones,
and
\[
                B_{r+l}-B_r=l\gamma+O(1)
                        \quad(0\le r\le r+l\le N).                \tag{2}
\]
This follows by summing the phase equation with its $O(1/s)$
corrections and using $2\gamma>3$.

Discard $o(p)$ starts to require unmarked endpoints and $o(N)$
marked dates between them. Require also that the central block
endpoints and all target dates are unmarked, losing $o(p)$ further
starts by a finite union. This uses averaging and Markov's
inequality, with the mark fraction threshold tending slowly to
zero. Record as side information the entire b sequence, marked
locations, grades at marks and grades at all required unmarked
dates, including the starting grade. This has
$2^{o(L)}$ possibilities.

* Without the $O(N/s)$ perturbation, the prefix winding floors
  have $O(N)$ possible lists by varying the initial phase. Only
  $o(N)$ floors can change uniformly in that phase, by the
  equidistribution of $j\gamma$ in a shrinking-arc upper bound.
  Each changes by at most one.
* The sparse mark sets have $2^{o(L)}$ choices. A run of h marks
  starts at grade zero, since $x_{i+1}<8s$ from $x_i<4s$.
  Thereafter $-g_j$ is nonnegative and increases by at most one
  per step. The numbers one minus each successive increment have
  total at most h, giving at most $4^h$ lists.

Fix this information. Put $w_j=2^{g_j-1}-1\in\{0,1\}$ at unmarked
dates and zero at marks. At $b_j=1$ we have $w_j\le w_{j+1}$,
since $g_{j+1}\ge g_j$ then. On l letters there are
$(2-\gamma)l+O(1)$ disjoint pairs joined by those edges by (2),
and $(2\gamma-3)l+O(1)$ remaining sites. There are three choices
per pair and two per remaining site. At the center the final grade
of W was recorded, so all its exponents follow from these letters
by $a_j=b_j+g_{j+1}-g_j$. In particular
\[
                     \#\{W\mid\mathcal C\}\le2^{um+O(1)}.           \tag{3}
\]
Every intervening clock sum is also fixed by $\mathcal C$, by the
same telescoping identity and recorded endpoint grades.

For completeness this count controls arbitrary binary blocks of
one starting integer, given **all lower bits** within a fixed class.
Indeed for two starts in the class put $D_j=(Z_j-Z'_j)/2$. We have
\[
             2^{b_j}D_{j+1}=3D_j+w_j-w'_j .
\]
These are integers, since they are dyadic and the recursion propagates
integrality backwards from the unmarked end. Starting at an unmarked
date with grade fixed, equality of the low k bits forces equality
of the letters while $B_j<k$, using indices from that start.
Inductively $2^{k-B_j}\mid D_j$ there, and reduction modulo two
forces the letters. Conversely equal letters through date $j-1$
give $2^{B_j}\mid D_0$. Since $D_0=2^{g_0-1}(x_0-x'_0)$,
the next m bits have at most $2^{um+O(1)}$ possibilities by
counting the letters with $k\le B_j<k+m+1$ as above, provided
the available clock reaches $k+m+1$. For trits at a fixed-grade
unmarked end the analogous assertion uses backward reading. A
difference divisible by $3^k$ forces the last k letters by successive
reduction modulo three. Equal last $k+l$ letters imply equality
modulo $3^{k+l}$, giving at most $2^{um+O(1)}$ choices for the
next l trits.

## 2. Joint real-frequency estimate

The input is the following uniform estimate, for any fixed
$0<d<1/4$ and some $c_d>0$,
\[
 \left|\frac1p\sum_i e(\omega z_i)\right|
       \le 2^{-c_dL},\qquad
 z_i=2^{L+\{\log x_i\}},\qquad
       2^{-(1-d)L}\le|\omega|\le2^{-dL},                            \tag{4}
\]
with $e(t)=\exp(2\pi i t)$. This is
[DIGITS (4)](../section/DIGITS.md#2-returning-from-angles-to-ordinary-digits).
For clarity on the hypothesis, the estimate there through (4) uses
only $x_i\ge2^{L-o(L)}$ and at least $2^{aL}$ dates for some fixed
$a>0$. The phase errors are bounded above using only the lower
bound on $x_i$. The upper height enters later, when converting the
folded estimates back to individual rows. Repeat laps, for instance
to length at least $2^L$, to apply that proof without changing the
average in (4).

Choose d so small that $8d$ is less than every gap between
successive entries of $0,\theta_1,\ldots,\theta_r,1$. Choose
$0<\tau<d$ with $2r\tau<c_d$. Each target is obtained by
taking a fractional part of a target state divided by $D_j^*$,
where
\[
              D_j^*=2^{K_j}\quad\text{or}\quad D_j^*=3^{K_j},
              \qquad \log D_j^*=(\theta_j+\tau)L+O(1).
\]
Its cell length in the fractional part is $1/M_j$, with
$M_j=2^m$ or $3^l$ respectively.

On the selected dates, each target state is
\[
                             u_j z_i+O(L),                         \tag{5}
\]
where the factors $u_j$ are bounded above and below by positive
constants. Although these factors depend on the date, there are
only boundedly many possible tuples for each L. Indeed for a
segment of length h between two unmarked states a and b with
clock A,
\[
               b=3^h2^{-A}a\,(1+O(L/s))
\]
by multiplication. Thus $|A-h\gamma|=O(1)$ and one may use the
multiplier or its reciprocal according to direction. The central
$x_i$ differs from $z_i$ by one of boundedly many powers of two.

Fix a tuple of the real factors, now testing **all** cycle dates.
For any integers $|n_j|\le M_j$, not all zero, the largest term
in modulus in
\[
                       \omega=\sum_j n_j u_j/D_j^*
\]
dominates the sum of all the smaller ones by an exponential factor.
Indeed it comes from the least j with $n_j\ne0$ by the gap choice.
Consequently (4) applies.

Here is a direct box count. At frequencies $|n|<M_j$ use
\[
                 P_j(t)=\left|M_j^{-1}\sum_{b=0}^{M_j-1}e(bt)\right|^2.
\]
Its Fourier coefficients are nonnegative with sum one and constant
coefficient $1/M_j$. It is bounded below by a positive absolute
constant for $\|t\|\le 2/(3M_j)$ by the geometric sum. Center
one such test on the midpoint of each prescribed cell, at argument
$u_j z_i/D_j^*$. The errors in (5) after division are $o(1/M_j)$.
Thus their product detects the specified values at all selected
dates using this tuple. The average product over **all** dates is
at most
\[
             \prod_j M_j^{-1}+2^{-c_d L}=O(2^{-rm})
\]
by (4). Sum over the bounded list of tuples, using nonnegativity
throughout. This proves the point-mass upper bound on the selected
dates without assuming equidistribution conditional on any clock
or octave.

## 3. What the central word can transmit

The point-mass bound gives $H(V)\ge rm-O(1)$. By (3),
$H(W,\mathcal C)\le um+o(L)$, proving (1) by the chain rule.
Conditioning further on the other targets costs at most
$(r-1)m+O(1)$ bits. For an observer with a summary of b bits the
set of possible outputs has size at most $2^{um+b+o(L)}$. Thus
the probability of exact recovery is at most
\[
                          2^{b-(r-u)m+o(L)}.                      \tag{6}
\]
The same holds for shared random choices independent of the path,
by fixing them first. In the separate procedure formulation,
each procedure reads its own intervening departures in the
direction towards W. At the cut its retained state is a function
of the input read and the free side information. The desired
output is made from these states, W and the side information.
Counting tuples of retained states gives the stated average bound.
For $r=1$ this says that predicting the specific ordinary block
from the central departures alone, even with the calendars, succeeds
on at most an exponentially small fraction of the selected starts.

## 4. Actual residues of the intervening words

In fact (1) and (6) give estimates on the halving words themselves,
without proposing an observer. For a word of h valuations define
the clock A and its carry C by
\[
         2^A y=3^h x+C,\qquad
         C=\sum_{t=0}^{h-1}3^{h-1-t}2^{\sum_{v<t}a_v}.
\]
For each j use the intervening word in **forward** chronological
order, with $h=h_j$. Define the following integer $U_j$ directly
from it. Brackets $[\,\cdot\,]_q$ denote the least nonnegative
residue modulo q, using modular inverses when needed.
\[
 U_j=
 \begin{cases}
 \displaystyle\left\lfloor
       [-3^{-h} C]_{2^{K_j}}/2^{K_j-m}\right\rfloor
                              &\text{from the left},\\[4pt]
 \displaystyle\left\lfloor
       [2^{-A} C]_{3^{K_j}}/3^h\right\rfloor
                              &\text{from the right}.
 \end{cases}                                                       \tag{7}
\]
Then $V_j-U_j$ modulo $M_j$ is a known function of
$(W,\mathcal C)$.

For the left case, $x_{i-h}\equiv -3^{-h}C+2^A3^{-h}x_i$
modulo $2^{K_j}$. Since $A\ge h\gamma-2$ and
$K_j-m\le h\gamma-3$, the second term is divisible by
$2^{K_j-m}$. Writing E and F for the clock and carry of W,
we know $x_i\equiv-3^{-l}F\bmod 2^E$. The whole clock
$A+E\ge(h+l)\gamma-2>K_j$, so this suffices. In the right case
$x_{i+l+h}\equiv2^{-A}C+3^h2^{-A}x_{i+l}$ modulo $3^{K_j}$,
and $x_{i+l}\equiv2^{-E}F\bmod 3^l$. Dividing the two congruences
by the respective powers with integer floors gives the assertion.
This also proves the determination statement in part 1.

In particular the vector U of residues **from the outside
departure words alone** satisfies
\[
           H(U\mid W,\mathcal C)=H(V\mid W,\mathcal C)
                                  \ge(r-u)m-o(L).
\]
Any predicted list of $2^b$ such residue vectors per central word
and calendar has success probability bounded by (6), by translating
the list. These bounds allow substantial dependence among the
outside words. They do not show that individual halving exponents
are random, force the fourfold regime or exclude a cycle.

[Normal.lean](Normal.lean) proves the two residue translations (7)
from the three actual block equations, clock inequalities and
congruences defining modular inverses. [test_normal.py](test_normal.py)
tests the translations by exact arithmetic on realized finite paths.
The calendar, Fourier and entropy estimates are written proofs.
