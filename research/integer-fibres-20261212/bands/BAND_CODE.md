# Counting parity and high parts on the same binary window

**PROPOSED written theorem.** Use the shortcut $T(2x)=x$,
$T(2x+1)=3x+2$. Number binary positions from zero at the right and
read words from high to low. Given a nonempty word $W$ and any
$0<B<3.2705$, there are constants $C$, $c>0$ and $N_0$ depending
only on $W,B$ with the following property.

Suppose $x_i=T^i x_0$ for $0\le i<N$ are **distinct positive
integers** at most $N^B$, with $N\ge N_0$. Then for **every**
integer $0\le A\le (B/5)\log_2 N$ there are at least $c N$ odd
departures with $W$ wholly inside $[A,A+C]$ in the ordinary numeral
of $x_i$.

Both the width and the positive proportion are uniform in the
position, including the low end. The result applies to one lap of
a primitive cycle satisfying that height bound. It does not control
a particular residue, nor arbitrary unbounded growth.

The method uses the finite circle test of
[PR 229, Pointwise63Window §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Window.md),
the rounded high parts of
[PR 230, ADAPTIVE_WINDOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/ADAPTIVE_WINDOW.md)
and the idea of comparing parity entropy to physical cell entropy.
Here two codes compete. Many dates in sparse intervals make the
parities cheap. Few such dates make rounded high parts cheap, even
when the low remainder is very long.

## 1. The bound with cells

All logs and entropies use base two. Write
$\alpha=\log_3 2$, $\gamma=\log_2 3$,
$h(u)=-u\log u-(1-u)\log(1-u)$, with $0\log 0=0$, and
$$
 F(p)=(1-p)h(\alpha/(1-p)),\qquad 0\le p\le 1-\alpha .
$$
Let $\kappa$ be the unique solution of $F(p)=p$. This is
$0.30576270319\ldots$, with reciprocal $3.27051007057\ldots$.
For the stated rounded threshold, $\kappa<0.305763$ and
$3.2705\cdot0.305763<1$. See the rational verification in
[check_band.py](check_band.py).

Consider any sequence of such distinct paths with $N\to\infty$,
requiring only $\log x_0=o(N)$ in place of an upper height bound.
Choose integer $L\to\infty$, $L=o(N)$ and positions $A\ge0$
with $\limsup A/L\le1/5$. Let $I$ be a uniform date in
$[0,N)$ and $K=\lfloor x_I/2^L\rfloor$. If the proportion
of odd dates with $W$ in $[A,A+C_N]$, counted over all dates, tends
to zero for some $C_N\to\infty$, then
$$
 \limsup \frac{\log N-H(K)}{L}\le\kappa.                      \tag{1}
$$
This includes paths using many far-apart cells. The numerator is
the mean logarithm of the number of dates in the sampled cell.

To deduce the opening result take $L=\lfloor B\log N\rfloor+1$
so $H(K)=0$. Failure of the claimed uniformity would give paths
and positions for widths $j\to\infty$, with $N\ge j$ and at most
$N/j$ hits, contradicting (1).

## 2. Which raw steps need to be marked

Use the open dyadic arc of $1W$ to guarantee actual printed digits.
The circle test cited above gives fixed positive integers $D,m$ and
$\rho>0$ such that, for every real $z$,
$$
 \|Dz\|\ge1/8 \quad\Longrightarrow\quad
 \text{some }2^u3^v z\bmod 1\text{ is inside the arc with margin }>\rho,
 \quad 0\le u,v\le m .
$$
Indeed Furstenberg's topological theorem makes the closed exceptional
set of the full semigroup finite and rational. Clear its denominators
by $D$ and use compactness of the set on the left.

Suppose there are $J=o(N)$ hits. Choose an integer $R\to\infty$
so slowly that $R=o(L)$, $RJ=o(N)$ and $2R\le C_N$. Put
$b=A+2R$, $M=2^b$, and round
$$
 V_t=\lfloor (D x_t+M/2)/M\rfloor .
$$
If $[t,t+R)\subset[0,N)$ has no hit and has at least $m+1$
odd departures, then $|D x_t-MV_t|<M/8$. Indeed for each $v\le m$
the odd departure after precisely $v$ prior odd departures in
the window is at offset $s<R$ and
$$
 2^s x_{t+s}=3^v x_t+C,\qquad 0\le C<2^s 3^v .
$$
This follows by summing the contributions of the odd steps, at
distinct powers of two with coefficients at most $3^v$. Thus
$x_{t+s}/2^{b-u-s}$ differs from $2^u3^v x_t/M$ by at most
$2^{m+R-b}3^m<\rho$ eventually. All the requested $1W$ bits
are inside $[A,A+C_N]$ for large $R$. Absence of the word proves
the rounding claim, even at an even starting date.

Mark every date in the union of the following intervals, intersected
with $[0,N)$.

* Take every full $R$-window with at most $m$ odd departures.
* Take the last $R$ dates and the $R$ dates up to and including
  each hit.

