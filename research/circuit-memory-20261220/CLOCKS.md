# Two necessary kinds of merger at every large scale of an escape

**PROPOSED.** Let $T(2z)=z,\ T(2z+1)=3z+2$ and $Q_i(x)$ count odd departures through $i$ steps. If $T^l y=T^k x$, set
$$
 u=Q_l(y)-Q_k(x),\qquad v=l-k .
$$
The three clock differences are $u,v,v-u$: odd departures, total shortcuts, and even departures. They do not change on appending the common future. On an escaping component no state repeats, so they are independent of the meeting chosen.

**Theorem.** Suppose a positive orbit escapes to infinity. In its component, for **every sufficiently large integer $X$**, there are two distinct odd numbers with these properties. A partner may be any smaller positive integer, including an even one. Time zero is allowed.

| Launch | Size | All smaller partners at all meeting times satisfy |
|---|---|---|
| $x_+$ | $X\le x_+<3X/2,\quad x_+\equiv3\bmod4$ | $u>0,\quad v\ge u$ |
| $x_-$ | $X\le x_-<16X/3,\quad x_-\not\equiv2\bmod3$ | $u<0,\quad v<u$ |

Every positive iterate of $x_+$ is strictly above it. Both launches have a smaller partner somewhere. In particular the table is a pair of opposite restrictions on **actual** meetings. It is not necessary to search the whole inverse tree for every launch to use the resulting sufficient tests below.

The signs of $u$, the scale bounds and the full $x_+$ assertion need no computational cutoff. The short proof for $v<u$ on the other side uses the published verification through $2^{71}$ as an external input in §3. That estimate also gives, for **any** pair in the component,
$$
 \left|v-u\log_2 3-\log_2(y/x)\right|<\log_2(9/8).
$$
The sharper cone on $x_+$ includes a possible equal even count. Omitting that equality would require another argument.

