# Changing a single odd count separates escape from every finite cycle

**21 December 2026 · PROPOSED, SOURCE-QUALIFIED.** This is a written argument on ordinary positive integers. It uses [PR 251, Flux (1)–(3),(7), §5][flux], [Concentration (1)][conc] and [Ballot §§2–3][ballot] at a fixed head. In particular it inherits their use of the translated comparison and natural means from [PR 248, Renewal][renew]. It requires the incoming error before the local limit is taken. An additive local limit by itself would lose the derivative below.

## 1. Two finite tables

Take $T(2z)=z,\ T(2z+1)=3z+2$. For a word of length $t$ put $b_i=2Q_i-i$ with $Q_i$ the number of ones among its first $i$ letters. Use only words reaching $h>0$ for the **first** time at $t$. Thus $q=(t+h)/2$ is integral. From the zero-based positions $i_j$ of the ones, $1\le j\le q$, form
$$
 D=\sum_{j=1}^q 2^{i_j}3^{q-j},\quad
 x=[-3^{-q}D]_{2^t},\qquad
 z=(3^q x+D)/2^t .
$$
Brackets take the least nonnegative residue. The parity bijection gives $1\le x<2^t$ and $z=T^t x$. Give address $z$ mass $1/x$, summing on coincidences. Write $A(t,h)$ for this unnormalized measure on positive integers. We use the sum norm, with **no** factor of one half.

Let $t=m^3,\ h=m^2$ and put $L=\log(4/3)$ in natural logs, $\alpha=\log_3(3/2)$. Denote by $p_E$ the ordinary natural density of starts escaping to infinity. Then
$$
 \boxed{\displaystyle
   \lim_{m\to\infty}\sqrt t\,
        \| A(t,h+2)-A(t,h)\|_1
       = 2L\sqrt{2/\pi}\ p_E .}                                  \tag{1}
$$
Both tables can instead use **only** the addresses
$$
      [2^{-t} D]_{3^r},\qquad r=\lceil(\alpha+\epsilon)h\rceil,
                                                                    \tag{2}
$$
for any fixed $\epsilon>0$. For large $m$ these addresses use just the last $r$ ones and their positions. There is no need to test whether any path repeated, or whether a cycle was the usual one.

The estimate $O(1/\sqrt t)$ is unconditional under the cited input, even with unknown additional cycles and arbitrary escape speeds. An $o(1/\sqrt t)$ estimate along **one** subsequence would exclude all escape. It would leave the question of other cycles. The proof gives a precise obstruction to obtaining the extra cancellation by a better approximation to the incoming binomial kernel.

## 2. Differentiate before taking a limit

Use the record convention of Flux with score $11i-20Q_i$ and cutoff 2. The successive strict upper records, starting at time zero for launches above 2, have decreasing states while above 2. At the last such record let $y>2$ be its state. This terminal belongs to the set $\mathcal T$ of states whose next strict record is absent or at most 2. Write $H_{J,j}(y)$ for the sum of $1/x$ over all positive launches at a strict record at time $J$, grade $j$, state $y$. Use the initial record at $J=0$. Put $H(y)=\lim_J\sum_jH_{J,j}(y)$ and $c=L/2$. We use
$$
 \sum_{y\in\mathcal T}1/y<\infty,\quad
 H(y)\ll 1/y,\quad
 \sum_{y\in\mathcal T\cap C} H(y)=c\,d_C .                         \tag{3}
$$
Here $C$ is any component under eventual meeting, allowing different dates, and $d_C$ its natural density. Indeed membership is inherited from the terminal, so the logarithmic law in Flux applies to each such union, and Renewal gives natural means. This also gives total mass one for the component densities and positive density for every component by Flux §5 (for the usual component, 4 is a terminal). Every nonrepeating path eventually leaves each finite set.

Let $K_J(j)=2^{-J}\binom Jj$ extended by zero, $\Delta f(j)=f(j+1)-f(j)$. For every fixed integer $a\ge0$ and $B\ge0$ we have uniformly
$$
 \left|\Delta^a H_{J,j}(y)-H(y)\Delta^a K_J(j)\right|
 \ll_{a,B}\frac{(1+|j-J/2|/\sqrt{1+J})^{-B}}
                   {y(1+J)^{(a+2)/2}} .                         \tag{4}
$$
To see this, let $E_i=H_{i,\cdot}-K_1*H_{i-1,\cdot}$ for $i>0$, $E_0=H_{0,\cdot}$. Flux (7) gives $\sum_i (1+i)^D\|E_i\|_1\ll_D1/y$ for every $D$, with support in $[0,i]$. Unroll to $\sum_{i\le J} E_i*K_{J-i}$. Also $H(y)=\sum_i\sum_b E_i(b)$.