Also mark the immediate predecessor of each date in this union, when
present. The resulting mark sequence has $o(N)$ changes and only
$o(N)$ marked odd dates. For the first family, a minimal subcover of
its union has multiplicity at most two, since the middle of any
three intervals sharing a point is redundant. Thus at most $2N/R$
intervals suffice, containing at most $2mN/R$ odd dates together.
The second family costs $O((J+1)R)$ dates. Adding predecessors
costs at most the number of intervals.

At each unmarked step $t$, both endpoints satisfy the rounding
claim. With $e_t=x_t\bmod2$,
$$
             2V_{t+1}=3^{e_t}V_t .
$$
Indeed the absolute value of $M$ times the integer difference
is at most $D+5M/8<M$.

## 3. Two descriptions

Pass to any subsequence along which the marked fraction tends to
$p$, the odd fraction tends to $a$, and $b/L\to\beta\le1/5$.
Then $a\ge\alpha$, since
$$
 0\le\log x_N=\log x_0+\gamma\sum_{t<N} e_t -N+O(\log N)
$$
by the harmonic sum over distinct positive odd states. In particular
$p\le1-\alpha$ because marked odd dates have negligible proportion.

Use windows starting at $I$ of length $l\le 2L$ extending to the
right, wrapping cyclically for the entropy estimates alone. At every
offset the marginal frequencies are the global ones. The mark mask
costs $o(L)$ bits of entropy by recording its first bit and the
changes, using subadditivity and $h(o(1))=o(1)$. The expected
number of runs is $o(L)$. Their individual odd counts together
cost $o(L)$ given the mask, since a mask with $r$ runs needs at
most $r\log(1+l/r)$ bits by concavity, and the same bound holds
with $r$ replaced by its mean. Here and below a cost is an entropy
upper bound, so no integer rounding of code lengths is necessary.

The parity word of length $l$ costs at most $lF(p)+o(L)$ bits.
Given the mask, upper bound the conditional entropy by the sum
over offsets conditioned on their own marks. The marked contribution
is $o(L)$, and the unmarked contribution per offset tends to
$(1-p)h(a/(1-p))\le F(p)$, since $a/(1-p)>1/2$.
A true parity word of length $L$ determines its input modulo $2^L$,
by the odd slope in the affine equation. Given $K$, it then
determines $x_I$. Thus
$$
 H(x_I\mid K)\le L F(p)+o(L).                                    \tag{2}
$$
Wraps cost $o(L)$ here and below. One records a single flag and
on the exceptional $O(L/N)$ fraction sends the $L$ low bits
directly, omitting any run equations on those exceptional windows.

For the other description send the first $b$ parity bits. They give
$x_I\bmod M$ and hence the signed rounding remainder. Use a separate
window of length $l=L-b+c_0$ at the **same** start, where $c_0$ is
a fixed integer with $2^{c_0}>D+2$. Send its mask and run counts.
On a run of length $s$ with $q$ odd departures define
$$
             k=2^s V_{t+s}-3^q V_t .
$$
For unmarked runs $k=0$. For marked runs,
$|k|\le 3\cdot 2^s3^q$ by the same affine equation and the rounding
bound $M/2$ at each endpoint, since $D\le M$. Thus all these
additional integers together cost at most $lp+o(L)$ bits. Indeed
each costs at most $s+\gamma q+3$, and the expected number of
marked odd departures and the expected number of runs are $o(L)$.

Identical records force two candidate initial high parts to coincide
modulo $2^l$. Subtract each run equation and compose to see that
$3^{q_{\rm total}}$ times their difference is divisible by $2^l$.
In one physical cell their difference has magnitude at most
$D 2^{L-b}+1<2^l$. This gives equality of the high parts, and
the remainder then recovers $x_I$. Consequently
$$
 H(x_I\mid K)\le b F(p)+(L-b)p+o(L).                              \tag{3}
$$

## 4. Optimizing

The left side of (2) and (3) is $\log N-H(K)$ by distinctness.
The derivative $F'(p)=\log(1-\alpha/(1-p))$ is negative in the
interior, so there is just one crossing $\kappa$. For
$p\ge\kappa$ use (2). For $0\le p\le\kappa$ one has
$F'(p)>-4$, using $\alpha<0.64$ and $\kappa<0.31$.
Thus $\beta F(p)+(1-\beta)p$ is increasing there for every
$\beta\le1/5$ and (3) gives the same bound. This proves (1).

## Verification boundary

[BandCode.lean](BandCode.lean) checks the exact homogeneous step
for either branch under a rounding bound and the reconstruction
from run equations, including arbitrary translated cells once
the difference bound is supplied. Run
`lean -DwarningAsError=true BandCode.lean` with Lean 4.36.0 and Std.
The entropy and circle arguments are written mathematics. The separate
command `python -OB check_band.py` checks the threshold with rational
intervals and tests reconstruction on 12,288 inputs.
