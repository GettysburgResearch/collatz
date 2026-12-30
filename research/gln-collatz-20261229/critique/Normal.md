# Almost sure binary normality from positive parity entropy

**Explore · PROPOSED.** On $\mathbb Z_2$ use the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$. For a binary integer W, write
$W/2^m\bmod1$ for the image on the circle obtained by taking
the residue modulo $2^m$ before division.

**Theorem.** For any ergodic T-invariant probability measure
$\mu$ of positive entropy, $\mu$-almost every W is normal
in base two. More precisely
$$
      \boxed{\qquad
       \frac1L\sum_{m=1}^L\delta_{W/2^m\bmod1}
                         \Longrightarrow \operatorname{Leb}
                    \quad\text{almost surely.}\qquad}           \tag{C109}
$$
Equivalently every binary word of length r in the digits
of W, read from low to high, has limiting frequency $2^{-r}$.
Indeed the word read in reverse order specifies the cell of
the circle with those r initial digits, using half-open
dyadic intervals. The conclusion also applies to mixtures
of ergodic measures with positive entropy.

The question comes from [PR 266, Columns §3][columns] and
its discussion of [rStation 170][170]. A Haar component
in spatial windows is compatible with a critical odd
frequency. Here we prove full spatial equidistribution
sample by sample for a fixed ergodic law of positive parity
entropy. We need neither a mixing assumption nor a theorem
about measures invariant under two multipliers. We do
**not** obtain (C109) on a moving sequence of finite orbits
from a positive lower bound on the entropy of their limits.
Such a bound alone allows components of zero entropy.

## 1. Good positions in the two-sided process

Work in the two-sided stationary extension of the parity
process as in [Flattening §2](Flattening.md). Write
$\theta$ for the time shift, $W_s=W\circ\theta^s$,
$e_s=W_s\bmod2$, and $\mathcal F_s=\sigma(e_i:i<s)$.
Then $TW_s=W_{s+1}$ almost surely. A prefix of m parity
bits determines $W\bmod2^m$ bijectively.

Fix $0<c<h$, where h is the entropy rate in bits.
Let $p_i$ denote the conditional probability of the
realized symbol at time i given $\mathcal F_i$. Use
stationary versions. For each $k\ge1$ the conditional
probability of the realized k-block ending just before
time m, given $\mathcal F_{m-k}$, is
$$
                   p_{m-k}\cdots p_{m-1}
$$
almost surely by the chain rule. This statement concerns
the probabilities of the particular realized blocks,
including their dependence on the past.

Choose a fixed $k_0\ge3$. At each time m let $b_m$ be
one if
$$
         p_{m-k}\cdots p_{m-1}\le 2^{-ck}
                         \qquad\text{for all } k\ge k_0,          \tag{C110}
$$
and zero otherwise. These indicators are stationary,
$b_m=b_0\circ\theta^m$. The backward ergodic theorem
applied to $-\log_2 p_i$ gives
$\Pr(b_0=0)\to0$ as $k_0\to\infty$.

The use of the **ending** position in (C110) will keep
stationarity in a summation by parts. At the same time it
lets us remove large conditional atoms in a finite Fourier
estimate. There is no need for a rate in the ergodic theorem.

## 2. An identity for differences of positions

Put $\mathrm e(u)=\exp(2\pi i u)$. Fix an odd nonzero
integer a. For $d\ge1$ put $A=a(2^d-1)$. With this d
held fixed, define for $m\ge d$, $j\ge0$,
$$
 \begin{aligned}
     Z_{m,j}&=\mathrm e(A3^j W/2^m),\\
     U_{m,j}&=\mathbb E\, b_m b_{m-d}Z_{m,j},\\
     V_{m,j}&=\mathbb E\, e_0 b_m b_{m-d}Z_{m,j}.
 \end{aligned}
$$
By stationarity $U_{m-1,j}$ is the expectation of
$b_m b_{m-d}\mathrm e(A3^j TW/2^{m-1})$.
Since $2TW=3^{e_0}W+e_0$, for $m>d$ we obtain
$$
      U_{m,j}-U_{m-1,j}
             =V_{m,j}-V_{m,j+1}+O(|A|3^j2^{-m}).                \tag{C111}
$$
The two weights moved exactly one step forward. They are
unchanged between the two expectations after applying
stationarity. This works even though they depend on W
and its entire past.

For $k\ge k_0$ put $K=2^{k-2}$, the order of three
modulo $2^k$. For $m>k$, $m\ge d$, we have
$$
           \frac1K\sum_{j=1}^{K}|V_{m,j}|
                           \le 2\cdot 2^{-ck/2}.                 \tag{C112}
$$
To see this condition on $\mathcal F_{m-k}$. This fixes
$e_0$ and the low $m-k$ digits of W. On the k further
digits, viewed as a residue $v\bmod2^k$, take the
conditional subprobability with weight $e_0 b_m b_{m-d}$.
Every v corresponds to just one k-block of parity bits.
For an atom of positive weight the conditional probability
of this block is at most $2^{-ck}$ by (C110). Indeed
given the past that probability is a specified function
of the block, and blocks violating the bound receive
zero weight. The other indicators only decrease the mass.

Thus the sum of squares of the weighted probabilities
is at most $2^{-ck}$. In the conditional expectations
the fixed low digits contribute phases of modulus one,
and the sampled frequencies $A3^j\bmod2^k$ are distinct.
Parseval and Cauchy–Schwarz give the bound
$(2^k 2^{-ck}/K)^{1/2}$ on the mean absolute value.
Average over the past to get (C112).

