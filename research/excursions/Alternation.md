# Long alternating runs at large heights and the density of convergence

**Explore · PROPOSED, SOURCE-QUALIFIED.** A single family of
ordinary integer progressions displays a transition from a
uniform binary word to a long alternating string. For every
fixed $c>0$ a run of length close to $ck$ appears with limiting
probability equal to the ordinary density of reaching 1. All
the tested states are exponentially large. There is no selection
on the starting word or on its weight.

Use $T(2u)=u$, $T(2u+1)=3u+2$ and binary logarithms. Let
$J_j$ count the odd departures before time $j$ and put
$\gamma=\log 3$, $\mu=1-\gamma/2$. Our inputs are
[Pair (P)][pair] and [Renewal (1)–(2)][ren] from PR 248.
We give a separate early-time estimate in §3. For one
direction of the Collatz criterion we further use the
positive lower supply for a fixed odd ternary unit
recorded in [One §2](../one-even/One.md). These written inputs
are not certified here.

## 1. Statements

Let $p$ be the ordinary natural density of starts reaching 1.
For $k$ large define the integers
$$
  m=\lfloor c k\rfloor,\quad q=\lfloor k/2-k^{3/5}\rfloor,
  \quad l=\lfloor k^{3/4}\rfloor,\quad W=2^l,\quad
  D=2^{k+m}+[3^{-q}]_{2^{k+m}},
$$
where brackets denote least residues and the inverse is
modular. Sample uniformly
$$
             X=D z,\qquad 2^k W\le z<2^{k+1} W .                  \tag{1}
$$
This is one arithmetic progression of exactly $2^{k+l}$
positive starts. Through date $k+m$ each state is at least
$2^{k+l}$ by halving alone. The first $k$ departure bits are
exactly uniform. Call the **next** $m$ bits $b_0,\ldots,b_{m-1}$.
Let $R$ be their longest alternating **suffix**, including
either phase. Set
$$
        t_*=\frac{l+\gamma(k/2-q)}{\mu},\qquad
        s_*=\frac{\gamma\sqrt k}{2\mu}.
$$
With $\Phi$ the standard normal distribution function, we obtain
$$
    \boxed{\Pr(m-R\le t_*+s s_*)\longrightarrow p\,\Phi(s)}
                                      \qquad(s\in\mathbb R).       \tag{2}
$$
For every fixed $1-1/\gamma<\theta<1$, in particular for
$\theta=1/2$,
$$
                         \Pr(R\ge\theta m)\longrightarrow p .     \tag{3}
$$

Thus any fixed fraction less than one of the initial bit length
can be covered by a single alternating run on a positive fraction
of one progression, by choosing $c$ large enough since
$m/\log X\to c/(2+c)$. The occurrence of this length of
alternation at large heights has conditional probability tending
to one on the success part of (3). These trajectories are far
from the ordinary small cycle during the observed run.

Moreover for the **fraction of odd letters in those $m$ dates**,
$$
 \frac{J_{k+m}(X)-J_k(X)}{m}
 \begin{cases}
   =1/2+o_{\Pr}(1)&\text{on the mass tending to }p,\\
   \ge 1/\log_2(10/3)-o(1)&\text{on the mass tending to }1-p .
 \end{cases}                                                       \tag{4}
$$
In particular its expectation tends to $1/2$ if every integer
reaches 1. If one fails, the lower limit of the expectation
is strictly greater than $1/2$. Equivalently one can inspect
a **single uniformly chosen date** in this block in addition
to drawing (1). Under the stated inputs an upper bound
$1/2+o(1)$ along any unbounded subsequence would prove ordinary
Collatz. We do not establish that inequality.

The positive-supply implication used here is as follows.
A failing orbit has a failing odd state coprime to three by
taking an odd-to-odd step. Its basin is contained in the
failure set and has positive lower density by the cited input.
Similarly success has positive lower density. The laws
(2)–(4) themselves can use $p$ without that implication.

## 2. A much smaller positive integer with the same letters

Write $z=2^k w+b$, where $0\le b<2^k$ and $W\le w<2W$
are independent uniforms. As in
[Stride §3](../tilted-compression/Stride.md), the first $k$
bits depend only on $b$. Let $J=J_k(X)$ and write the
affine numerator as $Z$ so $2^k T^k X=3^J X+Z$.
With probability tending to one over $b$,
$$
 |J_j(X)-j/2|\le k^{3/5}\quad(0\le j\le k),\qquad
       0\le a=J-q\le 2k^{3/5}+1.
$$
This follows by Hoeffding. On these prefixes $Z/2^k$ is
$2^{O(k^{3/5})}$ in upper bound, by summing the corrections
over suffixes whose excess is at most $2\gamma k^{3/5}$.
The whole $m$-bit continuation is exactly the initial word
of the **positive integer**
$$
            Y=3^a w+r,\qquad r=(3^a b+Z)/2^k .
$$
Indeed $3^J D\equiv3^a\bmod 2^{k+m}$ gives integrality and
$T^k X\equiv Y\bmod2^m$. Here $0\le r\le 2^{O(k^{3/5})}$,
uniformly in the allowed prefixes. The locations and magnitudes
of $X$ and $Y$ are very different.

