# A logarithmic resonance on the ordinary basin of 5

**PROPOSED, conditional on joint mixing and a fixed unit atom floor.**
The high-frequency comparison in [Frequency](../bridge/FREQUENCY.md)
must retain its depth dependence. A macroscopic logarithmic peak
alone is possible on a family known to reach 1. Here the label
varies with the frequency and is only approximately invariant.
Both qualifications matter for using [Harmonic](HARMONIC.md).

## 1. Statement

Fix a positive odd nonperiodic target z prime to three, for example
$z=5$ with $S(5)=1$. Use the next-odd map S, and write $j(x)$ for
the number of odd steps to z, if attained. For odd x that reach z put
$$
  H^{[z]}(x)=z\,2^{T_{j(x)}(x)}3^{-j(x)}\ge x,\qquad
  g_t(x)=\left(\frac{x}{H^{[z]}(x)}\right)^{1+it},
$$
where T with a subscript denotes cumulative halvings.
Off the predecessor set put $g_t(x)=0$. Extend to all x by
$H^{[z]}(2^r x)=2^r H^{[z]}(x)$ on this set and $g_t(2^r x)=g_t(x)$.
For the shortcut map T and all $x\ne z$,
$$
    |g_t(x)|\le1,\qquad
    |g_t(x)-g_t(Tx)|\le (1+|t|)/(3x).                           \tag{1}
$$
Indeed at odd departures the ratio on the support is
$(3x/(3x+1))^{1+it}$. The single stopping defect at z has size one.

Write $\alpha=\log_2 3$, $d=2-\alpha$. Take any $q\to\infty$ and
integers $b_q$ with $|q\alpha-b_q|\le 1/q$. As in Frequency, put
$$
  t=\frac{2\pi(2q-b_q)}{\log(4/3)},\quad
  \theta=t\log2-2\pi q,\quad
  m=\frac{3^{it}}{2^{1+it}-1},\quad N=q^2 .
$$
Then $\theta=O(1/q)$ and $m=1-\theta^2+O(q^{-3})$.
For any fixed $0<a<b$,
$$
 \boxed{\quad
 \frac{z^{1+it}}N\sum_{2^{aN}<x\le 2^{bN}}
                  \frac{g_t(x)}{x^{1+it}}
   =\frac{2h(z)}N\sum_{aN/d<j\le bN/d}m^j+o(1).\quad}             \tag{2}
$$
The sum here includes **all** positive integers. The constant $h(z)$
is the fixed-target trace in [Trace §2](../bridge/TRACE.md).
The right side has real part bounded below by a positive constant
when $h(z)>0$, since the phases are uniformly $O(1/q)$ and the
moduli stay bounded below over the displayed range. We use (J)
from [Source](../bridge/SOURCE.md) for the formula, and the fixed
unit lower bound cited in [Clock](../bridge/CLOCK.md) for positivity.

## 2. Proof

Use $Q_{j,z}$ and $\pi_j$ as in Trace. Let $M_0=\delta_0$ and
$M_i=zD_{i-1,z}$ for $i\ge1$ with D the signed discrepancy of
[Charge](../bridge/CHARGE.md). Then
$$
  Q_{j,z}=\sum_{i=0}^j M_i*\pi_{j-i},\qquad
  \sum_i\|M_i\|_1<\infty,\qquad \sum_{i,v} M_i(v)=h(z).
$$
Here we use Trace (2), (4) and (5). For any $(i,v)$ in the support,
$$
                      v-i\alpha\ge -\log_2 z-\alpha .
$$
For $Q_{i,z}$ this follows from $H_i(x)\ge x\ge1$. For
$\pi_1*Q_{i-1,z}$ one extra positive halving suffices with the
displayed slack. This constraint matters for unbounded depths.

For $L\asymp N$, start with odd x and a single upper cutoff $2^L$.
We can cut by $H^{[z]}(x)\le2^L$ instead at total absolute cost
at most one before the prefactor, since each changed summand is
bounded by $2^{-L}$. Each such start occurs at just one depth by
nonperiodicity. The resulting sum multiplied by $z^{1+it}$ is
$$
      \sum_{j\ge0}\sum_{s-j\alpha\le L-\log_2 z}
            Q_{j,z}(s)\exp(it(j\log3-s\log2)).                  \tag{3}
$$
For a fixed cell $(i,v)$ in the convolution, write $j=i+k$.
Apart from its own phase and mass, the inner expression is
$$
   \sum_{k\ge0}\mathbb E\left[
     e^{it(k\log3-V_k\log2)}
     {\bf1}_{V_k-\alpha k\le L-\log_2 z-v+i\alpha}\right],
$$
where $V_k$ has law $\pi_k$ and mean $2k$. Uniformly on the support
the cutoff on the right is at most $L+\alpha$. The sum of expected
absolute values is $O(1+L)$ by the geometric Chernoff bound for
$k>2(L+\alpha)/d$. This justifies rearrangement and gives domination
after division by N.

For fixed $(i,v)$ replace the indicator by $\mathbf1_{k\le L/d}$ at
cost $o(N)$ in the sum. The window $|dk-L|\le N^{2/3}$ has
$o(N)$ terms. Outside the window and up to $2(L+\alpha)/d$,
Chebyshev with $\operatorname{Var}V_k=2k$ gives $O(N^{-1/3})$
per term. The remaining tail is exponentially small. The expectation
of the unrestricted phase is $m^k$. The phase of the fixed cell
tends to one because $t\log3-2\pi b_q=2\theta$. Summing first over
a finite set and using the uniform bound on the rest gives (3)
equal to
$$
                       h(z)\sum_{k\le L/d}m^k+o(N).
$$
For all starts, first group by the initial power $2^r$ removed.
The odd cutoff becomes $L-r$ and the phase factor is $2^{-r(1+it)}$.
Fixed r changes only $O_r(1)$ terms in the main sum. Domination
by $O_z(2^{-r}(1+L))$ follows even from $|g_t|\le1$.
The limiting sum of the factors is two. Taking the difference
of the two cutoffs proves (2).

## 3. What is tested

At $z=5$ this peak comes entirely from converging launches. A
bound for every family obeying (1) that forces the normalized
sum to vanish would be false under the stated inputs. The calculation
does not provide such a peak for a fixed invariant label. It also
stops the correction at z. If the correction were continued to
a late common depth, the extra visits to 1 would change its modulus.
See [Target](../bridge/TARGET.md) for the resulting temporal distinction.
