# Missing a word forces approximation to negative periodic points

**Proposed written theorem.** Let $T(x)=(3^e x+e)/2$, $e=x\bmod 2$.
Use binary logs, $\gamma=\log 3$, $c=\gamma-1$. Fix a nonempty binary
word W, a finite $B\ge1$ and a tolerance $\epsilon>0$. Take $N$
consecutive distinct positive shortcut states $x_t\le N^B$.

There are constants $\eta,\sigma>0$, a fixed width C, a fixed odd
integer $D>0$ and a **finite** union $\mathcal P$ of cycles of the
signed integer map
$$
              F(r)=(3^{r\bmod 2}r+D(r\bmod 2))/2
$$
consisting entirely of negative integers, with the following property.
For all sufficiently large N and every integer $0\le A\le\eta\log N$
at least one of the statements below holds.

* At least $\sigma N/(1+A)$ odd departures contain W wholly within
  positions $[A,A+C]$ of the ordinary printed numeral.
* For **each** $j=0,\ldots,h$ where $h=\lfloor A/c\rfloor$, at least
  $(1/(cB)-\epsilon)N$ dates t have
  $$
     \boxed{\qquad 2^{A+h-j}3^{q_j(r)}\mid D x_t-r
                 \quad\text{for some } r\in\mathcal P .\qquad}       \tag{1}
  $$
  Here $q_j(r)$ counts odd departures in the j steps of the cycle
  immediately before r. In particular $q_j(r)\ge j/\gamma-O(1)$,
  and the test for $j=0$ is approximation to a negative rational
  periodic point to $(1+1/c)A-O(1)$ binary places.

The dates may depend on j. Number the positions from zero at the
right and read W high to low. The ratio $r/D$ has odd denominator
and evolves by the same affine branches as the shortcut map.
The cycles allowed in the statement are not assumed to be just the
known negative integer cycles.

Compare [ONE_SEED](../intersection/ONE_SEED.md) for an unconditional
count in a wider band and [REVERSE](REVERSE.md) for the bounded
range of B there. The second alternative is a constraint, not a
contradiction. For instance it cannot be eliminated just because
the actual states are positive. The proof below also gives a
criterion in terms of the limiting parity processes.

## 1. Preparing the signed readings

We show the following sequential version. Along any sequence with
$A=o(\log N)$ and widths tending to infinity, suppose the number
of hits is $o(N/(1+A))$. We will obtain (1) simultaneously for
all j for large N. The D and $\mathcal P$ below can be fixed
before taking this sequence. This suffices for the statement by
taking successively $\eta,\sigma\downarrow0$, $C\to\infty$ and
$N\to\infty$ in a putative failure.

Use the finite circle test in [BAND_CODE §2](BAND_CODE.md), with
the arc of $1W$. The multiplier $D_0$ there may be replaced by
any positive integer multiple. Indeed the closed exceptional set
for the full semigroup is finite rational by Furstenberg's theorem.
Every multiple clears that same set. Apply compactness again away
from the new multiplier's small neighborhood of zero.

We require one additional feature after the power of two is
cancelled from the multiplier. Choose $D=3^u d$, $d$ odd and
coprime to 3, a multiple of the odd part of $D_0$, keeping d
fixed and increasing u. There are fixed $\delta>0$ and $J<\infty$
such that for any a not divisible by 3, every point within $\delta$
of $a/(3D)$ on the circle hits the open arc of $1W$ under one of
the maps $z\mapsto2^v z$, $0\le v\le J$. To see this choose a
positive even m with $2^m\equiv1\bmod d$. Put
$w=v_3(2^m-1)\ge1$. The powers of $2^m$ modulo $3^{u+1}$
fill every residue equal to one modulo $3^w$, by
$v_3(2^{m3^i}-1)=w+i$ from binomial expansion. Thus the indicated
orbit contains a full translated grid of mesh $3^{w-u-1}$,
by the Chinese remainder theorem. Choose u large enough and
then use the finitely many possible centers. Take the circle
test with multiplier $2^{v_2(D_0)}D$.

Use auxiliary lengths R increasing slowly with $R=o(\log N)$,
$2R$ no greater than the available width, and
$R$ times the hit fraction tending to zero.
As in BAND_CODE apply the circle test at precision $A+2R$ and
cancel the common power of two. Put
$$
 b=A+2R-v_2(D_0),\qquad M=2^b,\qquad
                 D x_t=M V_t+r_t,\quad -M/2\le r_t<M/2 .
$$
In particular $b\to\infty$, $b=o(\log N)$ and b times the hit
count is $o(N)$. We have the mask there, with $o(N)$ changes
and $o(N)$ marked odd dates. For a step set $e_t=x_t\bmod2$.
Always $r_t\bmod2=e_t$ and
$$
        2r_{t+1}=3^{e_t}r_t+D e_t-M k_t,\qquad |k_t|\le3.            \tag{2}
