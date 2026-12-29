# High frequencies in the leading mantissas of a single trajectory

**Explore · PROPOSED.** This is a deterministic statement on a
single segment of ordinary positive odd Collatz iterates. Write
$2^{a_i} x_{i+1}=3x_i+1$, $x_i$ odd, $a_i\ge1$.
Put $\theta_i=\{\log_2 x_i\}$, $m_i=2^{\theta_i}\in[1,2)$ and
$e(y)=\exp(2\pi i y)$. Time counts **odd** departures.

## 1. Result

Fix $0<a<b$ and $\eta>0$. Suppose a segment $x_0,\ldots,x_{N-1}$
has at most $N^{1-\eta}$ values below $N^{b+\eta}$, counting with
multiplicities. Then for some $c=c(a,b,\eta)>0$ we have
$$
 \sup_{J,I,\xi,P}
  \left|\frac1N\sum_{\substack{i\in J\\ \theta_i\in I}}
                    e(\xi m_i+P(i))\right| \ll N^{-c}             \tag{1}
$$
where $J\subset[0,N)$ and $I\subset[0,1)$ are intervals, and
$N^a\le|\xi|\le N^b$ is **real**. One can take any polynomial $P$
of bounded fixed degree, allowing $c$ and the implied constant
to depend on that bound. Also
$$
 \sup_{J,I}\left|
   \frac{\#\{i\in J:\theta_i\in I\}}N-\frac{|J\cap\mathbb Z|}N |I|
            \right|\ll N^{-c}.                                   \tag{2}
$$
For $b<50/47=1.06382978\ldots$ the hypothesis with some $\eta>0$
is automatic on **any segment of distinct states** by
[interval compression](../compression/Compression.md):
take $.94(b+\eta)<1-\eta$. For $b<1$ mere distinctness
suffices by counting. No constraint is placed on the maximum.
For example the result concerns initial segments of a fixed escape
and one lap of any growing primitive cycle. On a segment entirely
above $N^B$ one can use any $b<B$, even when $B$ is large.

The logarithmic rotation is a standard ingredient of leading-digit
results, e.g. [rStation 203][203]. The point here is to handle
oscillations with **polynomially large frequency** in the mantissa,
including frequencies larger than the number of sampled states.
We use short progressions in time on which the rotation advances by
a small signed step. The resulting phase is exponential on each strip
between wraps. See [Digits](Digits.md) for the binary laws.

## 2. Short progressions

Put $\beta=\log_2 3-1$. We need only
$\|q\beta\|_{\mathbb R/\mathbb Z}\gg q^{-D}$ for some finite
absolute $D\ge1$. This follows, for example, from the logarithmic
form estimate quoted in [Orbits §3](../cycle-count-dec29/Orbits.md).
Choose a fixed $\sigma>0$ sufficiently small that
$(D+1)\sigma<\min(\eta,1)/4$.
By the pigeonhole principle there are integers $1\le q\le N^\sigma$
and $p$ with
$$
   d=q\beta-p,\qquad N^{-D\sigma}\ll |d|\ll N^{-\sigma}.
$$
Take $L=\lfloor1/|d|\rfloor$. Split each residue class of dates
modulo $q$ into runs of $L$ consecutive terms in that class,
discarding at most $q L$ dates for the remainders. The enclosing
ordinary-time intervals of these runs have length at most $qL$.
Discard every run whose enclosing interval contains a low state.
The number of dates discarded for this reason is at most
$O(qL)N^{1-\eta}$ since all such dates lie within $qL$ of a
low state. These costs are power savings.

On a remaining run, writing the dates as $i+jq$ for $0\le j<L$,
we have
$$
  \theta_{i+jq}=\theta_i+jd+O(qL N^{-b-\eta})\pmod1 .              \tag{3}
$$
This follows by summing the exact phase increments
$\beta+\log_2(1+1/(3x_t))$. The error is a power smaller
than $N^{-b}$. The reference points cover all but $O(1/L)$
of a turn with spacing $|d|\asymp1/L$. Thus (2) follows by
counting, with at most two partial runs per residue class
at the endpoints of $J$. For (1) a time restriction cuts to
a subinterval in $j$. Replacing the phases in the mantissa
and in the angular restriction costs a power saving by (3),
since only $O(1+L qL N^{-b-\eta})$ points of a run can be near
any fixed cut, including the wrap. Split the remaining reference
range at its wrap and the endpoints of $I$.

## 3. Oscillation inside a run

The resulting sum on any one piece has phase
$$
      F(j)=\xi 2^{\theta_i+jd-r}+P(i+jq)
$$
with constant integer $r$ chosen so the linear exponent lies
in $[0,1]$. We give a differencing argument to specify the
range of frequencies. For every integer $l>\deg P$,
$|F^{(l)}|\asymp_l|\xi|L^{-l}$ with constant sign.
Choose a fixed $l\ge3$ above the degree and so large that
$L^{(l-2)/2}\ge N^b$. Put $h=l-2$, $Z=|\xi|$,
$B=\min(Z^{1/2},L)$ and
$$
                   H=\lfloor L(B/Z)^{1/h}\rfloor .
$$
Then $L^{1/2}\ll H\le L$ and $B$ grows at least as a fixed
positive power of $N$. By $h$ applications of van der Corput differencing
and Cauchy–Schwarz, the $2^h$-th power of the absolute sum
normalized by $L$ is at most
$$
 \ll_h H^{-1}+
   H^{-h}\sum_{1\le r_1,\ldots,r_h\le H}
      \frac1L\left|\sum_{j\in J_{\mathbf r}}
                   e(\Delta_{r_h}\cdots\Delta_{r_1}F(j))\right|.
$$
Here $\Delta_r F(j)=F(j+r)-F(j)$, and $J_{\mathbf r}$ is the
intersection keeping all translates in the original interval.
One can pad to length $L$ with zeros at each application.
Tuples with some $r_i<H B^{-1/(2h)}$ contribute
$O_h(B^{-1/(2h)})$. For the others the second derivative of the
differenced phase has constant sign and size comparable, within
fixed factors, to $Y/L^2$ with
$$
      Y= Z\prod_{i=1}^h(r_i/L),\qquad
                  B^{1/2}\ll_h Y\le B\le L .
$$
These estimates follow by
integration of $F^{(l)}$ on the box of differences.
The [second derivative estimate][vdc] bounds the last normalized
sum by $O_h(\sqrt Y/L+1/\sqrt Y)$, a power saving in $N$.
This proves (1) uniformly, including incomplete pieces and arbitrary
polynomial coefficients.

[203]: https://rstation.ai/problems/collatz/papers/203
[vdc]: https://people.math.harvard.edu/~elkies/M229.19/vdc.pdf
