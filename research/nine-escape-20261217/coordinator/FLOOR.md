# A power bound on the critical test above a floor

**P2, PROPOSED written proof.** Use the shortcut $T(x)=(3^e x+e)/2$ with $e=x\bmod2$ and write $Q_j$ for the first j odd count. Use natural logs unless marked. Put
$$
  \rho=\frac{\log2}{\log3},\qquad H=h_2(\rho)=0.9499555\ldots,
  \qquad h_2(u)=-u\log_2 u-(1-u)\log_2(1-u).
$$
Assume the fixed-cone upper bound of [PR 231, Record cones (3)][rc]. We allow the slope to vary, recovering the entropy exponent at zero drift with no uniformity assumption on the source as the slope approaches that boundary.

For sufficiently large M, uniformly in X,
$$
 \boxed{\#\{1\le x\le X : T^j x\ge M\text{ for all }j\ge0\}
        \ll X M^{H-1}\sqrt{\log M}.}                             \tag{1}
$$
This includes both large cycles and escapes with no early visit below M. In particular if every start below M visits one, then for uniform integers $x\in[N,4N)$, using [Phase (8)](../../further-20261216/sieve/PHASE.md) and its inputs at level two,
$$
 \limsup_{N\to\infty}\Pr(T^{\lfloor\log N/\nu\rfloor}x
                 \equiv8\bmod9)\le11/63+C M^{H-1}\sqrt{\log M},
       \qquad \nu=\log2-\tfrac12\log3 .                          \tag{2}
$$
The constant is unspecified. A fixed verification cutoff does not give the exact upper bound.

## 1. A varying slope

Write $\beta_0=22/35$, $\beta_0<\beta<\rho$, $\gamma=\log2-\beta\log3$. Take $y\ge2/\gamma$. Count sources through X with a trajectory arriving at y such that every nonempty suffix of this finite path has odd proportion strictly less than $\beta$. Include zero steps. The count is
$$
                       \ll \gamma^{-2} X/y.                       \tag{3}
$$

Cut at the first global maximum over the path including both ends of $\beta_0 j-Q_j$. If the state there is z, the initial segment lies in the strict fixed cone at z. On the remaining k steps every prefix of length l has at least $\beta_0 l$ odd departures. Let q be the odd count there and $R=2^k/3^q$. Then
$$
      e^{\gamma k}\le R\le2^k,\quad
      y=z/R+D,\quad 0\le D\le\frac12\sum_{j=0}^{k-1}e^{-\gamma j}\le1/\gamma.
$$
Each additive $1/2$ is transported by the multiplier of the following suffix. Thus $yR/2\le z\le yR$. At fixed $k,q$, candidates z lie in an interval of length $R/\gamma$. Their first $l=\lfloor\log_2 R\rfloor$ steps have at least $\beta_0 l$ ones. Each parity word fixes exactly one residue modulo $2^l$ by successive inversion. The binomial entropy bound gives $O(\gamma^{-1}R^{h_2(\beta_0)})$ candidates, including $l=0$.

Each z costs $O(X/z)$ sources by the fixed-cone input. Put $\eta=1-h_2(\beta_0)>0$. The count is at most
$$
    O\left(\frac{X}{\gamma y}\sum_{k\ge0}\sum_{q:\ 2^k/3^q\ge e^{\gamma k}}
                     (2^k/3^q)^{-\eta}\right)
         \ll\frac{X}{\gamma y}\sum_{k\ge0}e^{-\eta\gamma k}
         \ll\frac{X}{\gamma^2 y}.
$$
The inner sum is geometric with fixed ratio.

## 2. Counting possible roots

Any orbit staying above M satisfies
$$
      Q_j\log(3+1/M)\ge j\log2+\log(M/x).
$$
Set $\gamma=1/\log M$ and choose $\beta$ accordingly. For sufficiently large M, $\beta_0<\beta<\log2/\log(3+1/M)$. Thus $\beta j-Q_j\to-\infty$ and its first global maximum gives a state $y\ge M$ to which (3) applies. Every prefix of the path from y has at least a fraction $\beta$ of ones.

Uniformly for $\beta$ in a compact subinterval of $(1/2,1)$, the number of length-l binary strings meeting this prefix condition is
$$
                      O(2^{l h_2(\beta)}l^{-3/2}).                \tag{4}
$$
Use independent Bernoulli bits of parameter $\beta$, centered by subtracting $\beta$. For these increments or their negatives, survival above $-u$ to time n has probability $O((1+u)/\sqrt n)$ for $u\ge0$. For $u\le\sqrt n$ stop on leaving $[-u,\sqrt n)$ or at time n. The stopped walk has expectation zero, so the probability of reaching the upper side is at most $(1+u)/\sqrt n$. Its second moment is at most $(1+u)(\sqrt n+1)$ by the two endpoint bounds and zero mean. Dividing by the one-step variance bounds the expected stopped time, so running to time n also has probability $O((1+u)/\sqrt n)$. Larger u are trivial.

For final centered sum $v\ge0$, split into three blocks of comparable lengths. The first must survive above zero. The last, reversed and negated, must survive above $-v$. Given the outer blocks the middle sum is prescribed and has probability $O(l^{-1/2})$ by the maximum binomial atom. The probability is thus $O((1+v)l^{-3/2})$. Each such string has probability $2^{-lh_2(\beta)}(\beta/(1-\beta))^v$. Sum the resulting geometric bound over possible v spaced by one to prove (4).

In $[Y,2Y)$ use $l=\lfloor\log_2 Y\rfloor$. Each string permits $O(1)$ values of y. Summing (3) over these roots and over $Y=M2^i$ bounds the desired proportion by
$$
    O\big(\gamma^{-2}M^{h_2(\beta)-1}(\log M)^{-3/2}\big)
       =O\big(M^{H-1}\sqrt{\log M}\big)
$$
since $h_2(\beta)=H+O(1/\log M)$. This proves (1).

The estimate bounds the whole contribution from high minima. The missing case is exactly an orbit avoiding one with some fixed finite minimum. Neither varying the cone nor sending X to infinity makes that case disappear.

[rc]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

