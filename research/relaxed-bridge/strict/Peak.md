# Unrestricted time with a bound on the peak

Explore · PROPOSED. All arguments are elementary. This complements
[Typical](Typical.md), where paths of logarithmic length and nearly
linear peak are constructed for typical pairs. Here a small intervention
budget rules out such peak control for almost all targets **even at
unrestricted path length**. No assertion of ordinary failure follows.

Use $U(n)=3n+1$, $D(2n)=n$. Count a violation each time $U$ is
used at an even input. Allow any number of consecutive multiplications.
The peak includes both endpoints and all intermediate raw values.
Put $L=\log_2 X$, $u=\log_3 2$ and let $H$ denote binary entropy in
bits.

## Theorem

Fix

$$
  1\le\theta<1/H(u)=1.05268085\ldots,\qquad 0<\beta<1.
$$

For some $c,\delta>0$ depending only on $\theta,\beta$, the following
holds for all large $X$. Choose **any** set $S$ of at most $X^\beta$
positive launches. There are at most $O(X^{1-\delta})$ targets in
$[X,2X]$ reachable from $S$ with peak at most $X^\theta$ and at most
$cL$ violations. The bound is uniform in $S$. The exceptional targets
may depend on $S$.

The same conclusion holds with **arbitrarily many** violations allowed,
provided each violation at $s$ requires $2^{B(s)}\mid s$ for a fixed
integer-valued $B(s)\to\infty$. In this case the starting threshold
for $X$ may depend on $B$.

In particular, for each fixed launch and each fixed $\theta$ as above,
almost every unit target in the octave requires either a peak above
$X^\theta$ or a positive multiple of $L$ violations. The exceptional
target set is not claimed to work for the union of all possible launches.
One may, however, take **all** launches below $X^{0.99}$ simultaneously.

A target may itself occur immediately after a multiplication. Append
one ordinary division if it is even, or an ordinary multiplication
and division if odd. Each new endpoint corresponds to at most two
possible original targets under this shortcut. This raises the peak
bound at worst to $8X^\theta$ and places the new endpoint in
$[X/2,4X]$. Thus it suffices to prove the bound for paths ending
in a division with this enlargement.

## 1. Scarce endpoints at their own binary scale

Write $M=8X^\theta$. A slot $U^kD$ has $k=e+2t$ with $e$ the incoming
parity and $t$ the number of violations in it. Choose small constants
$\epsilon>0$ and $c>0$ in that order. Call $z\in[X/2,M]$ marked
if some word of exactly $b=\lfloor\log_2 z\rfloor$ slots, using at
most $cL$ violations, takes a positive $w\le z X^\epsilon$ to $z$.

A fixed word with $a$ multiplications has

$$
          z\le 3^a(w/2^b+1/2).
$$

Indeed after expanding the composition the additive contribution of
each multiplication is at most the product of the remaining multipliers,
giving at most $(3^a-1)/2$ in total. Since $w\le 2^{b+1}X^\epsilon$,

$$
                a\ge u(b-\epsilon L-O(1)).
$$

The number of odd slots is $a-2\sum t$, so the binary parity vector
has at least $q b$ ones, where $q=u-2\epsilon-3c>1/2$ for small
parameters and large $X$. There are at most $2^{bH(q)}$ such vectors,
by the binomial tail bound. The extra counts $t$ have at most

$$
       \binom{b+\lfloor cL\rfloor}{\lfloor cL\rfloor}
       \le 2^{(g(c)+o(1))L}
$$

possibilities, with $g(c)\to0$ as $c\to0$ uniformly over
$b\le\theta L+3$. Each word determines one binary residue of $w$
modulo $2^b$ by the odd numerator slope. Thus it supplies at most
$1+2X^\epsilon$ different endpoints in this octave.

Summing over $O(L)$ possible $b$, the total number of marked integers
is bounded by

$$
       X^{\theta H(q)+\epsilon+g(c)+o(1)}.                  \tag{1}
$$

The exponent is bounded away from one by choosing $\epsilon$ and then
$c$ small enough. We will reduce $c$ further, keeping $\epsilon$ fixed.

## 2. An arbitrary clock reduces to a short suffix

Start at the terminal $z\ge X/2$. If marked, stop. If the history is
shorter than $b$ slots, move to the launch and stop. Otherwise look
back $b$ slots. The ancestor there must exceed $zX^\epsilon$ by the
definition of marking. Repeat from this larger value. Since all
visited values are at most $M$, there can be at most
$2+\lceil\theta/\epsilon\rceil$ such inspections for large $X$.
Therefore the endpoint has a suffix of at most $CL$ slots, for a
constant $C=C(\theta,\epsilon)$, coming from $S$ or a marked value.

From a specified value the count vector $(t_i)$ alone determines the
continuation; every parity is forced at run time. The number of
endpoints in at most $CL$ slots at total cost at most $cL$ is at most

$$
 (1+\lfloor CL\rfloor)
 \binom{\lfloor CL\rfloor+\lfloor cL\rfloor}{\lfloor cL\rfloor}
 \le X^{g_C(c)+o(1)},\qquad g_C(c)\longrightarrow0.
$$

Multiply by the sum of (1) and $X^\beta$. Taking $c$ sufficiently
small proves the first assertion. Crucially the procedure does not
count the unboundedly long history preceding this suffix.

## 3. Sparse sites without a budget

Let $A=2^{\sqrt L}$ and $d=\min_{s\ge A} B(s)$, so $d\to\infty$.
Trim the path at its last raw value below $A$, if such a value occurs.
When trimming, begin the remaining whole-slot suffix at the first
division output after that last visit. This output has size
$O(A)$: the first operation after the last low point must be a
multiplication, and once above $A$ a run has at most three further
multiplications. Indeed a violation at $s$ leaves the next even
input $9s+4$ ineligible, since it is 4 modulo 8. The endpoint of
the whole path is already a division output, so the split exists.

Allow all $O(A)$ new possible launches together with $S$.
Above the floor every violation leaves the slot at
$9(s/2)+2\equiv2\pmod{2^{d-1}}$. The next $d-3$ slots cannot contain
another violation: their tested even inputs agree with 2 or 4 modulo
at least 8, as in [Tracking](Tracking.md). Hence **every** interval of
at most $CL$ slots in the trimmed path costs $o(L)$, uniformly, for
each fixed $C$. This suffices for both the marking test and the final
count. No bound on the total number of violations before the short
suffix is needed.

## 4. A consequence for ordinary trajectories

With no violations the same proof bounds the number of points of a
single ordinary forward orbit in $[X,2X]$ **before its first excursion
above $X^\theta$**, with no time limit. It also bounds the union over
$X^\beta$ chosen launches. This is a forward-image statement. A large
inverse basin of one orbit, including the basin of a hypothetical
counterexample, is compatible with it. Neither the size nor the
existence of such a basin is decided here.
