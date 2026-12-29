# Peaks after the supply of independent bits

**Explore · PROPOSED.** [Beyond](Beyond.md) extends the peak
range via the later omission argument. This shorter test at
$1.9k$ can be read separately.
 Let $T$ halve even arguments and send
odd $x$ to $(3x+1)/2$. Use logs base two. Take a progression
$$
          x=u+D z,\quad 0\le z<2^k,\qquad u,D\ge1
$$
where $D$ is odd, supported on a fixed finite set of primes,
$D\le 2^{Ck}$ with fixed $C$. In particular one can take a
translated interval, with no bound on its location.

## Late-peak estimate

Fix $a>0$ and sample the progression uniformly. For
$0\le v\le .0702$ we have
$$
 \Pr\left(\exists j\ge k:\ T^j x\ge 2^{v k}x,\
              T^i x\ge a x\ (0\le i\le j)\right)
                               \ll_a 2^{-(v+.000005)k}.           \tag{1}
$$
Constants also depend on the stride hypotheses. The same bound
holds if either threshold is changed by a fixed positive factor
independent of $k$, as is clear from the proof. Another conclusion
we will use is
$$
 \Pr(T^i x\ge a x\ \forall\, i\le\lfloor1.9k\rfloor)
                             \ll_a 2^{-.070205k}.                 \tag{2}
$$
Both follow from the source-word bound in [Tilt](../tilted-compression/Tilt.md).
Its stated exponent uses less of the available margin.
The estimates include all late dates at once, without a
finite upper time cutoff in (1). The implicit constants are
ineffective. We do not know how often an individual large
orbit can repeat such a climb.

## 1. A possible large family

Remove the starts smaller than $2^{k/2}$ at cost $O(2^{-k/2})$.
Put $S_i=\gamma J_i-i$ with $\gamma=\log 3$ and $J_i$
the odd count. On any segment through $j\le1.9k$ with
all earlier states at least $a x$,
$$
              0\le\log(T^jx/x)-S_j\ll_a k2^{-k/2}.
$$
Suppose the bound in (1) fails. Along a sequence $k\to\infty$
we can keep a family of size at least $2^{(1-w)k-o(k)}$
where $v$ now denotes a subsequential limit of the exponents
and $w=v+.000005$. For (2) take $v=.0702$. All the first $k$
steps have $S_i\ge-O_a(1)$. Use the same common-profile
restriction and orders of limits as in Tilt §§2–4. In particular
the entropy of the first $k$ letters divided by $k$ is at
least $1-w-o(1)$ since $D$ is odd. The endpoint excess
$V=\lim S_k/k$ satisfies
$$
       0\le V\le(w-.05)/.487<.042
$$
by the cross entropy at $1/\gamma$. If the upper bound is
negative we are done. The maximum suffix excess of this first
word is at most $.042k$ for large $k$.

Use the table, $A,P_2$, observation $f$ and
$t=\lceil(A+l^{-1/2})k\rceil$ from Tilt. In particular
$.11<A<.89$ and $k+t\le1.9k$ at the relevant stage.
Set $b=31/20,\ p_f=.623,\ L_f=L_{p_f}(0),\ m_f=m_{p_f}$.
The arithmetic lower bound Tilt (2) gives
$$
   H(f)/k\ge A-C_0-o(1),\qquad
   C_0=P_2+b(\langle L_p(v_{\rm part})\rangle-1+w).
$$
We use $v_{\rm part}$ for the slopes in that table.
The affine bounds in Tilt §4, **before** the tolerance cost,
give by rearrangement
$$
   C_0\le (1-L_f) A-m_f V + b(w-.070219)+o(1).                  \tag{3}
$$
All errors here use $k$, number of parts, then $l$ going to
infinity. This reuse is uniform over the retained families.
The constants $1-L_f<.051$ and $.45<m_f<.5$ follow from the
log enclosures in [check.py](../tilted-compression/check.py)
or from the series in [constants.py](constants.py).

## 2. Two ways to pay for the future

The middle state is specified by its next $t$ parities modulo
$2^t$. As in Tilt, they determine the observation with only
$O(\log k)$ bits of quotient information, regardless of the
translation. The future words in the family are contained in
the following union.

* If the floor holds through $k+t$, then
  $S_{k+t}-S_k\ge -Vk-o(k)$. Cross entropy at $p_f$ bounds
  the log count divided by $k$ by
  $L_f A+m_f V+o(1)$, as in Tilt (3).
* Otherwise a required peak must have occurred in $[k,k+t]$
  before the floor failed. The future word has some prefix
  with excess at least $(v-V)k-o(k)$. Under the counting
  measure of **all** fair $t$-bit words, two to the power
  of prefix excess is a nonnegative mean-one martingale,
  since $(1/2+3/2)/2=1$. Its maximal inequality bounds the
  log count divided by $k$ by $A-v+V+o(1)$.

This use of the martingale counts possible future words.
It assumes no independence in the actual future. For (2) the
first case alone suffices. The entropy upper bound is the
larger log count plus negligible terms. The first is strictly
below the lower bound by (3), since $w\le.070205$. The second
is also strictly below, since
$$
  C_0+V-v
   \le .051\cdot .89+.55\cdot .042
             +1.55(v+.000005-.070219)-v+o(1)<-.0016
$$
for $v\le.0702$ at large parameters. This proves both estimates.

[Peak](Peak.md) gives the resulting excursion law.
[Landing](Landing.md) uses the same saving at a fixed floor.
