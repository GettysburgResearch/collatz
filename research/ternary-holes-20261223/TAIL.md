# How many scales can have a large hit probability?

**PROPOSED.** This refines the counting argument in [the first note, §3](Collatz-ternary-holes.md). It uses neither the policy input nor the overlap lower bound. It works for **any** launch, up to the first ordinary hit, and for the whole sequence at a component minimum. The clocks in both directions are unlimited. Write $\log=\log_2$ and use
$$
 L=\log 3,\quad p=1/L,\quad H=h_2(p),\quad
 \theta=\log(p/(1-p)),\quad s=H/2,\quad
 v=\frac{HL}{HL+\theta},\quad
 b=3-1/v=1.48621054\ldots .
$$
We have $3/5<v<2/3$. Put $F(h)=(1+h)^{-b}\log(2+h)$.

Let $P_J^0$ equal $P_J(m)$ when there is no ordinary hit at scale $J$, and zero otherwise. Here an ordinary hit uses at most $Q_t(m)+J$ inverse divisions at mark $t$ and hence witnesses a genuine merger with a smaller integer. Let $W_J$ be the sum of $(m/a)^2$ over the odd cuts of [Overlap §1](OVERLAP.md), even at scales where a merger has occurred.

**Tail bound.** For either $Y_J=P_J^0$ or $Y_J=W_J$, uniformly for $m\ge32$ and integers $h\ge1$,
$$
   \boxed{\quad\#\{J\ge1:Y_J\ge m^2 2^{-2h}\}
          \ll 2^{Hh} F(h).\quad}                                  \tag{1}
$$
In particular $\sum_J W_J^s\ll m^H$ for every $m$, including starts known to reach 1. Thus one cannot hope to make that sum diverge unconditionally. The ordinary-hit exception in (1) for probabilities is essential.

## 1. A critical interpolation of the counts

Keep $C_h(J),N_h,r,d$ of the first note, so $C_h$ counts even as well as odd starts below $2^h$ and $N_h$ is its support size on $J>0$. We show
$$
                  \sum_{J\ge1} C_h(J)^{3/5}\ll 2^{Hh}F(h).          \tag{2}
$$
Fix a cutoff $n$ and let $B$ be the maximum of 1 and $2^{-Hk}N_k/F(k)$ for $0\le k\le n$. We work with $h\le n$. Treat $J>h$ first. For any fixed $r,d$ the total number of triples in this group is at most
$$
 C 2^{Hh} A_r (1+d)2^{\theta d},\qquad
 A_r=[(1+r)(1+h-r)]^{-3/2}
$$
by the first note's (2) and the two-pair bound. Their support size is at most $N_k$ when the state at time $r$ is below $2^k$, since subtracting the same $Q_r$ transfers all these excesses injectively as **values** into the smaller support. This argument counts possible excesses, without presuming injectivity on starts.

For $1\le d\le h/(2L)$ take $k=h-\lfloor Ld\rfloor+1$ for large $h$. This is at most $h$ and at least $h/2$. The bound $T^ra\le 2^{h-Ld}+h/2$ makes the choice valid. For $d=0$ use $k=h$. Thus the support bound, up to an absolute constant, is
$$
                    2^{Hh} B F(h)2^{-HLd}.
$$
For $d>h/(2L)$ one can take $k=\lceil h-Ld\rceil+\lceil\log(2+h)\rceil+1$ for large $h$, paying an additional polynomial in $h$ in this last display. With $u=3/5$, Hölder bounds the sum of the $u$-th powers by total to the power $u$ times support to the power $1-u$. The large-$d$ contribution is therefore at most $C B^{1-u}2^{Hh}2^{-c h}$ even after summing over $r,d$, because
$$
                     (1-u)HL-u\theta>0 .
$$
For bounded initial $h$ the two-pair estimate suffices.