For each such prefix, couple $Y$ to $Y'=Y+U$ with $U$ a
uniform integer in $[0,3^a)$ independent of $w$. The sample
$Y'$ is a uniform interval differing in total variation by
$o(1)$ from the integers in $[A,2A)$, $A=3^a W$.
At the first $\lfloor l/3\rfloor$ steps $Y$ has fair bits
since its stride is odd and the number of choices of $w$
is $2^l$. For fixed $U$ apply [Pair (P)][pair] with grade
gap zero. Except for probability
$O(\sqrt{(1+a)/l})=o(1)$ they meet at equal states by this
date at equal clocks. Neither can have reached 1 beforehand
by halving alone. Thus even the **exact** time to 1, infinity
included, has the same law up to total variation $o(1)$
as for that ordinary interval. This conclusion is uniform
in the entire retained prefix.

## 3. Concentration on the smaller sample

For $Y'$ uniform in $[A,2A)$ the probability of ever reaching
1 is $p+o(1)$, uniformly here. Write $n=\log A=l+\gamma a$.
For its first visit $\tau_1$ we need
$$
 \Pr\{\tau_1<\infty,\ |\tau_1-n/\mu|>\epsilon\sqrt k\}=o(1)
                                                  \quad(\epsilon>0).   \tag{5}
$$
For the upper tail this follows from Renewal (1) since
$\sqrt n=o(\sqrt k)$. Cover by two adjacent octaves, with
bounded density relative to their combined counting law,
and adjust the centers by $O(1)$. Here is an elementary
argument for the lower tail, included to separate its use
of large and small scales.

Put $h=\lfloor n^{.6}\rfloor$. Starting at $A$, put lower
log thresholds $n_0=n$, $n_{i+1}=.95 n_i$ until the first
$n_i\le 2h$. Stop a path at the first state at or below
$2^{n_i}$ for each new threshold. At an attained stop it
lies in $(2^{n_i-1},2^{n_i}]$. We claim that, with probability
$1-o(1)$, until the first threshold below $2h$ all stages
with $n_i\ge 2h$ that are needed take at least
$$
                 (n_i-n_{i+1})/\mu-O(h)                           \tag{6}
$$
dates. A missing stop is harmless for this lower bound.
We need consider only paths before date $10n$.

In a fresh stage interval, except for a fraction
$O(\exp(-c_1 h^2/n_i))$ the centered odd counts at **all**
dates through $\lfloor n_i/2\rfloor$ have magnitude at
most $h$ by the fair prefix law and maximal Hoeffding.
One may cover the interval by complete binary periods of
that size, losing only a bounded factor. For the initial
interval $[A,2A)$ use the same argument. Since
$.05/\mu<.5$, an earlier crossing than (6) would violate
this bound with a sufficiently large absolute constant
in the error term. Indeed the true state dominates the
linear prediction and the starting log height is at
least $n_i-1$.

For subsequent stages the incoming sample need not be
uniform. Each possible first landing there has at most
$O((1+n)^3 A/2^{n_i})$ original inputs by the fiber argument
in [Landing §2](Landing.md), with all previous inputs at
least $2^{n_i}$. Thus at most a polynomial factor is lost
in each probability estimate, applied **directly from the
initial sample**, and the exponential bound still suffices
after summing over $O(\log n)$ thresholds. Summing (6)
gives the lower bound $n/\mu-O(h\log n)$, proving (5)
since $n=O(k^{3/4})$.

## 4. The suffix and the mixture

Transfer (5) to $Y$ by §2. Up to probability $o(1)$ its
successes arrive by time $o(k)$, for instance by $k^{.9}$,
and on them the subsequent bits alternate. Conversely, for
any $t=o(k)$ an alternating suffix from $t$ to $m-1$ forces
$T^tY$ to be 1 or 2. Its bit length is $o(k)$ by the
elementary growth bound and the two possible alternating
words give precisely the residues of 1 and 2 modulo
$2^{m-t}$. Thus on early successes $m-R$ differs by at
most one from the time to 1. Conditional success
probabilities in §2 tend uniformly to $p$, and
$$
       \frac{n/\mu-t_*}{s_*}=\frac{2(J-k/2)}{\sqrt k}.
$$
The binomial CLT and (5) prove (2).

For (4), on misses every odd departure of $Y$ is at least
3 and so its step multiplier is at most $(10/3)/2$.
Taking logs over the whole word and using $\log Y=o(k)$
gives (4), since its last state is positive. Finally
$T^jY+1\le(3/2)^j(Y+1)$, so for
$j=m-\lceil\theta m\rceil$ and $\theta>1-1/\gamma$ we have
$T^jY<2^{m-j}$ for all large $k$. An alternating suffix
of that length again forces 1 or 2 there. Conversely all
early successes give such a suffix. This proves (3).
The argument gives no exclusion of shorter alternating
runs on an escaping path.

A direct finite replay of the parity congruence and the
test for the two alternating residues is in
[alternation.py](alternation.py).

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[ren]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