For each fixed $a$, the binomial difference satisfies
$$
 |\Delta^a K_N(j)|\ll_{a,B}
 (1+N)^{-(a+1)/2}(1+|j-N/2|/\sqrt{1+N})^{-B}.
$$
For $a=0,1$ this follows by Stirling and the adjacent ratio in the middle half, with exponential tails outside. For $a>1$ convolve $a$ comparable blocks, putting one difference on each. Each first difference has weighted sum norm $O_B((1+N)^{-1/2})$ by increasing the tail exponent. Keep one factor in weighted supremum norm. The weights multiply as an upper bound by the triangle inequality. Bounded $N$ is harmless. For $i\le J/2$, compare $\Delta^a K_{J-i}(j-b)$ with $\Delta^a K_J(j)$ one time step at a time, shifting by zero or one on each step. Each difference costs at most the bound for $a+1$ times $O_B((1+i)^B)$ for the center shift. Sum using the weighted bounds on $E_i$. The part $i>J/2$ is smaller than any fixed inverse power, including the omitted mass times $\Delta^a K_J$. The nonzero terms have $|j|=O_a(1+J)$, so the weight causes no problem. This proves (4).

## 3. A common comparison that retains the output address

For a terminal $y$ write $s_k(y)$ for the first time the centered count $b$ on its trajectory reaches level $k\ge1$, and $z_y(k)=T^{s_k(y)}y$ when this exists. In sums omit unattained levels. Set $\varphi(u)=e^{-u^2/2}/\sqrt{2\pi}$. For a fixed integer $a\ge0$, let $\Delta_2^a$ act by forward differences of step two in $h$. In the sum norm of signed measures,
$$
 t^{a/2}\Delta_2^a A(t,h)
 =
 2^{a+1}\sum_{y\in\mathcal T} H(y)
    \sum_{k\ge1}\frac{1}{\sqrt t}
        \varphi^{(a)}\!\left(\frac{h-k}{\sqrt t}\right)
                                     \delta_{z_y(k)}+o(1).         \tag{5}
$$
This holds also with $h$ shifted by $O(\sqrt t)$ at compatible parity. The error is before taking any norm of the main term. It controls arbitrary varying bounded tests of the final integer.