In the remaining range $0\le d\le h/(2L)$, use the smaller of the total itself (integer counts) and the Hölder bound. After removing the factor $C2^{Hh}$, the contribution for a given $r$ is at most
$$
 \sum_{d\ge0}
 \min\{A_r(1+d)2^{\theta d},
     [A_r(1+d)]^u [BF(h)]^{1-u}2^{-[(1-u)HL-u\theta]d}\}.           \tag{3}
$$
Put $a=A_r$, $z=BF(h)$ and $D=\max(0,\log(z/a)/(HL+\theta))$. Sum the first geometric bound for $d\le D$ and the second for $d>D$. When $z<a$ use only the second, since $a^uz^{1-u}\le a^vz^{1-v}$. For $z\ge a$ the first bound as written costs a whole factor $1+D$. To save the correct power, replace $a(1+d)$ for $d\le D$ by $a'=a(1+D)$ and split this range at $\log(z/a')/(HL+\theta)$. The sum of the two geometric bounds with $a'$ is at most $C(a')^vz^{1-v}$, including when the split is negative. For $d>D$ the second bound sums to at most $C(1+D)^u a^v z^{1-v}$. Hence (3) is at most
$$
       C a^v z^{1-v}[\log(2+h)+\log B]^v .
$$
The argument applies at every $B\ge1$. Since $3v/2<1$, summing $A_r^v$ over $r$ costs $O((1+h)^{1-3v})$. The identities $1-3v-b(1-v)=-b$ and $v+(1-v)=1$ give a bound
$$
        C\,2^{Hh}F(h) B^{1-v}(1+\log B)^v
$$
for the small-$d$ groups. Here subadditivity allows us to sum the group moments even when their supports overlap. For $1\le J\le h$ use the total bound $2^{h+1}$ and Hölder to get $O(h^{1-u}2^{uh})$. Each occupied excess contributes at least 1. Taking the normalized maximum therefore gives
$$
 B\le C[1+B^{1-u}+B^{1-v}(1+\log B)^v].
$$
This bounds $B$ absolutely, proving (2) with no cutoff dependence.

## 2. From a multiplicity estimate to a tail

Divide $W_J$ by $m^2$. Contributions of starts below $2^h$ occupy at most $N_h$ scales. For the rest,
$$
 \sum_J\left(\sum_{k\ge h}2^{-2k} C_{k+1}(J)\right)^u
 \ll\sum_{k\ge h}2^{(H-2u)k}F(k)
 \ll 2^{(H-2u)h}F(h).
$$
Here $2u>H$ is important. Markov's inequality at height $c2^{-2h}$ for any fixed $c>0$ proves (1) for $W_J$. The continuation upper bound in the first note gives $P_J^0\ll W_J$, finishing the proof.

## 3. The numerical target

At a component minimum arrange all the $P_J(m)$ in nonincreasing order $P^*_{n}$. For large $n$, (1) gives
$$
 P^*_{n}\ll m^2 n^{-1/s}(\log n)^{-b/s}(\log\log n)^{1/s}.        \tag{4}
$$
Indeed choose $h$ by making $2^{Hh}F(h)$ a sufficiently small constant times $n$, with bounded rounding error. The same bound always holds for the rearranged $W_J$.

Consequently, at a hypothetical minimum and for any real $\gamma<b-1$,
$$
    \sum_{J\ge1} P_J(m)^s
        \big(1+\log(1/P_J(m))\big)^\gamma<\infty .                \tag{5}
$$
Use the small-probability bins of (1), which contribute $O_m(F(h)(1+h)^\gamma)$ apiece. Zero terms are interpreted by continuity.

Thus a sufficient target for convergence, for each fixed odd $m\ge33$, is
$$
 P_J(m)\gg_m J^{-1/s}(\log J)^{-\gamma/s}
$$
on a set with divergent harmonic sum, for any fixed $0<\gamma<0.48621054$. Near zero the summand in (5) increases with $P_J$, and this target would contribute at least a constant times $1/J$. For **positive lower density** of good scales one can even take any $\gamma<b$, by applying (4) to a positive fraction of the first $n$ indices. All of these are sufficient conditions. There is no estimate here establishing any one of them for every launch.
