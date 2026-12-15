# Recovering the entire parity limit system from one-sided tangents

**Proposed written theorem with the indicated dependencies.**
The right-hand rescalings of the primitive Fourier series in
[DERIVATIVE](DERIVATIVE.md) remember every simultaneous limit
of ordinary parity words, in both time directions. In particular
a boundedness question about the ordinary orbits is equivalent
to equicontinuity of dilation on a specified compact set of
continuous functions.

The main extra step is a lower bound for **Banach space valued**
labels. Two-arm limits suffice for scalar second moments.
For a supremum over all dates we use the stronger fact that,
on a fixed finite family, three distinct surviving affine
states have probability of smaller order than two.

Use [DERIVATIVE](DERIVATIVE.md), [SYNTHESIS](SYNTHESIS.md),
[WINDOW](../trits/WINDOW.md), [ENERGY](../trits/ENERGY.md)
and [CUTS (4),(6)][C], including their dependencies.
To recover the individual signs rather than sums of adjacent
signs we also use [ANTIPHASE](../trits/ANTIPHASE.md),
[ENTRANCE](../trits/ENTRANCE.md) and [ONE](../trits/ONE.md).
The criteria below leave the actual equicontinuity question open.

## 1. Statement

Use the shortcut T, $g_j(x)=(-1)^{T^jx}$, $j\ge0$, and
$$
 M_i=3\cdot 2^{i+1},\qquad
 V(t)=\sum_{(r,6)=1}\frac{G_r}{2\pi i r}e^{2\pi i rt},
                \qquad W(t)=V(t)+\tfrac12 V(2t).
$$
For $P=V$ or W let $\mathscr L(P)$ be the set of subsequential
limits as $i\to\infty$ of
$$
              P_i(t)=M_i[P(t/M_i)-P(0)],\qquad t\ge0 ,
$$
with the topology of uniform convergence on compact intervals.
These are compact nonempty sets by [DERIVATIVE §2](DERIVATIVE.md).
Use the dilation
$$
                     (\mathcal D f)(t)=2f(t/2).
$$
It maps each limit set bijectively to itself.

For V take all simultaneous limits of the array
$$
      (g_{i+k}(x))_{x\in\mathbb N_{>0},\,k\in\mathbb Z}
$$
in the product topology. Entries at negative dates can be
assigned arbitrary values before taking limits. For W take
instead the corresponding limits of
$g_{i+k}(x)+g_{i+k-1}(x)$. Denote these compact array spaces
by $\Omega(P)$. Use the shift $(\sigma H)_k(x)=H_{k+1}(x)$.
Then
$$
 \boxed{\displaystyle
  (\Omega(P),\sigma)\ \text{and}\ (\mathscr L(P),\mathcal D)
                        \text{ are topologically conjugate}.}    \tag{1}
$$
The correspondence is along **the same sequences of dates**.
In particular a sequence $P_{i_j}$ converges on every compact
interval if and only if all the indicated discrete entries
eventually stabilize separately along it.

Consequently for either P,
$$
 \boxed{\displaystyle
 \begin{gathered}
    \text{All positive integer trajectories are bounded}\\
   \Longleftrightarrow\
   \{\mathcal D^m:m\ge0\}\text{ is equicontinuous on }\mathscr L(P).
 \end{gathered}}                                                   \tag{2}
$$
One may use, for example, the metric
$\sum_{k\ge1}2^{-k}\min(1,\sup_{[0,k]}|f-g|)$.
If all trajectories are bounded then $\mathscr L(V)$ is
the inverse limit of cyclic rotations given by the least
common multiples of finite lists of cycle lengths. For W
use only the nonstandard cycles. In particular,
$$
 \boxed{\displaystyle
 \text{ordinary Collatz}
   \ \Longleftrightarrow\ |\mathscr L(V)|=2
   \ \Longleftrightarrow\ |\mathscr L(W)|=1 .}                    \tag{3}
$$
An unbounded trajectory forces infinite limit sets with
nonequicontinuous dynamics. We make no assertion of positive
topological entropy in that case.

## 2. A norm lower bound

Let E be a real Banach space, U a surjective linear isometry,
and $G$ any bounded E-valued label on positive integers with
$$
                       G(Tx)=U G(x).
$$
Extend G to the positive rationals of denominator a power of
three, by $G(x)=U^{-t}G(T^t x)$ as soon as the latter argument
is integral. Use $F(x)=\|G(x)\|$, a bounded invariant mark.
For $\mathcal B$ from [RESPONSE (2)](../trits/RESPONSE.md)
apply its row sums also to vector labels. The rapid row
bounds still hold, by testing against all norm-one linear
functionals. Take a uniform integer $2^n\le a<2^{n+1}$. Then
$$
      \boxed{\displaystyle
      \liminf_{n\to\infty}\sqrt n\,
              \mathbb E_a\|\mathcal B(G,a)\|^2
             \ \ge\ \sqrt{\mu/\pi}\operatorname{Var}F,\qquad
                  \mu=1-\tfrac12\log_2 3.}                       \tag{4}