Here are the truncation details. Use the same $h/2\le k\le 2h$ in all $a+1$ tables. For $h'=h+2l$, $0\le l\le a$, use Ballot (5)–(6),
$$
 k\le s_k(y)\le10k+2,\quad J=t-s_k(y),\quad
                     j=(J+h'-k)/2 .
$$
The record prefix mass at this $y,k$ is $H_{J,j}(y)$ and the output is $z_y(k)$ independent of $l$. The replacement by unrestricted record prefixes costs $o(t^{-D})$ in sum norm for every fixed $D$. Indeed the exclusions in Ballot §3 cost $O(t\exp(-c_1h^2/t))$ for a large deviation through the last record, including an earlier visit to $h'$ and a last record at or after $t$. Launches at most 2 cannot contribute for these heights. For $y\le 2^{h/3}$ the upper launch restriction holds automatically since $x\le2^J y$ and $s_k\ge h/2$. Larger terminals cost $O(h\exp(-c_2 h))$ by the tail of (3) from Flux (3). These positive estimates hold separately before differencing. They are stable under the bounded shifts here.

Now $J$ is identical across the difference and $j$ increases by one at each step. Apply (4). Its error summed in $k$ and multiplied by $t^{a/2}$ is $O(t^{-1/2}/y)$ by $J\sim t$. On $|h-k|\le B\sqrt t$,
$$
 t^{(a+1)/2}\Delta^a K_J((J+h-k)/2)
    = 2^{a+1}\varphi^{(a)}((h-k)/\sqrt t)+o_B(1).
$$
For example Fourier inversion uses the centered factor $\cos(\theta/2)^J$ on $[-\pi,\pi]$, multiplied by $(e^{-i\theta}-1)^a$. Put $\theta=2v/\sqrt t$ and dominate by a polynomial times a Gaussian. Outside this range the weighted binomial bounds give an arbitrarily small summed tail for large $B$. Use (3) to sum, then extend the Gaussian to all attained positive levels. This proves (5). All comparisons still work for $h=o(t)$ with $h^2/(t\log t)\to\infty$ and compatible parity.

For (2), first keep a finite list of terminals and a central range $|h-k|\le B\sqrt t$ in (5). All the states up to and including the first visit to $z_y(k)$ are distinct. If this first visit is earlier than $s_k$, its centered count is at most $k$. At time $i$ of this visit the product formula gives
$$
 z_y(k)\le y\exp((1+\log(1+i))/3)\,(3/2)^k .
$$
Indeed $3^{Q_i}/2^i=(3/2)^{b_i}(3/4)^{i-Q_i}$ and the distinct reciprocal sum is at most $1+\log(1+i)$. Also $i\le10k+2$. Thus the retained addresses are below $3^r$ for large $m$ and are read exactly by (2). Pushforward is contractive in sum norm. Remove the two truncations to justify the same norm limit. This reasoning does not require distinctness up to the later date on a cycle.

## 4. Where cancellation is possible

A successful terminal reaches the alternating cycle and has only finitely many attained levels. Its contribution in (5) tends to zero. A failed terminal attains every positive level. This follows from $b_i\ge i/10$ at a terminal with no next record. A terminal with a next record at or below 2 would succeed.

On any other cycle let $P$ be its minimal period and $d=2Q_P-P>0$ its gain. Indeed a failing path stays at least three, so $2^i\le y(10/3)^{Q_i}$ and $2/\log_2(10/3)>1$. Once $k$ is sufficiently high, $s_{k+d}=s_k+P$ by comparing the walk and its shift by one lap, past the entry transient. The addresses are periodic in $k$, with distinct addresses on a full block of $d$ levels. A repetition requires an integral number of laps and hence a multiple of $d$ in height. The set of $d$ addresses is independent of the terminal in that basin, since shifting to a common tail only shifts the levels by an integer. For each residue mod $d$ the sum in (5) tends to $d^{-1}\int\varphi^{(a)}$. It is zero for every $a\ge1$.

On an escaping component choose one failed terminal as reference. Its $z(k)$ are all distinct. Every other terminal in the component has for all sufficiently large $k$ exactly the addresses $z(k+b)$ for a fixed integer $b$ depending on that terminal. Compare after a common state, taking the difference of the two centered counts there. Translating the sampled Gaussian derivative by a fixed number of mesh points costs $o(1)$ in sum norm, by the integrable next derivative. We can therefore combine all these weights **before** taking absolute values. Different components have disjoint addresses. To justify the operations for a countable list first truncate by (3), since the absolute Riemann sums are uniformly bounded. This uses no bound on a transient or on the period across the list. We obtain for $a\ge1$
$$
 \boxed{\displaystyle
 \lim t^{a/2}\|\Delta_2^a A(t,h)\|_1
             = 2^a L\,p_E\,\|\varphi^{(a)}\|_{L^1(\mathbb R)}.}    \tag{6}
$$
This gives (1). The zeroth difference instead has limit $L(1-p)$ for success density $p$, as in Ballot. The direction of the difference matters. Taking absolute values in the incoming sum would lose the cancellation on every cycle.

An additional finite comparison, for compatible $h_1,h_2$ with $(h_i-h)/\sqrt t\to u_i$, is
$$
 \lim\|A(t,h_1)-A(t,h_2)\|_1
       = 2L p_E\big(2\Phi(|u_1-u_2|/2)-1\big).                   \tag{7}
$$
Use (5) at $a=0$ and subtract the two translated profiles using the same reference. The Gaussian densities cross at their midpoint. The derivative statement needs (4) and does not follow by differentiating (7).

## 5. What the difference cannot see in a fixed log phase

Let $f$ be any continuous one-periodic function. In contrast with (6), for every fixed $a\ge1$ we have
$$
    t^{a/2}\sum_z\Delta_2^a A(t,h)(z) f(\log_{4/3}z)\to0 .        \tag{8}
$$
Indeed only escapes need further work. For any fixed escaping terminal, summability of the reciprocal states gives a finite constant
$$
 W(y)=y\prod_{i\ge0:\,T^i y\ {\rm odd}}(1+1/(3T^i y)).
$$
One elementary justification of summability is in [PR 251, Split §3][split]. At the first passage,
$$
 \log_{4/3} z_y(k)
  =\log_{4/3}W(y)+ k\log_{4/3}(3/2)-(s_k-k)/2+o(1).
$$
The third term is integral, and the rotation number is irrational by unique factorization. For each fixed nonzero character the geometric sums are bounded uniformly in their starting position. Partial summation against the Gaussian derivative in (5) gives $o(1)$, since the weights have total variation $O_a(1/\sqrt t)$. The constant mode vanishes for $a\ge1$ by the integral. Approximate by polynomials on the circle and remove the terminal truncation. The same holds for the trit readout (2) with any bounded convention at zero. Thus log-phase equidistribution on its own supplies genuine cancellation but leaves the full sum norm unconstrained.

[flux]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
[conc]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/CONCENTRATION.md
[ballot]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/BALLOT.md
[split]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/SPLIT.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
