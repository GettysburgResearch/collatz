# Cancellation almost to the unit scale in an odd Collatz orbit

**Proposed written theorem.** Write $e(z)=\exp(2\pi i z)$. For a positive integer $x$ let $y(x)=x/2^{\lfloor\log_2 x\rfloor}\in[1,2)$. Follow consecutive odd states

$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad x_i\ge S,\quad 0\le i<N,
$$

where the equation is needed only for $i<N-1$. The $a_i$ can be arbitrarily large. We require neither simplicity nor an upper bound on the $x_i$. Fix $\eta>0$ and take $N\ge S^\eta$. All constants below may depend on $\eta$.

Put $L=\log S$ with natural logarithms, $y_i=y(x_i)$, and

$$
 D(v)=\sup_{I\subset[0,1)}
 \left|N^{-1}\sum_{i<N}1_I(\log_2 y_i)e(vy_i)\right|,
$$

where $I$ ranges over ordinary intervals. There are constants $c,C>0$ such that for $1\le |v|< S$, $k=\log(S/|v|)$,

$$
 \boxed{D(v)\le C\left(|v|^{-1}+\exp\left(-\frac{ck}{\log(2L/k)}\right)\right).} \tag{1}
$$

For example every frequency between $S^\epsilon$ and $S^{1-\epsilon}$ has a power saving. Up to $S/\exp(C_A(\log\log S)^2)$ one still gets any fixed inverse power of $\log S$ for frequencies above a suitable power of $\log S$. This holds on **every** sufficiently long high segment. Compare the [earlier leading-interval estimate](https://github.com/GettysburgResearch/collatz/blob/1916bd56775aafed32c8ab7d479c107539d027ac/research/binary-run-occupancy/MANTISSAS.md). A bound on interval discrepancy alone pays a factor of order $|v|$.

[PR 230, CASCADE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/altitude/CASCADE.md) already gives the near-return mechanism, the logarithmic loss, and a power saving at interior frequencies for the full interval. This is a local version with interval cutoffs and a gap-dependent denominator, included to supply the precise estimates used in [DIGITS](DIGITS.md) and [SIMPLE](SIMPLE.md).

The critical point is that at each differencing step the phase is again of exactly the same form on the **actual orbit**. Its smaller frequency makes longer shifts affordable at the next step. Comparing the whole orbit to one unperturbed rotation at the outset would lose this.

## 1. Real rotation with an error

Write $\alpha=\log_2 3$. Use only finite Diophantine type, i.e. $\|d\alpha\|\ge c_0d^{-B}$ for $d\ge1$ with some $B\ge1$. This follows from the classical lower bound for linear forms in logarithms of algebraic numbers applied to $d\log 3-m\log 2$ with $m$ nearest to $d\alpha$. See [Baker and Wüstholz](https://doi.org/10.1515/crll.1993.442.19). No optimal exponent or announced conjecture is required.

The angle $u_i=\log_2 y_i$ satisfies
$$
 u_{i+1}=u_i+\alpha+\epsilon_i\pmod1,\qquad
 0<\epsilon_i=\log_2(1+1/(3x_i))<1/S.
$$
Thus there is $a\in(0,1/4)$ such that
$$
 \sup_I\left|N^{-1}\#\{i:u_i\in I\}-|I|\right|\ll S^{-a}.       \tag{2}
$$
Indeed take blocks of $M=\lfloor S^{\min(\eta,1)/2}\rfloor$ consecutive angles. On each full block the rotation starting at its first angle is accurate to $M/S$. Dirichlet approximation gives a reduced $p/q$ with $q\le\sqrt M$ and $|q\alpha-p|\le 2/\sqrt M$, hence $q\gg M^{1/(2B)}$. In each group of q consecutive ideal angles compare with the translated q-grid, to error $2/\sqrt M$. Leftovers cost $O(q/M+M/N)$. Enlarging and shrinking test intervals gives (2). Integration against an interval-restricted function of bounded variation and then integrating the uniform angular law by parts now give
$$
 D(v)\ll |v|^{-1}+|v|S^{-a} \quad (|v|\ge1).                    \tag{3}
$$

## 2. A step which keeps the same statistic

Let $H,Q$ be positive integers with $2\le H\le Q/8$ and $HQ\le\min(S,N)/8$. Choose $1\le d\le Q$ with $\beta=d\alpha-\operatorname{nint}(d\alpha)$ satisfying
$$
 c_0 Q^{-B}\le |\beta|\le Q^{-1}.
$$
For $1\le h<H$ set $v_h=v(2^{h\beta}-1)$. Then
$$
 D(v)^2\le \max_{1\le h<H} D(v_h)
  +C_0\left( H^{-1}+HQ/N+H/Q+ |v|HQ/S+S^{-a}\right).             \tag{4}
$$
In particular **there is no constant larger than one multiplying the maximum**.

To see this, zero-extend $z_i=1_I(u_i)e(vy_i)$ and apply Cauchy to the average of the H translates by $0,d,\ldots,(H-1)d$. Their union lies in an interval of length at most $N+Hd$. Squaring gives a diagonal cost $1/H$ and the correlations
$N^{-1}\sum_i z_{i+hd}\overline{z_i}$ with weights $2(H-h)/H^2$ and real parts. The common prefactor $1+Hd/N$ costs at most $Hd/N$ additively since every correlation has modulus at most one.

For one such correlation discard angles within $H/Q+HQ/S$ of either end of the unit interval and within $HQ/S$ of an endpoint of $I-h\beta$, and the last $hd$ dates. By (2) their normalized count is $O(H/Q+HQ/S+S^{-a}+HQ/N)$. Off these exceptions, membership is exactly tested by $u_i\in I\cap(I-h\beta)$, an ordinary interval, and
$$
 |y_{i+hd}-2^{h\beta}y_i|\ll HQ/S .
$$
Replace the phase, then restore the exceptional indices in the new sum at the same counting cost. The resulting correlation is bounded by $D(v_h)$ plus the indicated errors. This proves (4) for $|v|\ge1$, which is the only range needed. Also
$$
 c_1 |v| Q^{-B}\le |v_h|\le 2|v|H/Q .                           \tag{5}
$$

## 3. Paying for the squarings

Set $b=a/4$. By (3) it suffices to treat $|v|>S^b$. Choose once and for all
$$
 0<\lambda<\min\{b/(4B),\eta/4,a/4,1/8\}.
$$
Write $v_0=v$, $k_i=\log(S/|v_i|)$ and $s_i=\min(k_i,\lambda L)$. Stop at the first $i=m$ with $|v_i|\le S^b$. Use the **same** $\sigma=1/(100\log(2L/k_0))$ throughout this chain. We may assume $\sigma k_0$ is larger than a fixed constant, since otherwise (1) is trivial after increasing C.

While above the stopping frequency take
$$
 H=\lfloor e^{\sigma s_i}\rfloor,\qquad
 Q=\lfloor e^{(1-2\sigma)s_i}\rfloor
$$
and choose $v_{i+1}$ attaining the maximum in (4). All size conditions hold when the fixed constant is sufficiently large. In particular $HQ\le e^{(1-\sigma)s_i}$ and $|v_i|HQ/S\le e^{-\sigma s_i}$. Thus (4) and (5) give
$$
 D(v_i)^2\le D(v_{i+1})+C_2 e^{-\sigma s_i},\qquad
 k_{i+1}\ge k_i+(1-4\sigma)s_i,\qquad |v_{i+1}|\ge S^{b/2}.       \tag{6}
$$
The last bound follows from $|v_i|> S^b$ and $Q^B\le S^{\lambda B}$. In particular this construction cannot overshoot into a frequency at which the zero mode matters.

There is a constant $c_2>0$ independent of S and $k_0$ such that
$$
 s_i\ge c_2 2^i k_0 \quad(0\le i<m),\qquad
 L\ge c_2 2^m k_0.                                                \tag{7}
$$
Indeed before the first cap, growth is at least $2(1-2\sigma)$, and this stage lasts $O(\log(2L/k_0))$ steps. The product of the losses $1-2\sigma$ is bounded below by a positive constant. After first reaching the cap, at most $1+2/\lambda$ steps remain by the additive growth in (6). Even if the last step crosses the cap or reaches the stopping frequency directly, its preceding $s_i$ is at most L. This proves (7), with the constant reduced as necessary.

At the end (3) gives $D(v_m)\ll e^{-bL/2}$. Taking square roots backwards using $\sqrt{x+y}\le\sqrt{x}+\sqrt{y}$ yields
$$
 D(v_0)\le D(v_m)^{1/2^m}+
       \sum_{i<m}(C_2 e^{-\sigma s_i})^{1/2^{i+1}} .
$$
To avoid any loss in the number of summands, instead use $x+y\le2\max(x,y)$ at every step. The total prefactor is at most $2^{\sum_{j\ge1}2^{-j}}=2$ and the sum is replaced by a maximum. Formula (7) gives (1).

## Scope

The proof used the path solely through the angular equation and the bound $|\epsilon_i|\le1/S$. A model that rounds on a lattice of spacing comparable to $1/S$ can respect this bound. Accordingly (1) stops short of a uniform estimate at frequencies proportional to S. Interpreting the result as a statement on the last bits, or using it to conclude descent without another argument, would be invalid.

## Formal boundary

[Rotation.lean](Rotation.lean) checks the complex shift inequality for an arbitrary finite equal-sum array and the backward chain of squarings. For the array take the zero-padded translates as columns, B equal to N, and C a common nonnegative bound on the real off-diagonal correlations before normalization. For the chain take $r\ge0$ large enough that each error in (6) is at most $r^{2^{i+1}}$ and the final bound at most $2r^{2^m}$. These two finite lemmas do not formalize interval removal, the shift choice, Diophantine approximation or the asymptotic statements.
