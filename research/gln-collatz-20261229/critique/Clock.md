# A complete harmonic profile for one cycle and one clock class

**Explore · PROPOSED, source-qualified.** This is an attack on
integrality via the *full* count and time at a first arrival.
Integrating over launch size makes the odd branch a summable
signed error. An extra cycle would force representatives in every
sufficiently high clock class, in every residue of a growing range
of moduli, with a local limit law for the number of laps. There
is no exclusion of such cycles here.

The direct input is [PR 237, Progressions (1)][prog], called P.
Only the fixed modulus 3 case is needed through §4. For a strictly
positive limiting constant we also use the positive component
density input of [PR 237, Current][current]. The argument with a
possibly zero constant uses P alone.

[PR 215, Signed reciprocal heat][heat] already gives the
two-clock convolution and total variation limit on *escaping*
components. See also [PR 237, Fibres][fibres] and
[ClockMass](../geometry/ClockMass.md). We work on the first
entrance into a fixed cycle state. This introduces a pair of
opposite point sources. We then sum along **the quotient by one
whole primitive lap**, keeping any torsion, derive a local limit
there, and retain growing launch congruences. Compare the
[clock groups][group], [PR 237, sparse first visits][land] for
a launch cut at a prescribed size and [Phases](../geometry/Phases.md)
for the odd-step test.

## 1. Statements

Use $T(2u)=u$, $T(2u+1)=3u+2$ on positive integers,
and $Q_t$ the number of odd departures before time $t$.
Suppose a nonstandard cycle exists. Fix one of its states $y$,
primitive shortcut period $p$ and odd count $r$ per period. Set
$$
 D=\{x:\exists t\ge0,\ T^t x=y\},\quad
 \alpha=r/p,\quad \delta=r-p/2,\quad
 P_0=p\log2-r\log3,\quad \nu=\log2-\tfrac12\log3 .
$$
Both $P_0$ and $\delta$ are positive. Multiplication around the
cycle gives $P_0>0$ and $2^p\le(10/3)^r$ since all states
are at least three. Use natural logs throughout.

For $x\in D$, put $t=t(x)=\min\{j:T^j x=y\}$ and $k=k(x)=Q_t(x)$.
A **class** $z$ is an element of $\mathbb Z^2/\mathbb Z(p,r)$.
Write $[t,k]=z$ and
$$
 H=H(z)=rt-pk,\qquad a=a(z)=t\bmod p\in\{0,\ldots,p-1\}.
$$
These two data determine $z$. In particular a common divisor
of $p,r$ is allowed and the integer $H$ alone need not determine
the class. Let
$$
 m(t,k)=\sum_{x\in D:\, (t(x),k(x))=(t,k)}\frac1x,\qquad
 M(z)=\sum_{[t,k]=z}m(t,k),\qquad
 W=\nu d_D ,
$$
where $d_D$ is logarithmic density. All individual $M(z)$ are
finite and uniformly bounded. As $H\to+\infty$, for every $B>0$,
$$
             M(z)=W/\delta+O_{B,y}(H^{-B}).                       \tag{C6}
$$
As $H\to-\infty$, $M(z)\to0$. No rapid rate is asserted at that
end. At the positive end set
$$
 T_*=H/\delta,\quad S_*=\frac{p}{2\delta}\sqrt{T_*},\quad
 U_z(t)=\frac{t-T_*}{S_*},\quad
 k_z(t)=\frac{rt-H}{p}\quad(t\equiv a\bmod p).
$$
With $\phi$ the standard normal density, for every fixed $C$,
$$
 \begin{aligned}
 m(t,k_z(t))&=\frac{2W}{\sqrt{T_*}}\phi(U_z(t))+o_y(T_*^{-1/2})
       && (|U_z(t)|\le C),\\
 \sum_{t\equiv a\ (p)}\left|m(t,k_z(t))
     -\frac{2W}{\sqrt{T_*}}\phi(U_z(t))\right|&\longrightarrow0 .
 \end{aligned}                                                    \tag{C7}
$$
Missing and negative first times have zero mass. The first line
is uniform over the displayed dates, with the error allowed to
depend also on $C$.

For each $B\ge1$ there is $c=c(B)>0$ independent of the cycle
such that for **every** $L\le\exp(cH/p)$ and
every residue $v\bmod L$,
$$
   \sum_{x\in D:\,[t(x),k(x)]=z,\ x\equiv v\ (L)} \frac1x
       =\frac1L\big(W/\delta+O_{B,y}(H^{-B})\big).                \tag{C8}
