# The full extremal curve with an exponentially growing real allowance

**Proposed written theorem.** Use [TILT](TILT.md) §§1–4, hence only the indicated separated-affine-series input among the prior analytic estimates. Use the same binary logarithms, $\gamma=\log_2 3$, scores $S_j$, trit target $y$, and real offset $B_w$. In this note the target is free, with *no* bound on the size of its positive representative. A bound on that representative also bounds the real offset but is a stronger condition.

Fix $K>0$ and $b\ge0$. Let $M(n,t)$ be the largest number, at any one trit target, of legal words with exactly $n$ gaps, total $t$, satisfying
$$
                              B_w\le K2^{bn}.
$$
This is the same maximum if taken only over positive odd integer targets prime to three, by choosing representatives. Let $t/n\to a>\max(1,\gamma-b)$, $a$ finite. Write
$$
 U(v)=\begin{cases}
      v-\gamma,&\gamma\le v\le2,\\
      vH_2(1/v)-\gamma,&v\ge2,
     \end{cases}
 \qquad
 d=\min\left(\frac b{\gamma-1},\frac{(3-a)_+}2\right).
$$
Then
$$
 \boxed{\displaystyle
             \lim \frac{\log_2 M(n,t)}{n}
                    =(1-d)\,U\left(\frac{a-d}{1-d}\right).}       \tag{1}
$$
All limits here are on admissible integer sequences of clocks. If $a<\gamma-b$ the final term alone rules out every word eventually. We do not assert feasibility at the boundary.

For $b=0$ the rate at every $a\ge2$ is the entropy rate $F(a)$ of [TILT](TILT.md). As the offset allowance increases there is a sharp transition to the unrestricted maximum at $b=(\gamma-1)(3-a)/2$ for $1<a<3$. At and above that threshold the rate is $(a-1)\log_2(3/2)$, the unrestricted formula of [PR 231, FLATTENING (8)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FLATTENING.md). The critical small-source region in [START §1](../START.md) involves a restriction on actual representatives, and an average clock typically *below* two. Formula (1) alone does not settle it.

## 1. Upper bound

The offset condition implies $S_i\ge-bn-O_K(1)$ everywhere. Split each word at the global minimum of the score, and fix this position $r$ and $T_r$, costing only polynomially many choices. For each target the initial piece has at most $r+1$ possibilities by the short interval of integers in [TILT §3](TILT.md). Its minimum need not be positive for this argument. The suffix has all scores nonnegative relative to its start.

Take a subsequence with $r/n\to z$ and $-S_r/n\to h$. Then
$$
              0\le h\le\min(b,(\gamma-1)z).
$$
If $z=1$, the remaining $o(n)$ gaps with $O(n)$ total cost have at most $2^{o(n)}$ possibilities by the composition count. Otherwise their mean tends to $v=\gamma+(a-\gamma+h)/(1-z)\ge\gamma$. By [TILT](TILT.md) with zero score budget the upper exponent per remaining letter is $U(v)$, using $s=1$ for $v\le2$. Take $h$ at its upper bound by monotonicity. For $z\le b/(\gamma-1)$ this gives the function
$$
                     (1-z)U((a-z)/(1-z)).
$$
On its feasible domain its derivative is $-U(v)+(v-1)U'(v)$. This is $\gamma-1$ up to $v=2$ and $\log_2(3/v)$ thereafter. For $z\ge b/(\gamma-1)$ the derivative is $-U(v)+(v-\gamma)U'(v)\le0$ by concavity and $U(\gamma)=0$. The maximum therefore occurs at $d$. Feasibility there follows from the strict assumption on $a$.

## 2. Matching words

We first record two constructions. For $l\to\infty$ and any clock $s/l\to v\ge2$ finite, one trit target has at least $2^{l(F(v)+o(1))}$ legal words of length $l$, total $s$, and offset $\le1$. This can be seen without the supplied-root theorem. Reserve one initial gap of size $\lceil 4\log_2 l\rceil$ and use all cyclically balanced-from-below compositions in the remaining places, in the following precise sense. Among every cyclic class retain a rotation whose prefix sums are at least their lengths times the mean. Cut at a minimum of the centered partial sums. This loses at most the factor $l-1$. Each remaining composition before the initial gap is prepended has offset at most $l/3$ since its mean exceeds $\gamma$ eventually. Stirling's formula and the loss of at most $3^l$ on pigeonholing its trit address prove the assertion.

More generally for any $v>\gamma$ there is a matching family of exponent $U(v)$ and offset at most any prescribed constant $\eta>0$. For $v\ge2$ the construction just given has offset tending to zero. If $\gamma<v<2$, first use a fixed word of length
$$
             j=\left\lfloor l(2-v)/(2-\gamma)\right\rfloor
$$
with cumulative clocks $\lceil i\gamma\rceil+\lceil 4\log_2 l\rceil$ at $1\le i\le j$. The suffix then has mean tending to two, so use the preceding construction on it. The prefix costs $o(1)$ offset and has multiplier $o(1)$. Concatenation retains the common address by applying the fixed outer affine map, and gives exponent $(1-j/l)F(2)\to v-\gamma$.

For (1) if $d=0$ use the second construction directly. Otherwise take a fraction $z<d$ sufficiently close to $d$ that $(a-z)/(1-z)>\gamma$, and start with $\lfloor nz\rfloor$ gaps all equal to one. The prefix offset and multiplier are both at most $(3/2)^{\lfloor nz\rfloor}$. On the remaining positions use the matching family with offset at most one at the required remaining total. All its words still have one common trit address. The concatenated offsets are at most $2(3/2)^{\lfloor nz\rfloor}\le K2^{bn}$ eventually. Let $z\uparrow d$ to get (1). The all-one prefix can force exponentially large ordinary representatives even when the real offset allowance is much smaller.