$$
On an unmarked step $k_t=0$. Only actual transitions are used.

**Odd crossings.** Suppose $e_t=1$, $k_t\ne0$ and
$|r_{t+1}|<\tau M$ for a sufficiently small fixed $\tau>0$.
Then $k_t=\pm1$, by (2). The relation
$3D x_t=M(3V_t+k_t)+2r_{t+1}-D$ puts $x_t/M$ within
$\delta$ of a center as above. It follows that t is itself a hit.
Indeed for all large N, $b-v-|1W|\ge A$ for $v\le J$ and the
leading one guarantees printed digits. This choice of D is used
to control rare jumps whose logarithmic cost can be of order b
per jump.

## 2. Charging information and exits to the same potential

Put $R_*(r)=\max(1,|r|)$, $\ell(r)=\log R_*(r)$ and set
$$
            d_t=\ell(r_{t+1})-\ell(r_t)+1-\gamma e_t .
$$
The sum of all $d_t$ is $o(N)$, by telescoping, the two endpoint
height bounds and the $O(\log N)$ total log correction on distinct
positive states. At an ordinary odd step with $k_t=0$ we have
$$
            -d_t=w(r_t),\qquad
       w(r)=\log\frac{3R_*(r)}{2 R_*(F(r))}\quad (r\text{ odd}).
                                                                    \tag{3}
$$
This weight is bounded for fixed D and tends to zero at infinity.
At odd crossings, $-d_t$ is bounded above by a fixed constant
unless the preceding hit test fires, and is always at most $b+1$.
There are $o(N)$ odd crossings. Their total **positive** contribution
to $\sum(-d_t)$ is therefore $o(N)$.

Let $\mathcal P$ for now be any fixed finite union of negative cycles
of F. An exit occurs when $r_t\in\mathcal P$ and
$r_{t+1}\ne F(r_t)$. Then $|r_{t+1}|\ge M/4$ by (2) for large N,
and $d_t\ge b-O_{\mathcal P,D}(1)$. There are $o(N)$ exits. All are
marked, and even exits occur within a bounded number of steps before
an odd departure, since a nonzero bounded $r_t$ and $x_t$ have
the same 2-adic valuation. Thus each even exit is close to a mark
change, a marked odd date or the end. For large N an exit leaves
$\mathcal P$ altogether. The number of entrances and exits differs
by at most one. Denote the exit count by E.