$$
The variance uses the ordinary component densities of WINDOW.
In particular, if the left side vanishes, the label has the
same norm on every component.

### Truncation and fusion

Center each summand at the value of its label at a, valid since
$\mathcal B(1,a)=0$. The approximations by finitely many rows
and then by finitely many offsets in [WINDOW §2](../trits/WINDOW.md)
hold for G in $n^{1/4}L^2$ of the norm, uniformly for large n.
Indeed on counted fusion of the argument X with a at any common
date t, the labels are identical by applying $U^{-t}$. Hence
$$
       \mathbb E_a\|G(X)-G(a)\|\ll_G B_X/\sqrt n
$$
for argument cost $B_X$ from WINDOW by exactly its denominator
clearance and fusion argument. Combined with the uniform row
bound and absolute cost summability within each row, this is
the truncation proof there.

Fix such a finite truncation including a. With probability
$1-o(n^{-1/2})$ its labels $G(X_p)$ have at most two distinct
values. Here are the details. The arguments in
[RESPONSE (2)](../trits/RESPONSE.md) are integral affine arms
of slopes nonnegative powers of three, or $(a+b)/3^r$.
In particular $T^l(2^la+b+j)$ is already an integral affine
arm before any more steps are taken. On the n fresh binary
bits of a, stop after every rational arm has made at least
its displayed r odd departures. The maximum such time t has
an exponential tail for the fixed list, by the fair parity
dictionary and a union bound. This statement through date n
uses only the available n bits.

On each stopping prefix with $t\le n/2$, the remaining arms
are integral affine arms in the unread integer with costs
$O_{\rm tr}(1+t)$. Apply [CUTS (4)][C] to these arms at
time $n-t$. For every fixed prefix, three or more affine
states have probability $o(n^{-1/2})$ since the comparison
measure is supported on partitions with two pieces. The
uniform bound $O_{\rm tr}((1+t)/\sqrt n)$ for any nonfusion
follows from [CUTS (6)][C], using the trivial bound if the
cost is too large. The exponential tail allows summing after
multiplication by $\sqrt n$. The exceptional prefixes without
clearance by $n/2$ are negligible. Equal terminal states
force equal original labels by the isometry, proving the claim.

### Comparing norms

For any real coefficients $c_p$ summing to zero, if the vectors
$G(X_p)$ assume at most two values then
$$
  \left\|\sum_p c_p G(X_p)\right\|
                  \ge \left|\sum_p c_p F(X_p)\right|.
$$
Indeed on two values subtract one value from the other,
factor out the sum of coefficients of the first group and
use the reverse triangle inequality. This also holds for
the a-dependent coefficients in the truncations. On the
exceptional set both sides are bounded by a fixed truncation
constant. Square and average, then remove the truncations
using the scaled norm estimates above. This proves (4) by
[WINDOW (3)](../trits/WINDOW.md) and
[SYNTHESIS (1)](SYNTHESIS.md) if the variance is positive.
Zero variance needs no estimate. Each ordinary component has
positive density, giving the last assertion.

## 3. The correspondence

Let H be an array limit in $\Omega(P)$. On integers
$H_k(Tx)=H_{k+1}(x)$ for every integer k. Extend the whole
array to rational arguments by this rule, using first landing.
Equivalently it is a label with values in
$\ell^\infty(\mathbb Z)$, with U the bilateral shift.
Along the same dates, all entries at each rational argument
also converge, since its landing involves only a fixed shift
of the date.

For each integer k and each integer $a\ge0$ the limiting secant
slope on
$$
                         [2^{-k}a,\,2^{-k}(a+1)]
$$
is $\mathcal S_a(H_k)$ by [DERIVATIVE (2)](DERIVATIVE.md)
and bounded pointwise convergence against a finite signed
measure. This holds also for negative k since $i+k\ge0$
eventually. For each positive a the corresponding limit of
the parent slope minus the right child slope is
$\mathcal B(H_k,a)$ by [SYNTHESIS (3)](SYNTHESIS.md).
Indeed it is exactly the signed half-cell integral in that
formula, and the convergence for its series follows by
uniform row truncation and finite-offset approximation.
Both statements for W follow by adding the two successive
V expressions.

The secant limits determine the continuous tangent since it
vanishes at zero. Equicontinuity gives convergence on compacts.
This defines a continuous surjection
$\Omega(P)\to\mathscr L(P)$, continuous by the secant
formulas and the common local modulus, onto by extracting
an array limit on any sequence. It intertwines the actions
since $P_{i+1}(t)=2P_i(t/2)$.

For W, if two arrays have the same tangent, their difference
G satisfies $\mathcal B(G,a)=0$ as a vector for every
positive a. This label vanishes on the standard component
because adjacent signs there eventually cancel. By (4) its
norm vanishes everywhere. Thus the map is one-to-one.

For V suppose two arrays have the same tangent. The W versions
of those arrays also have the same tangent, since
$W_i(t)=V_i(t)+V_i(2t)/2$. By the result for W the difference
has the form $G_k(x)=(-1)^k F(x)$, with $F(Tx)=-F(x)$ and
$\mathcal B(F,a)=0$ for all positive a. The next paragraph
shows that F vanishes. This proves injectivity for V as well.
A continuous bijection from a compact space to a Hausdorff
space is a homeomorphism, proving (1).

