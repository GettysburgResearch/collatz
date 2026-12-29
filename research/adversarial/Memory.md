# How much memory does representative selection require?

**Proposed lower bounds.** In the setting of [Silva §6 and §8](https://hexagonmath.org/pdf/2612.10637v1)
let a deterministic finite automaton accept exactly one parity word per
map, separately at each length through $n$, with the odd rule
$(ax+1)/2$. Read words in chronological order. The automaton can
depend on $n$ and need not be correct after $n$. Its number of states
$s$ satisfies

$$
 s\gg (\log n)^2\quad(a=3),\qquad
 s\gg_a\log n\quad(\text{all odd }a\ge3).
$$

These are state counts. For memory in bits take base-two logarithms.
The classical bound uses an earlier sampling argument for ordinary
trajectories. The all-multiplier bound below is elementary.

## 1. Short access

Use [Composite §4](Composite.md) for $B_w$, grade $h(w)$ and
the residue criterion. At any reachable state, take a shortest
access word $u$ of length at most $s-1$. Among continuations of
length $\ell$ with $\ell+s\le n$, at most

$$
 \sum_{j=0}^\ell\min\{\tbinom{\ell}{j},a^{s+j}\} \tag{1}
$$

can be accepted from that state. Indeed at grade $j$ the accepted
extensions of $u$ must give distinct maps of grade $h(u)+j$.
The use of a shorter access word can change the grade. Correctness
at **every** length through $n$ is important here.

## 2. A supply of forced distinct suffixes for 3

For this section set $a=3$ and
$F_v(y)=2^{-|v|}(3^{h(v)}y+B_v)$, with no parity restrictions.
We first need the following version of the
[integer sampling argument, §§1–4](https://github.com/GettysburgResearch/collatz/blob/216ac39e758452787882f07084488f0c058ef7ed/research/coordinates-20261212/horizon/SAMPLES.md).

For sufficiently large $r$, an integer $y$ with
$\log_2(|y|+2)\le\sqrt r$ either reaches $-1$ by time $r$ or
has at least $c_0(\log_2 r)^2$ even departures in its first $r$
shortcut steps for some absolute $c_0>0$.
Indeed for positive integers this is the uniform form at the end
of SAMPLES. Zero is immediate. For a negative starting value
avoiding $-1$ use the same §§1–3 and negate the variable $Z_t$
of §4 so the samples are positive. Explicitly
$Z_t=3^{D_t}(-1-T^{s_0+t}(y))$ with $s_0$ the interval start
and $D_t$ the number of even departures there up to but excluding
date $t$. Then
$2Z_{t+1}=3Z_t-3^{D_t+1}1_{\rm even}$. The sample divisibility and
absolute error bound are unchanged, and
$|1+T^u(y)|\le(3/2)^u(|y|+1)$. Thus exactly the same interval bound
(2) of SAMPLES applies. Sum on $N=2^{20j}$ between $r^{3/4}$
and $r$ so that the starting height condition holds throughout.

Take $r=\lfloor n/2\rfloor$ and
$\ell=\lfloor(c_0/2)(\log_2 r)^2\rfloor$. For every suffix $w$ of
length $\ell$ and grade $\lfloor\ell/2\rfloor$ consider $u=1^r w$.
Let $v$ be the accepted representative of its map. Their grades
agree, say at $h$. Since $J=(B_v-B_u)/3^h$ is integral,

$$
 F_v(-1-J)=F_u(-1)=F_w(-1). \tag{2}
$$

Each word has at most $\ell$ zeros, so $i_j\le j-1+\ell$ and
$0\le B/3^h\le 2^\ell\sum_{j\ge1}2^{j-1}/3^j=2^\ell$.
Consequently $y=-1-J$ meets the sampling height condition.
The right side of (2) has denominator dividing $2^\ell$, hence
$3^h y+B_v$ is divisible by $2^r$. This forces the first $r$
decisions in $v$ to be legal at $y$. Reduce modulo 2 to check
the first decision, perform it and repeat with one fewer power.

There are at most $\ell$ even departures. The sampling result
forces $T^r(y)=-1$, since $-1$ stays fixed once reached. Thus
the final $\ell$ letters of $v$, regardless of their grade, send
$-1$ formally to $F_w(-1)$. These values are distinct as $w$
varies. At fixed grade $B_w$ determines its first exponent by
its 2-adic order, and subtraction recovers all the others.

It follows that at least $\binom{\ell}{\lfloor\ell/2\rfloor}$
distinct suffix strings are needed across all states. Assume
$s+\ell\le n$, since otherwise the claim already holds. By (1),

$$
 2^\ell/(\ell+1)\le s\,3^s(\ell+1)\rho^\ell,\qquad
 \log\rho=\max_{0\le x\le1}\min\{H_2(x),x\log3\}<\log2 .
$$

The strict inequality holds since $1/2$ is the unique maximizer
of binary entropy in nats. This forces $s\gg\ell$.

## 3. Every odd multiplier

Fix $p\in(\log_a2,1)$. For an iid Bernoulli-$p$ input the
probability of acceptance at every length through $n$ is bounded
below (separately at each length) by a constant independent of
the automaton. Here is the argument of Silva §5.2 with changed
bias. Choose $\log_a2<\beta<p$. With probability at least $1/2$
the grade in every initial segment of length $i$ is at least
$\beta i-J$ for a sufficiently large fixed $J$. For example sum
the exponential tail bounds
$t^J[(1-p+pt)t^{-\beta}]^i$ for $t<1$ close to 1.
On such words $B/a^h$ is bounded by
$a^{J-1}\sum_{i\ge0}(2a^{-\beta})^i$. At any fixed map the values
of this ratio differ by nonzero integers between distinct words.
So at most a constant number of these words occur per map. The
chosen representative has exactly the same Bernoulli weight as
each one, proving the lower bound.

Call a state dead if it admits no accepting continuation of any
length. From any reachable state a dead state can be reached
provided $n\ge(C_a+2)s$, with $C_a$ a sufficiently large fixed
integer. Otherwise take shortest access and then all length
$L=C_a s$ continuations of grade $j$. Choose $j$ so that

$$
 \binom Lj>s a^{s+j},
$$

possible since $(1+1/a)^L>(L+1)s a^s$ by choice of $C_a$.
Two access-plus-continuation words give the same map and end in
the same state. If that state is live they have a common accepting
continuation of length at most $s-1$. This contradicts uniqueness
since appending a common word preserves equivalence by the
concatenation formula of [Multiplicity §3](Multiplicity.md).

A shortest path to a dead state takes at most $s-1$ steps,
by removing loops. In each block of $s$ steps the conditional
chance of reaching one is thus at least $d^s$, $d=\min(p,1-p)$.
The acceptance probability at $n$ is bounded by
$(1-d^s)^{\lfloor n/s\rfloor}$. Comparison with the positive
lower bound gives $s\gg_a\log n$. If $n<(C_a+2)s$ the result
is immediate.

This is a quantitative version of the obstruction in Silva
Proposition 6.5. It allows a different selector at each horizon.
It gives no corresponding lower bound for algorithms that have
access to the length as a free clock or can reread the input.