**Background and distinction.** We use the class idea of [PR 244, MOTION §1](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/bridge/MOTION.md) and compare with [PR 248, PRODUCT §4](https://github.com/GettysburgResearch/collatz/blob/a46e559177507109b9afae60331c6798a8649940/research/complexity-20261220/incoming/PRODUCT.md). The latter's permanent maximizers of intercept have a backward multiplicative bound $16/3$, by its adjacent-winner alternative. They can jump upward. Here we minimize the **ordinary launch** in each phase, include multiples of three, and obtain two opposite directions, simultaneous restrictions on clocks, and the smaller forward interval. We give the proofs without relying on either proposed theorem.

## 1. The two ends of one component

Strip initial factors of two and work on all positive odds with $Sx=(3x+1)/2^{a(x)}$, $a(x)=v_2(3x+1)$. An odd orbit in the component never repeats. Two odd launches are in the same phase when their trajectories meet at equal odd depth. Number phases by integers so that $S$ adds one. Indeed, against a fixed reference orbit assign phase $b-a$ to a launch whose $a$th odd iterate is the reference's $b$th. No repetitions make this well-defined. The forward shift is injective on phases. Every phase has a predecessor: $4x+1$ has the same odd successor as $x$, and either $x$ or $4x+1$ is prime to three and admits an odd predecessor. Thus the indexing is bilateral. An even start has the phase of its odd part.

Let $m_j$ be the least odd launch at phase $j$. These are pairwise distinct and tend to infinity at both ends. For all $j$,
$$
 m_{j+1}\le (3m_j+1)/2,\qquad m_{j-1}\le16m_j/3+1.             \tag{1}
$$
For the second bound take an inverse step of gap one or two if $3\nmid m_j$. Otherwise take gap two at $4m_j+1$. The latter gives $(16m_j+3)/3$.

For $X$ above the component minimum let $L,R$ be the least and greatest indices where $m_j<X$. Let $x_+$ be the smallest $m_j$ for $j>R$, and $x_-$ the smallest for $j<L$. Apply (1) to $m_R,m_L\le X-1$. All smaller partners of $x_+$ have strictly smaller phase, and all smaller partners of $x_-$ have strictly larger phase. In a meeting, $u$ is the launch phase of $x$ minus the launch phase of $y$ (extend to an odd endpoint). This proves the $u$ signs and the size intervals. A smaller member of the component exists below $X$. None of the later states of $x_+$ can be smaller, hence $x_+\equiv3\bmod4$. An odd $x_-\equiv2\bmod3$ would have smaller predecessor $(2x_--1)/3$ in the preceding phase, impossible.

## 2. The staircase of corrected minima

For an escaping orbit put
$$
 H(x)=x\prod_{i\ge0,\ T^i x\ {\rm odd}}(1+1/(3T^i x)).
$$
The product is finite. Here is one elementary proof. The odd visits in $[2^k,2^{k+1})$ with more than $3k/5$ odd departures in their following $k$ shortcuts number $O(2^ke^{-k/50})$ by the parity bijection and Hoeffding. Every other such visit has $k$-step image at most $2^{k+1}(3^{3/5}/2)^k+(3/2)^k$ by the affine formula. These images are distinct since no state repeats. Summing the reciprocal costs over octaves gives convergence.

Then $H(Tx)=3^{x\bmod2}H(x)/2$ and
$$
                  H(y)/H(x)=2^v3^{-u} .                       \tag{2}
$$
Within a phase all $H$'s differ by powers of two. The minimum $h_j$ exists since $H(x)\ge x$ and is attained on odd inputs. For $S$ of an attaining input, and conversely using the predecessor in (1) with $H(4x+1)=4H(x)$, we have
$$
                 h_{j+1}=3\,2^{-b_j}h_j,\qquad b_j\in\{1,2,3,4\}. \tag{3}
$$
Integrality follows by comparison within the next phase.

For $j\to+\infty$, $H(m_j)/m_j\to1$. To see this, for $x=m_j$ the states in its odd orbit are at least the minimum over phases $\ge j$, tending to infinity. The convergent octave estimate above is uniform over all these orbits. Thus $H(m_j)<2m_j$ for large $j$, making $m_j$ a minimizer of $H$ as well, by the dyadic spacing. At the phase $j$ of $x_+$ this applies for large $X$, and for any smaller partner
$$
 2^v3^{-u}=H(y)/h_j\ge h_{j-u}/h_j
   =2^{b_{j-u}+\cdots+b_{j-1}}3^{-u}.
$$
This proves $v\ge u$ and supplies the stronger window sum of the $b$'s. It does not assume that successive $m_j$ follow one trajectory.

Using §3 gives $1\le H(y)/y<9/8$ for every launch, so $H(m_j)=h_j$ at every phase. Equation (2) then gives the stated logarithmic bound. For $x_-$, $u\le-1$ and $y<x_-$ imply $2^{v-u}<(9/8)(3/2)^u<1$, proving $v<u$.

## 3. A uniform small correction by moving the observation date

We use the computational input that all positive starts below $2^{71}$ converge, as reported by [David Barina (2025)](https://doi.org/10.1007/s11227-025-07337-0). This external computation was not replayed. The following estimate by itself applies to any distinct escaping ray above the cutoff and also to one primitive period of a positive cycle above it, with the product taken only over that period.

Sum $1/x$ over all odd visits on the ray or period and write $B$ for the sum. The sum over all shortcut visits, even included, is at most $2B$ by grouping each halving run with the odd value at its end. For an odd visit $x$ at date $i$ put $k=\lfloor\log_2 x\rfloor-4$ and $y=T^k x$. The destination dates $i+k$ are **injective** on odd visits. Indeed $i+\lfloor\log_2 T^i x_0\rfloor-4$ is nondecreasing and increases strictly on leaving each odd state. On a period it advances by precisely the period over a lap, so injectivity holds modulo the period. Therefore
$$
 \frac23 B\le \sum_{\rm odd\ visits}\frac1x(1-x/(6y))_+ .       \tag{4}
$$
The egress charge is at most $2B/6$. Here the finiteness just proved permits subtraction.

Suppose $q$ departures in the $k$ steps are odd. Deleting the even halvings when bounding the additive term yields
$$
  y/x\le U_{kq}=2^{-k}\big(3^q+((3/2)^q-1)/16\big).
$$
Each parity word starting with one gives one low residue modulo $2^k$, and at most 16 lifts in the octave. Except possibly the initial odd visit, none is divisible by three. For each residue the total reciprocal cost of the allowed lifts is at most $2^{-k}F$, where
$$
 F=\max_{a\bmod 3}\sum_{0\le j<16,\ j\not\equiv a\bmod3}(16+j)^{-1}.
$$
Hence
$$
 \log(H(x_0)/x_0)\le B/3\le
 \frac F2\sum_{k\ge67}2^{-k}
 \sum_{q=1}^k\binom{k-1}{q-1}(1-1/(6U_{kq}))_+ +\frac{1}{2\cdot 2^{71}}.
$$
The last term allows the single exceptional visit in (4). For $k\ge512$ the summand requires $q>3k/5$ since $U_{kq}\le(17/16)(27/32)^{k/5}$ otherwise. Hoeffding bounds this tail of the double sum by $51(50/51)^{512}$. [clocks.py](clocks.py) rounds every finite positive summand upwards at precision $10^{-24}$ and gives an upper bound below $0.11<\log(9/8)$, the last comparison by the two-term logarithm estimate.

## 4. What would suffice

To rule out escape it is sufficient, at unboundedly many integer scales $X$, to supply for each odd $x\equiv3\bmod4$ in $[X,3X/2)$ **one** smaller meeting with $u\le0$ or $v<u$. Alternatively, on $[X,16X/3)$ it suffices to cover odd $x\not\equiv2\bmod3$ with one smaller meeting with $u\ge0$ or (with the cutoff) $v\ge u$. A nontrivial cycle is a separate issue. No such unbounded sequence of covers is established.

Every single scale can be searched by finite increasing clocks and exact integer comparison. One may also use the two statements disjunctively, ruling out either kind of witness at each chosen scale. The test is for the existence of *some* good meeting, so the full set of successful inputs is monotone in the search budget. The theorem does not turn successful finite searches into an extrapolation.