Here is the information computation including its treatment of
marked even steps. On a pure even run of length s, writing $r,r'$
for its initial and final remainders,
$$
       2^s r'=r-M K,\qquad
       2^{\sum d_t}=\frac{2^s R_*(r')}{R_*(r)}\ge1,\qquad
       |K|\le 2\cdot 2^{\sum d_t}.                               \tag{4}
$$
Indeed $r$ is centered so $|r|\le 2^s|r'|$. The last bound follows
by the triangle inequality and $R_*(r)\le M$. An integer K with
$|K|\ll 2^s$ can be recorded in
$\log(1+|K|)+O(\log(2+s))$ bits by specifying the length, sign
and digits. Hence the cost is at most $\sum d_t+O(\log(2+s))$.
Using this price avoids charging a fresh b bits at each run.

Take a uniform genuine window of $L=\lfloor B\log N\rfloor+1$
departures with a terminal state. Its parity word determines the
launch by the parity bijection and distinctness. Supply the
initial remainder for b bits. Record the mask, marked odd flags
and exit flags throughout. Their mean entropy cost is $o(L)$
by the sparse indicators and sparse mask changes, using the binary
entropy bound on each marginal. For marked odd dates and all exits
supply $k_t$ literally. Divide the remaining marked even dates into
runs and supply K on each at the price (4). The expected number
of runs is $o(L)$, so their overheads total $o(L)$ in expectation
by concavity. Starting from the supplied remainder we recover
every parity, by (2) off these runs and (4) across them. The
binary parity of the initial residue on each step is the actual
departure parity since D is odd.

Every non-exit even step has $d_t\ge0$ by (4) at length one.
Averaging over the genuine windows, each such step is counted at
most L times. Consequently
$$
 \begin{aligned}
  1/B
   &\le N^{-1}\sum_{t:\ e_t=0,\ t\text{ not an exit}} d_t+o(1)\\
   &\le N^{-1}\sum_{t:\ e_t=1}w(r_t)- b E/N +o(1).                \tag{5}
 \end{aligned}
$$
For the second line subtract every exit, of either parity,
from the full telescoping sum, use (3) on ordinary odd steps and
the crossing estimate elsewhere. Inserting w at the $o(N)$ odd
crossings costs $o(1)$. The lower bound is the launch entropy
$\log(N-L)$ divided by L. No rate of convergence for the number
of mask changes has been assumed.

## 3. Finite mass is periodic

Pass to any subsequence on which every fixed integer has a limiting
frequency $\pi(r)$ as a remainder. This is a subprobability on the
integers. For each fixed z,
$$
                      \pi(z)\le\sum_{r:F(r)=z}\pi(r).             \tag{6}
$$
Indeed an incoming even transition to z has $k_t=0$ for large M
by centering. Odd crossings have zero limiting frequency and F
has finite fibres. Sum (6) over all z. Both sides have the same
sum, so equality holds pointwise.

A finite invariant measure on a countable deterministic system
is supported on cycles. For example a point having no positive
return has mutually disjoint inverse images at all nonnegative
times, all of equal mass, so has mass zero. Each cycle has constant
point mass. The cycle at zero contributes nothing to the odd sum.
For a cycle of nonzero states, averaging (3) over odd dates with
weight zero at the even dates gives the following average over
**all** dates of that cycle, by telescoping:
$$
            g=\gamma\,\frac{\#\{\text{odd dates}\}}{\text{period}}-1.
$$
For positive cycles g is negative by the product of the true
multipliers. For negative cycles g is positive, since the return
has the form $2^n r=3^q r+D C'$ with $C'>0$ and $r<0$.
Any nonzero cycle has an odd step and cannot mix signs, as the
nonnegative half line is forward invariant. Always $g\le c$.

Choose H so large that $|w(r)|<c\epsilon/2$ for odd $|r|>H$.
Take $\mathcal P$ to be the negative cycles meeting $[-H,-1]$.
This is finite since every integer has just one forward path.
No cutoff on their periods is needed. Boundedness and decay of w
let us take limits in its full odd sum. The discussion above gives
$$
        \lim N^{-1}\sum_{t:\ e_t=1} w(r_t)
                                  \le c\pi(\mathcal P)+c\epsilon/2.
$$
Writing m for the current number of dates with $r_t\in\mathcal P$,
we find
$$
                 (1/B-c\epsilon/2)N\le c m-bE+o(N).              \tag{7}
$$
This applies along every such convergent subsequence.

## 4. Both primes at once

For $0\le j\le h$ consider t on one of the cycle stretches for
which the preceding j and following $h-j$ transitions all remain
on the stretch. At most $h(E+1)$ of the m dates are lost since
there are at most $E+1$ stretches. As $ch\le A\le b$, equation (7)
leaves at least $(1/(cB)-\epsilon)N$ dates simultaneously in
the sense of a lower bound for every j.

On the stretch $a_t=D x_t-r_t$ is divisible by M, and
$2a_{t+1}=3^{e_t}a_t$. The preceding j transitions give a factor
$3^{q_j(r_t)}$ in $a_t$. The following $h-j$ transitions give
$2^{b+h-j}\mid a_t$, since the final value is divisible by M
and powers of 3 are odd. These divisibilities combine to give
(1). The lower bound on $q_j$ follows by complete periods on
the finitely many negative cycles. This finishes the proof by
subsequence extraction.

In particular, for sequences with **no periodic atom on a negative
rational orbit in any limiting parity law**, the first alternative
holds uniformly near the bottom for appropriate constants. To
spell this out, a failure with growing widths and $A=o(\log N)$
would force a fixed positive mass of the launches to begin the
parity sequence of one of finitely many negative cycles over an
interval of length at least b, tending to infinity. The residue
modulo $2^b$ agrees with that of $r/D$, so the two parities agree
for this long by the same odd-multiplier identity. Some such
infinite periodic sequence has positive mass in a subsequential
limit on all fixed windows. Equivalently one can apply this with
ergodic limiting parity laws, because their entropy rates are
at least $1/B$: tile the L-words of §2 by fixed length blocks
and pass to the limit before increasing that fixed length.

## Verification and scope

[Resonance.lean](Resonance.lean) checks the finite bound for K,
the deep odd crossing, the size of an exit jump, higher precision
on a homogeneous stretch and the survivor inequality.
[check_resonance.py](check_resonance.py) tests the carry edges,
the rational grids, exact signed cycles and simultaneous divisibility
at both primes. Run with Lean 4.36.0 and Mathlib:
~~~sh
lean -DwarningAsError=true Resonance.lean
python -OB check_resonance.py
~~~
The entropy, circle, limit and counting arguments are written.
The theorem does not exclude the negative periodic alternative or
prove a positive constant fraction for an individual moving band.
