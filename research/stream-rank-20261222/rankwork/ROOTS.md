# One stopped record partition supplies both inputs about ordinary integers

**PROPOSED, SOURCE-QUALIFIED.** This uses [PR 231, Record Cones (1)–(3)][R] with its dependencies. The modification is to stop before the two-cycle. This gives a common partition for hits and failures and a direct route to the unweighted clock needed in [LATE](LATE.md). No independence or comparison of clocks from different components is used.

## 1. Partition on all positive starts above 2

Let $T(2x)=x,\ T(2x+1)=3x+2$. Let $Q_t$ count the odd departures in steps $0,\ldots,t-1$, $D_t=22t-35Q_t$, $\tau(x)=\inf\{t:T^t x=1\}$ and
$$
       \sigma(x)=\inf\{t:T^t x\le2\},\qquad
       R=\{y\ge3:D_s(y)\le0\text{ for }1\le s<\sigma(y)\}.
$$
The value of either infimum can be infinite. At $y\ge3$ let $A_y$ be the record cone of [Record Cones][R], consisting of $x$ with $T^t x=y$ and $D_t(x)>D_s(x)$ for every $0\le s<t$, including $x=y$ at $t=0$.

For each $x\ge3$ take the first maximum of $D_t(x)$ over $0\le t<\sigma(x)$. Such a maximum exists even on failure. Indeed the check through 200 in [Record Cones §1][R] puts every failed path above 200. Write $a=\ln 2,\ b=\ln3$. Then
$$
 (a-22b/35)t+(b/35)D_t(x)
   =\ln(x/T^t x)+\sum_{\substack{j<t\\ T^j x\ \mathrm{odd}}}
              \ln(1+1/(3T^j x))
   \le\ln x+t/603
$$
and $a-22b/35>1/603$. Thus $D_t\to-\infty$ on failures. At the first maximum the vertex $y$ belongs to $R$ by additivity of the scores, and $x\in A_y$. Conversely a path ending at a strict record $y\in R$ realizes exactly that first maximum. Such a path cannot have visited $\{1,2\}$ earlier. Hence
$$
                  \{3,4,\ldots\}=\bigsqcup_{y\in R} A_y.           \tag{1}
$$
On $A_y$ the time $t$ realizing the partition is unique and $\tau(x)=t+\tau(y)$, also at infinity.

The roots have summable reciprocals. For $2^k\le y<2^{k+1}$ one has $\sigma(y)\ge k-1$ by $Tz\ge z/2$. For $k\ge3$ membership in $R$ forces at least $22(k-2)/35$ odd bits in the first $k-2$ steps. These parity words occur uniformly in the full octave by the parity bijection. Indeed a choice of the next binary bit changes the state after the preceding $j$ fixed steps by $3^{Q_j}$, an odd number. The binomial bound gives $O(2^k e^{-ck})$ roots for some $c>0$. In particular $\sum_{y\in R}1/y<\infty$.

## 2. Density and first-hit time

Write $\nu=\ln2-\tfrac12\ln3$. The required input of [Record Cones][R] is that $\#(A_y\cap[1,X])\ll X/y$ uniformly and, for fixed $y\ge3$, its ratio to $X$ tends to $\lambda_y/(\nu y)$, with $\lambda_y>0$ exactly for $3\nmid y$. The corresponding count with record time
$$
            t\le\frac{\ln(X/y)}\nu
                  +z\frac{\ln3}{2\nu^{3/2}}\sqrt{\ln(X/y)}
$$
has this limit multiplied by $\Phi(z)$, the standard normal distribution function.

By (1) and summable domination, the basin of 1 has natural density
$$
               p=\sum_{\substack{y\in R\\\tau(y)<\infty}}
                          \frac{\lambda_y}{\nu y}.                 \tag{2}
$$
The root 4 gives $p>0$. If a positive start fails, its component contains an odd vertex prime to three. Remove factors of two, take an odd step and remove factors of two again. The cone at this resulting vertex has positive density and lies wholly in the failed component, whether or not that vertex belongs to $R$. Hence $p<1$.

For each fixed hitting root $y$ the constant delay $\tau(y)$ and the fixed change of logarithmic center disappear on scale $\sqrt{\ln X}$. Apply the same domination to the timed counts, using continuity of $\Phi$ for the small changes in $z$. For uniform $x\in[1,X]$,
$$
   \Pr\left(\tau(x)\le\frac{\ln X}\nu+
               z\frac{\ln3}{2\nu^{3/2}}\sqrt{\ln X}\right)
                   \longrightarrow p\Phi(z).                       \tag{3}
$$
Subtracting two such counts gives the same law on any fixed positive octave, since changing $X$ by a constant factor has vanishing normalized effect. In particular the first-hit times on hits are tight about $\ln X/\nu$ on the $\sqrt{\ln X}$ scale. No uniform estimate on the delays of the hitting roots is assumed.

## 3. A restriction on constructive certificates

A candidate for the one-sided selector in [LATE §3](LATE.md) or [SPARSE §1](SPARSE.md) cannot certify almost all its selected launches by passage through a fixed finite list $S$ of odd integers exceeding 1.

Choose $m$ not divisible by three and large enough that $u=(4^m-1)/3$ exceeds every vertex on the trajectories from those $s\in S$ that hit 1. These trajectories have finite maxima. Then $u$ is odd, prime to three since $4^m\equiv 1+3m\bmod9$, and goes straight to $2^{2m-1}$ and down to 1. No trajectory visiting $u$ can ever visit $S$, either before or after $u$.

The mark $f_u(x)=[T^j x=u\text{ for some }j\ge0]$ has positive lower density because it contains $A_u$. It is invariant except possibly at $u$ and has an ordinary mean by a slight variation of (1). Take the first maximum through the first visit to $u$, **including** that visit. The possible roots are those $y$ reaching $u$ with $D_s(y)\le0$ at every positive time through that first visit. A path to such a root cannot have visited $u$ earlier, since this would give a positive return to $u$, which is nonperiodic. Hence the corresponding full cones are disjoint and partition $f_u=1$. Their root reciprocals are summable by the same prefix bound with $k-O_u(1)$ steps on the $k$-th octave. This proves existence of the mean by the uniform cone upper bound.

The rank transfer for $f_u$, using [Coarse §1][C], now forces $\mathbb E[B f_u(V)]=(\mathbb E B)d(f_u)+o(1)$ with $d(f_u)>0$. Thus passage through $S$ cannot cover the selected positive mass up to $o(1)$ error. This obstruction applies even when all starts converge. It does not rule out a list growing with the scale or a certificate with no such restriction.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