$$
For odd $L$ the same restriction in (C7) just divides the main
terms and error scales by $L$. For general $L$ there is a
specific displacement of the Gaussian clock given in §5.

## 2. The first entrance instead of a repeated return

For each $x\in D$ the states up to but excluding its first
arrival at $y$ are distinct. Indeed a repetition would force
an earlier visit to $y$. Along any such simple segment,
$\sum 1/u$ over the states $u$ is bounded absolutely.
For a direct proof on the shell $[2^j,2^{j+1})$ there are
$O(2^{(1-\epsilon)j})$ states with $Q_j\ge .6j$ by a full
parity period and binomial concentration. On all others,
$T^j u\le 2\cdot3^{.6j}+(3/2)^j$. Their endpoints are
distinct except possibly for the last $j$ states of the segment,
which can just be counted separately. Divide by $2^j$ and sum.
Consequently for some absolute $C_0$,
$$
 \begin{aligned}
 \log x
 &=\log y+\frac{H\log3+P_0t}{p}-C(x),\\
 C(x)&=\sum_{i<t:\ T^i x\text{ odd}}\log(1+1/(3T^i x))
                       \in[0,C_0].                              \tag{C9}
 \end{aligned}
$$
In particular all starts in classes with $H\ge h$ exceed a
constant times $3^{h/p}$.

To project P onto the **unreduced** pair $(t,k)$, use an octave
$[X,2X)$ with $X$ sufficiently large in terms of $y$. Observe
at $n=\lceil(\log_2(2X))/4\rceil$.
No arrival by date $n$ is possible since $T^i x\ge X/2^n>y$
for $i\le n$. Thus $(Q_n,T^n x)$ determines membership in
$D$ and on $D$ determines $(t,k)$ by appending the remaining
first-hit data. This early cut is essential. Using an arbitrarily
late observation would lose the number of laps.

Let $d(t,k)$ sum $(3\mathbf1_{x\equiv2\ (3)}-1)/x$ on the cell
in $m(t,k)$. Its vector over both integers is in $\ell^1$.
Indeed P on any subinterval of that octave of length at least
$\sqrt X$ gives sum norm $O_B(X(\log X)^{-B-2})$ for the
unweighted signed count, including the class-size discrepancy.
Shorter subintervals use the trivial bound. Abel summation on
the octave and summing above $X$ give an $O_B((\log X)^{-B})$
bound for the **vector** tail. Finitely many earlier octaves
cause no issue. Individual cells are finite by $x\le y2^t$.
By (C9) we get in particular
$$
          \sum_{rt-pk\ge h}|d(t,k)|\ll_{B,y}(1+h)^{-B}
                        \qquad (h\ge0).                          \tag{C10}
$$

Let $e(t,k)$ sum $1/x-1/(x+1/3)$ over the odd starts in
that cell. For this definition only, move the contribution of
$x=y$ when odd from $(0,0)$ to $(p,r)$. Then $e$ is summable,
with (C10) as well, by comparison to reciprocal squares. Write
$\delta_{(i,j)}$ for a point mass. Define
$$
 w(t,k)=\tfrac12 d(t-1,k-1)+e(t,k)
       +\frac1y(\delta_{(0,0)}-\delta_{(p,r)})(t,k).
$$
The even inverse at $u$ contributes $1/(2u)$ and the corrected
odd inverse contributes $3/(2u)$ precisely when $u\equiv2\ (3)$.
The first arrival clocks are obtained by prepending the appropriate
bit **except** at the input $y$ itself. That input would have
been charged at $(p,r)$, so its full weight must be moved to
$(0,0)$. This proves the exact equation
$$
 m(t,k)=\tfrac12 m(t-1,k)+\tfrac12 m(t-1,k-1)+w(t,k).
$$
Put $\pi_t(k)=2^{-t}\binom tk$ for $0\le k\le t$, zero
elsewhere. Summing forward gives
$$
                 m(t,k)=\sum_{s,j} w(s,j)\pi_{t-s}(k-j).          \tag{C11}
$$
The source $w$ is supported on $s\ge0$, belongs to $\ell^1$
and obeys (C10). All signed summability is after collecting the
exact first-hit coordinates.