## 3. A second moment

Sum (C111) for $0\le j<t$ and over a consecutive
interval I of m with $m\ge d+2K+k$, $1\le t\le K$.
The endpoints of the U sum cost at most $2t$. The sum
of errors is
$O(|a|3^K2^{-2K})=O_a(1)$ by $|A|\le |a|2^d$.
Consequently
$$
       \left|\sum_{m\in I}V_{m,0}-\sum_{m\in I}V_{m,t}\right|
                        \le 2t+O_a(1).
$$
Average over t and use (C112). Allowing for the first
$2K+k$ possible terms gives, uniformly in $1\le d<L$,
$$
       \left|\sum_{m=d+1}^{L}V_{m,0}\right|
                    \ll_a L\,2^{-ck/2}+K+k .                    \tag{C113}
$$
The same estimate holds if an arbitrary common
nonnegative integer is added to the two endpoints of
the m interval.

Define
$$
            S_L=\frac1L\sum_{m=1}^L b_m\mathrm e(aW/2^m).
$$
In $\mathbb E e_0|S_L|^2$ the off-diagonal terms at
separation d are the sum on the left of (C113) and
its conjugate, divided by $L^2$. The diagonal contributes
at most $1/L$. Thus
$$
        \mathbb E\,e_0 |S_L|^2
            \ll_a 2^{-ck/2}+(K+k)/L
            \ll_{a,c} L^{-c/4},                                 \tag{C114}
$$
where $k=\lfloor (\log_2 L)/2\rfloor$ in the last bound,
for L large enough that $k\ge k_0$. This estimates a
truncated average. No power rate for the original average
is asserted.

## 4. Removal of the truncation

Take an integer $D>4/c$ and use (C114) along $L=n^D$.
The sum of the second moments is finite. Hence on
$\{e_0=1\}$ one has $S_L\to0$ almost surely along
this sequence. Since successive lengths have ratio
tending to one and summands are bounded by one, the
same holds along all lengths.

Intersect these almost sure conclusions for the
countably many $k_0$ and odd a. The difference after
removing $b_m$ has limsup at most $\Pr(b_0=0)$ by
the forward ergodic theorem. Let $k_0\to\infty$.
For even nonzero a, removing its power of two amounts
to shifting the height index by a fixed number. This
proves (C109) on the odd event by Fourier approximation.

Finally for almost every two-sided sample some date
$s\le0$ is odd since positive entropy implies a positive
odd probability. The result on the odd event holds
simultaneously at all such dates by stationarity.
Normality passes from W to TW, since
$$
      \mathrm e(aTW/2^m)
       =\mathrm e(a3^{e_0}W/2^{m+1})\,
                              \mathrm e(a e_0/2^{m+1}).
$$
The last factor tends to one, the first uses a fixed
nonzero integer frequency, and a shift of one level
does not affect the Cesàro limit. This proves (C109)
on the whole space and hence on the original marginal.

## 5. Scope

For instance one may take independent parity bits with
any fixed bias strictly between zero and one. The theorem
makes the binary digits of the decoded integer normal
almost surely even at a critical or supercritical parity
bias. The ordinary positive integers themselves have
eventually zero digits, so the result has no immediate
implication for their individual trajectories. A weak
limit in the binary integers of a sequence of ordinary
integers can give full weight to normal points.

For a stationary law without ergodicity, the argument
applies component by component. It gives no normality
claim on a component of zero entropy, even if the
entropy of the mixture is positive. The unproved issue
of which components an ordinary escape can generate
remains.

[columns]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/orbit-sums/Columns.md
[170]: https://rstation.ai/problems/collatz/papers/170

## 6. The parity word seen at the same position

There is a joint version. For any fixed bounded measurable
f of the entire two-sided parity sequence $\omega$, and
any continuous function g on the circle, almost surely
$$
  \frac1L\sum_{m=1}^L f(\theta^m\omega)g(W/2^m)
                  \longrightarrow \mathbb E f\int g\,d\operatorname{Leb}.
                                                                    \tag{C115}
$$
In particular the binary digits and the parity letters
at matching positions have limiting product frequencies
for every pair of finite patterns.

It suffices to use $|f|\le1$. In (C111)–(C114) multiply
$b_m$ by $f\circ\theta^m$ and $b_{m-d}$ by the complex
conjugate of $f\circ\theta^{m-d}$. The weights are still
stationary translates. In (C112) the resulting complex
conditional masses have absolute values bounded by the
old positive masses, so the proof still applies. For
$a\ne0$ even we may also apply (C112) with the factor on
the right increased by $2^{v_2(a)/2}$ once $k>v_2(a)+2$.
Indeed multiplication by A modulo $2^k$ has fibers of
size $2^{v_2(a)}$ on the full residue group, so this
bounds the repetition of frequencies prior to taking
square roots.

This proves the nonzero-frequency conclusion on the odd
event. Propagate through T as in §4, observing that
$f\circ\theta^m$ for the shifted sample is exactly
$f\circ\theta^{m+1}$ for the original one. For zero
frequency use the ergodic theorem. Approximate g by
trigonometric polynomials. The exceptional null set
can depend on f. Taking the countable family of cylinder
indicators gives the claimed product frequencies.
No assertion is made for data of growing length that can
recover the digits from the parity sequence.

See [Moving](Moving.md) for a finite-trajectory variant
with a possible entropy loss.
