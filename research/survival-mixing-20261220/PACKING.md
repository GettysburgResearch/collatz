# Below the critical entropy exponent on one path

**PROPOSED written theorem.** [PR 246, Packing](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/coordinator/PACKING.md) reaches the critical negative moment $H=h_2(\log_3 2)$ with a summable logarithmic factor. The short proportional extension now gives a **strict saving in the power**. The same argument works on a list of distinct synchronized classes and on one period. The size of the saving is unspecified.

## 1. A deterministic count

There exists an absolute $\sigma>0$ such that, uniformly for $X\ge2$,

$$
 \boxed{\qquad
       \#\{i:x_i\le X\}\ll X^{H-\sigma}.
       \qquad}                                                    \tag{1}
$$

Here $x_i$ may be

1. any finite or infinite segment of distinct positive shortcut states, including one traversal of a cycle, or
2. the least positive representative in each of any consecutive distinct synchronized classes along a trajectory. One may restrict to units (positive integers prime to three) throughout this second case, starting with a unit.

Two starts are synchronized when they agree after the same number of shortcut steps. These classes are carried to classes by $T$. In particular (1) gives
$$
   \sum_i x_i^{-H+\sigma/2}\ll 1,\qquad
   \sum_{i:x_i\ge X}\frac1{x_i}\ll X^{-(1-H+\sigma)}.             \tag{2}
$$
These estimates also hold for an **arbitrary** set of one representative per such class, by termwise comparison for the moment and by dyadic counting for the tail. The argument needs the tilted estimate of [Relative](RELATIVE.md), hence the Subspace Theorem with ineffective thresholds. It does not assume an asymptotic density of arrivals. [PR 251, Fourier](https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/FOURIER.md) would also suffice for the estimate used below.

### Proof

Both lists have distinct entries and
$$
                         x_{i+j}\le T^j x_i                      \tag{3}
$$
when both indices are in the list. Indeed an iterate of a representative is in the appropriate later class and units are forward invariant.

Let $\lambda=\log_2 3$, $p=1/\lambda$, $\gamma=\log_2(p/(1-p))/\lambda>0$. Choose a fixed sufficiently small $\delta>0$ so that Relative (1) applies at length $t=n+k$, $k=\lfloor\delta n\rfloor$, to the leading $k$ zeros. For every $h\ge0$,
$$
  \#\{0<x<2^n:\lambda Q_t(x)-t\ge-h\}
                 \ll 2^{Hn-(1-H)k+\gamma h}.                    \tag{4}
$$
Indeed use independent Bernoulli-$p$ parities through $t$, with counting weight $2^{Ht}2^{-\gamma S_t}$ and probability $O(2^{-k})$ of the leading cell. There is no path condition in (4). Set $\eta=(1-H)\delta>0$.

Write $F(n)$ for the number of entries below $2^n$ in one list, and $a=\lceil C\log_2(n+1)\rceil$ with a large fixed $C$. Charge the last $t$ indices of a finite list separately. For every other counted $i$, if $x_{i+j}<2^{n-a}$ for some $0\le j\le t$, charge that index to $F(n-a)$, at most $t+1$ times by shifting. Otherwise all states $T^j x_i$ through $t$ are at least $2^{n-a}$ by (3). The log correction is less than one bit for large $n$, hence $S_t(x_i)\ge-a-1$. Apply (4) and distinctness to obtain
$$
 F(n)\le t+(t+1)F(n-a)+O_C(2^{(H-\eta)n}(n+1)^{\gamma C}).       \tag{5}
$$
This works also on any infinite list by starting with finite pieces. For any fixed $0<\sigma<\eta$, choose $C$ so $(t+1)2^{-(H-\sigma)a}<1/2$ for large $n$. Induction gives $F(n)\ll_\sigma 2^{(H-\sigma)n}$ with a constant independent of the list. This proves (1), and summing over dyadic shells proves (2).

In particular a component with an escape has at most $O(X^{H-\sigma})$ distinct synchronized phases represented below $X$, even allowing all phases in both directions. Indeed each phase has a predecessor by doubling, the shift on classes is injective by definition, and any two phases of a component are on the same bilateral chain by extending their meeting. On a cycle take a period of the classes. The estimate concerns the number of phases, not the number of all starts in the component.

## 2. A conditional application to high minima

With the **additional input** of the uniform strict cone bound of [PR 231, Record cones (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md), we get, for the same range $0<\sigma<\eta$,
$$
       \#\{1\le x\le X:T^j x\ge M\ \forall j\ge0\}
                \ll_\sigma X M^{H-1-\sigma}\qquad(M\ge2).         \tag{6}
$$
This improves the power in [PR 246, Floor](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/coordinator/FLOOR.md) under the same extra input. We give the reduction to specify dependence on the cone.

Choose a fixed $\beta\in(22/35,p)$ sufficiently close to $p$ that
$$
                   \gamma(1-\lambda\beta)(1+\delta)<\eta-\sigma .
$$
For $M$ sufficiently large any orbit staying above $M$ satisfies $Q_j\log(3+1/M)\ge j\log 2+\log(M/x)$, so $\beta j-Q_j\to-\infty$. Stop at its first global maximum. The state $y$ there has every future prefix of odd fraction at least $\beta$. Also every nonempty suffix of the stopped path has odd fraction strictly below $\beta$. For $2^{n-1}\le y<2^n$, (4) with $h=(1-\lambda\beta)t$ gives $O(2^{(H-\sigma)n})$ possible $y$.

Each such $y$ accounts for $O_\beta(X/y)$ starts. This is the fixed-$\beta$ case of PR 246, Floor (3). Briefly, stop within the path to $y$ at the first maximum of $(22/35)j-Q_j$, giving a state $z$. Charge $O(X/z)$ starts by PR 231. The remaining $l$ steps have every prefix of odd fraction at least $22/35$, and every suffix strictly below $\beta$. With $q$ ones put $R=2^l/3^q\ge(2/3^\beta)^l$. Transport of each additive term through its suffix gives $y=z/R+O_\beta(1)$ by a geometric series. Thus $z\asymp_\beta Ry$ for large $M$ and at fixed $l,q$ it lies in an interval of length $O_\beta(R)$. Its first $\lfloor\log_2 R\rfloor$ parities have at least the prescribed fraction of ones (or length zero), giving $O_\beta(R^{h_2(22/35)})$ candidates by the parity bijection and the binomial bound. Summing $R^{h_2(22/35)-1}$ over $q$ and $l$ converges by the exponential lower bound for $R$. Sum the resulting $O_\beta(X/y)$ over possible roots by octave to prove (6). Small $M$ are absorbed into the constant.

Neither estimate excludes an exceptional path. For example (1) allows an infinite orbit whose values tend rapidly to infinity, and (6) does not send the fixed minimum of a given component to infinity.