To identify the total $W'=\sum w$, the density statement in
[Current][current] suffices. Alternatively the following argument
identifies the normalization directly. Write
$Z(s)=\sum_D x^{-s}$, $c_s=2^{-s}(1+3^{s-1})$,
$b_s=3^{s-1}2^{-s}$. Since $D$ is fully invariant,
$$
 (1-c_s)Z(s)=b_s\sum_{x\in D}(3\mathbf1_{x\equiv2\ (3)}-1)x^{-s}
  +\sum_{x\in D,\ x\text{ odd}}(x^{-s}-(x+1/3)^{-s}).
$$
As $s\downarrow1$ the right side tends to $W'$ by the ordered
tail estimate above and dominated convergence. Since
$1-c_s\sim\nu(s-1)$, $W'\ge0$ and the log-scale Abel density
is $W'/\nu$. If using only P one may keep $W'$ in place of $W$
throughout. With logarithmic density, partial summation gives
$W'=W$.

## 3. The Green function after one whole lap is identified

Put $G(z)=\sum_{[t,k]=z}\pi_t(k)$. We have
$$
 G(z)=\begin{cases}
   1/\delta+O_y(e^{-c_y H}) & H\ge0,\\
   O_y(e^{-c_y |H|}) & H<0.
 \end{cases}                                                     \tag{C12}
$$
Here is a proof that also fixes the lattice factor. For $a=a(z)$
and $F(u)=(u^r+u^{r-p})/2$, $G(z)$ is the coefficient of $u^H$
in the Laurent expansion
$$
         \sum_{n\ge0} F(u)^{a+np}=\frac{F(u)^a}{1-F(u)^p}.
$$
The series converges absolutely on a circle just inside one
since $F'(1)=\delta>0$. There is a fixed annulus about the
unit circle with only the unit-circle poles. Each pole is a
$p$-th root $\zeta$ of unity and every such root is a simple
pole. Indeed modulus one for the average of the two monomials
on the circle requires $u^p=1$. The principal term there is
$\zeta^{ra}/(p\delta(1-u/\zeta))$ by differentiation.
Subtract them all. The remaining Laurent coefficients decay
exponentially in both directions by taking two circles in the
annulus. On the inner circle the principal terms sum to the
coefficient $1/\delta$ for $H\ge0$ with $H\equiv ra\bmod p$
and zero on negative indices. This proves (C12) without a
coprimality restriction.

Consequently (C11) may be summed absolutely in the convolution
variables along any class, since $G$ is bounded. This gives
$$
              M(z)=\sum_{s,j}w(s,j)G(z-[s,j]).
$$
The negative limit follows by domination. For large positive $H$,
split the sum at $rs-pj=H/2$. The lower part uses the positive
estimate of (C12), the rest uses (C10). This proves (C6).

## 4. The distribution of laps

Fix $t\equiv a\ (p)$ in the central range of (C7), and put
$k=k_z(t)$. For each fixed $s,j$ the elementary binomial local
limit gives
$$
 \sqrt{T_*}\,\pi_{t-s}(k-j)=2\phi(U_z(t))+o(1),
$$
uniformly there, since $k-t/2=\delta(t-T_*)/p$.
For $s\le t/2$ the scaled kernel is bounded by a constant,
so one can pass to the sum against $w$. For $s>t/2$ and
$rs-pj\ge H/4$, use (C10) with arbitrarily high power and
the trivial kernel bound. For the other terms with $t/2<s\le t$,
$$
 (k-j)-(t-s)/2=\frac{\delta(t-s)-H+(rs-pj)}p
                         \le -H/(4p)+O_y(\sqrt H).
$$
Thus the kernel is exponentially small by the fair binomial
bound, including when $t=s$. These estimates prove the local
claim. The total of the Gaussian approximation on $t\equiv a$
tends to $W/\delta$ by Riemann summation, exactly the limit (C6).
The mass $m$ is nonnegative. Taking successively larger fixed
central windows now proves the sum-norm claim.

## 5. Prescribed residues and prescribed initial bits

Take odd $L$ first. The projection in §2 with P at modulus $L$
gives a stronger statement on the entire class. For every $B$,
$$
 \sum_{t\equiv a\ (p)}
       |L m_v(t,k_z(t))-m(t,k_z(t))|\ll_{B,y} H^{-B},             \tag{C13}