### Distinguishing the two alternating phases

For any bounded real F changing sign at every shortcut step,
including its extension to the rational inputs,
$$
        \sqrt n\,\mathbb E_a|\mathcal B(F,a)|^2
                 \longrightarrow \sqrt{\mu/\pi}\,q,\qquad
             q=\text{ordinary mean of }F^2.                      \tag{5}
$$
Here $F^2$ is invariant. By scaling assume $|F|\le1$ and
apply [ENTRANCE (4)](../trits/ENTRANCE.md) with $L=5n$ and
$H_n=(-1)^L F$, so $H_n\circ T^L=F$. Use its unconditional
coefficient $1/4$ from SYNTHESIS. The middle-cut difference
kernel is that of F itself, since both arguments acquire
the same sign. By the spacing and rounding comparison of
[ONE §4](../trits/ONE.md), before its use of a cycle hit,
the pair may be taken as two real dilates of one uniform
point in $[1,2)$, rounded down. Their binary log sizes are
$(1-\mu/2)n+O(\sqrt n)$ with grade gap
$|u-v|\sqrt n+O(1)$. Now [ANTIPHASE (1)](../trits/ANTIPHASE.md)
and the ordinary mean q give
$$
            D(u,v)=2q\,\operatorname{erf}
                      \left(\sqrt{\mu/(1-\mu/2)}\,|u-v|\right).
$$
By [ONE (5)](../trits/ONE.md) at $t=1/2$ the integral
$\Lambda(D)$ is $4q\sqrt{\mu/\pi}$. The difference between
$\mathcal B$ and the finite block in ENTRANCE is negligible
by RESPONSE (1). This proves (5). Since every component has
positive density, zero q implies F vanishes.


## 4. Detecting escape

Suppose first all positive trajectories are bounded. Each
then reaches a finite cycle. On a cycle the least period of
its parity word is exactly its shortcut period. Indeed equality
of two infinite parity itineraries implies equality modulo
$2^j$ for every j by the parity dictionary, hence equality
of the integers. For sums of adjacent signs the same period
is retained unless the signs alternate throughout. If a sum
is nonzero it determines both signs, and the other sums
determine the rest successively. Identically zero sums force
alternation, which only occurs on the standard cycle:
the odd-even return equation is $(3x+1)/4=x$ at odd x.
There is no positive fixed point of T.

For V let $p_j$ be the eventual parity period of start j.
For W use that period on nonstandard components and one
on the standard component. Put $m_J=\operatorname{lcm}(p_j:j\le J)$.
The system $\Omega(P)$ is exactly the inverse limit of
$\mathbb Z/m_J\mathbb Z$ with addition by one. For the first
J starts simultaneous bilateral limits are determined precisely
by the eventual residue of i modulo $m_J$, by minimality
of each period. Every consistent residue system is attained
by choosing arbitrarily large i in each successive class.
This gives the continuous identification in both directions.
All positive iterates are equicontinuous since agreement
modulo $m_J$ persists under translation.

Conversely, suppose the forward shifts on $\Omega(P)$ are
equicontinuous. Fix any ordinary start x. There is a finite
open cover of the compact array space such that within each
member all entries at x at dates $k\ge0$ agree. Indeed use
equicontinuity for all forward iterates and the finite
alphabet at coordinate $(x,0)$. Hence only finitely many
right-infinite limit words occur for x, and their one-sided
shift is surjective, therefore a permutation. This forces
the original observation word at x to be eventually periodic.
To see this, take l large enough that each limit word is
identified by its first l letters. Every sufficiently late
block of length $l+1$ must be a prefix of a limit word,
since otherwise some offending block recurs indefinitely.
The successive length-l blocks now follow the permutation
deterministically.

For W, eventual periodicity of the sums implies eventual
periodicity of the signs by the same recovery from nonzero
sums, or by eventual alternation. Finally eventual equality
of a parity word with its p-shift implies equality of the
two underlying integer states by the parity dictionary.
Thus each trajectory is bounded. This proves (2).
The finite-cardinality tests (3) follow since finite spaces
are equicontinuous and every nonstandard cycle would have
shortcut period greater than two.

## 5. What finite tangent observations suffice for

For either P, fix any finite set of starts and any finite set
of relative dates. There are finitely many right-side secants
$[2^{-k}a,2^{-k}(a+1)]$ and a positive tolerance such that
sufficiently late rescalings with secant slopes within this
tolerance of each other agree on all the specified discrete
entries. Otherwise take counterexamples through successively
larger finite lists exhausting the countable secants, with
tolerance tending to zero and both dates tending to infinity.
By compactness pass to two limiting arrays. Their functions
have identical secants, hence agree. This contradicts (1)
by choosing a further subsequence with a fixed disagreement.

The proof does not give effective secant ranges, tolerances
or a bound on how late the two dates need to be. The
finite dictionary and two-label norm calculations are
checked in [check_dilation.py](check_dilation.py).

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md