$$
where $m_v$ keeps $x\equiv v\bmod L$. Indeed by (C9) all the
inputs exceed $X_0=c_0 3^{H/p}$ for an absolute $c_0>0$.
On any octave above this cutoff and any subinterval of length
$J\ge\sqrt X$, choose $c$ small enough that
$1+\log L\le\delta_P\log J$ with $\delta_P$ from P and
$1+\log L\le\tfrac12\log J$. In detail P has error
$O(\exp(-c_P(\log u)\log(u/R)))$ where $u=\log J$ and
$R=1+\log L$. By further decreasing $c=c(B)$, we have
$c_P\log(u/R)\ge B+2$ on every such interval for all sufficiently
large $H$. This gives the required $O((\log J)^{-B-2})$.
Multiplying by the class count times $L$ costs an additional
$O(L)$ in the unweighted bound. Short intervals cost
$O(\sqrt X+L)$. Abel summation and summing the octaves give
(C13), proving (C8) and the relative local and sum-norm limits.

For $L=2^b l$ with $l$ odd, the residue $v$ determines all
first $b$ parities. Write $i$ for their number of ones. The
map $u=T^b x=(3^i x+B_0)/2^b$ sends this class to one residue
modulo $3^i l$. The converse holds on sufficiently large
positive $u$ in that residue. The class of the new launch is
$z'=z-[b,i]$, of height $H'=H-rb+pi$. For small enough $c$ we
have $H'\ge H/2$, and $3^i l$ is still within the odd range
permitted at the new height by choosing the original constant
smaller. In the forward direction the chosen segment is before
the first arrival by the lower bound on $x$. Conversely all
new launches are above $c_0 3^{H'/p}$ and $B_0/2^b\le(3/2)^b$.
Thus the inverse is positive, and the recovered initial segment
is also too high to hit $y$ since $x/2^b>y$ for large $H$.
Uniformly,
$$
       1/x=\frac{3^i}{2^b}\frac1u(1+O(e^{-c' H/p})).
$$
Applying the odd case at $z'$ gives (C8). In (C7) one uses the
Gaussian for $z'$ at date $t-b$, then divides by $L$. The clock
displacement in general cannot be dropped.

## 6. The integrality test this leaves

Fix $y$ as above. A word of length $t$ with $k$ odd branches
has an affine output $(3^kx+B_w)/2^t$ with $B_w$ integral.
Inverting it at $y$ is equivalent to
$$
       x=(2^t y-B_w)/3^k
$$
being a positive integer. Indeed the forward parities are then
forced one at a time by divisibility by two. The first-arrival
condition excludes any earlier occurrence of $y$. At central
dates in (C7), for every sufficiently high class $z$ and every
odd $L\le\exp(cH/p)$, every residue $v$ contains such an $x$
when $W>0$. More quantitatively (C9) and the local estimate give
the following order of magnitude for their count in that residue,
uniformly for $|U_z(t)|\le C$:
$$
       \asymp_{C,y}\frac{y\, 2^t}{3^{k_z(t)}L\sqrt{T_*}}.
$$
Here $c=c(1)$ suffices. All of these starts reach the **same**
$y$, with both clocks exactly fixed. To obtain a contradiction
from a missing residue would require showing the absence of
one class actually inside this range for arbitrarily large
$H$. The integrality condition by itself only bounds the number
of launches by $O(1+y2^t/(3^k L))$, too large by a factor of
order $\sqrt{T_*}$ in this regime. Also, the first-hit clock is
unbounded within one quotient class in the argument. Replacing
$m$ by an integer multiplicity at a unique height would lose the
arbitrarily many possible lap offsets. No such exclusion is
available here.

[prog]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
[current]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/CURRENT.md
[fibres]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/FIBRES.md
[land]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/LANDINGS.md
[heat]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/SIGNED_RECIPROCAL_HEAT.md
[group]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/SMOOTH_SOURCE_CLOCK_GROUPS.md

## Bounded checks

Run `python3 -B check_clock.py` here. On the standard cycle it
checks just the first-hit identity including the dipole and the
integer inversion through date 13, at $y=1,2$ with 117 and 156
launches respectively. The standard cycle has zero drift. For
positive drift the script separately checks the truncated quotient
renewal including terminal leakage for the **synthetic** pairs
$(5,3)$ and $(10,6)$ through date 200, on 995 and 1,965 quotient
cells. It supplies no examples of nonstandard integer cycles.
