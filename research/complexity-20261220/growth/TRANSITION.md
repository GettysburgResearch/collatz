# How far must a merger test look?

**Proposed theorem, shortcut clock.** This combines three arguments in the packet. The short-horizon lower bound uses [Full clocks](FULL_CLOCKS.md), the extension past the input length uses [Beyond](BEYOND.md), and the upper bound uses the [conditional entropy estimate](XOR.md). There is no restriction on the numerical distance between launches.

Let $\lambda=\log_2 3$, $\rho=1/\lambda$ and $H=h_2(\rho)=0.9499555\ldots$. Count positive $x<2^n$ satisfying
$$
       T^i(x)>x\quad(1\le i\le t),\qquad
       T^i(x)\ne T^j(m)\quad(0<m<x,\ 0\le i\le t,\ 0\le j\le J).
$$
Call this number $G(n,t,J)$. The test uses independent clocks, including clock zero. $J=0$ imposes only the growth test. Let $\zeta$ be the visit exponent in [XOR](XOR.md), with the elementary information estimate there giving $0.9386$ and the sharper binary estimate allowing $0.93647$. Either choice may be used with its stated proof.

Allow $J=\infty$, meaning that a smaller launch can run for **arbitrarily many steps**. In this case the merger test is equivalent to requiring that $x$ be the least positive ancestor of $T^t(x)$, with ancestors at every finite depth and the endpoint included. A merger at any earlier target date can be extended to date $t$.

1. At the binary horizon,
   $$
        G(n,n,\infty)\ge 2^{Hn}/n^{O(1)} .
   $$
   This statement needs no extension lemma from Beyond. [Uniform tail](TAIL.md) improves it to a constant fraction of all the growth survivors, of order $2^{Hn}(1+n)^{-3/2}$.
2. For **every** $t_n=n+o(n)$ with $t_n\ge n$,
   $$
                  \log_2 G(n,t_n,\infty)=Hn+o(n).
   $$
3. For every fixed $c>0$, setting $a=\min(c,1/2)$,
   $$
       \limsup_{n\to\infty} n^{-1}\log_2 G(n,n+\lfloor cn\rfloor,0)
                       \le H-2a(H-\zeta).
   $$
   Thus a fixed proportional increase of the **target** horizon strictly reduces the exponent even if all merger tests are dropped. Allowing an unbounded **competitor** horizon leaves the full exponent when the target is observed only through $n+o(n)$.

These are cumulative counts below $2^n$. In the lower bounds one may keep only launches with bit length $n-o(n)$, by applying the plain growth count to smaller octaves. No fixed integer is asserted to survive an unbounded sequence of tests.

## 1. Extend the competitor clock first

For $n\le t\le 2n$ let $B$ be the set of launches $0<x<2^n$ with no smaller meeting at $j\le i\le t$. Thus $T^i(x)\ge x$ for $i\le t$ and $T^i$ is injective on $B$ at each fixed $i\le t$. Temporarily let the competitor run to $P=3n$.

Take $x\in B$ with a smaller partner at some $i\le t,\ j\le P$, and choose the least such launch $m$. Necessarily $j>i$. This $m$ remains at least $m$ through step $j$, since a smaller value before then would be a smaller partner by following the remainder. Also $m\in B$. Indeed if $u<m$ satisfied $T^b(u)=T^a(m)$ with $b\le a\le t$, then

* for $a\le j$ the meeting with $T^i(x)$ occurs at $b+j-a\le j$ on the $u$ clock,
* for $a>j$ the meeting is with $T^{i+a-j}(x)$, where $0\le i+a-j<a\le t$.

Both violate minimality. As in [Full clocks, sections 3–4](FULL_CLOCKS.md), write $d=j-i$. There is a strict descending chain of such launches, with
$$
                   T^t(x)=T^{t+d}(m).
$$
The length of each chain is polynomial in $n$. In detail, the fixed-logarithm bound in Full clocks (3) applies with $3n$ in place of $n$. Above $U=(3n)^{K+3}$ the expansion of each multiplier has log error $O(n/U)$ up to the meeting, since each arm stayed at least its own starting value. The nonzero form $(Q_j(m)-Q_i(x))\ln3-d\ln2$ therefore gives $\ln(x/m)\gg n^{-K}$ when both launches exceed $U$. There are $O(n^{K+1})$ such links and at most $U+1$ others. The summed delay is polynomial too.

Every terminal $z$ and summed delay specify at most one initial $x\in B$ by injectivity of $T^t$ on $B$. Discard polynomially many small terminals. At larger terminals equality $T^i(z)=z$ for a positive $i\le t$ contradicts the same log bound. Therefore
$$
                   G(n,t,3n)\ \ge\ |B|/n^{O(1)}-n^{O(1)} .         \tag{1}
$$

### Remove the competitor deadline entirely

We use the following consequence of XOR. The number of positive $w<2^n$ satisfying $T^i(w)\ge w/2$ through $2n$ steps is $O(2^{\zeta n})$. Indeed on each $l$-bit octave with $l$ sufficiently large apply (1) of XOR at $L=\lceil l/2\rceil$. The multiplicative correction through $3L$ steps is at most $\exp(2\cdot3L/(3w))$. The factor two in the comparison costs only $O(1)$ in the required odd count at either grade, absorbed by $10^{-7}L$. Sum over $l\le n$.

Discard these exceptional $x$ from the terminals already counted. Every remaining $x$ falls strictly below $x/2$ within $2n$ steps. Suppose some smaller launch ever reaches $T^i(x)$ with $i\le t$. Advance it a further $t-i$ steps so the meeting is at $T^t(x)$. On the path from that launch to the meeting, take $w$ to be the **last** value strictly below $x$. This exists, since the meeting value is at least $x$. The next step is at least $x$, so
$$
                    x/2\le w<x .
$$
Indeed $T(w)\le 2w$ on positive integers. Write $j$ for the number of steps from $w$ to this meeting. We must have $j>3n$ because $w$ itself is a competitor. Its orbit stays at least $x$ at dates $1$ through $j$, so $w$ is among the $O(2^{\zeta n})$ exceptional launches.

Fix such a $w$. Write $D(w)$ for the first step at which its trajectory is strictly below $w$. The witness just chosen implies
$$
                       j<D(w)\le j+2n .
$$
For the upper bound, the orbit after the meeting follows the orbit of $x$, which falls below $x/2\le w$ by its own step $2n$. That fall must occur after $t$ since $x$ passed the target test. Thus, irrespective of the absolute size of $D(w)$, there are at most $2n$ choices for $j$. Each $(w,j)$ gives at most one $x$ by injectivity of $T^t$ on $B$. In total only $O(n 2^{\zeta n})$ terminals are lost. [LastEntrance.lean](../lean/LastEntrance.lean) checks this finite counting step via the code $(w,D(w)-j-1)$, including extension to the target date and injectivity. The arithmetic estimate for the exceptional set is separate. This is exponentially smaller than $2^{Hn}$.

At $t=n$ the lower bound for $|B|$ in Full clocks proves assertion 1. For $t_n=n+o(n)$, [Beyond](BEYOND.md) gives $|B|\ge2^{(h_2(p)-o(1))n}$ for any fixed $p>\rho$ sufficiently close to $\rho$. Choose $h_2(p)>\zeta+\kappa$ and then let $p\downarrow\rho$ to prove assertion 2. The matching elementary upper count follows from the first bit-length block in each octave, as in Full clocks §5.

## 2. A variable-length prefix before the two digit contributions

It suffices for assertion 3 to consider $0<c\le1/2$. Put $L=\lfloor cn\rfloor$, $r=n-2L$. We may discard starts $x\le2^{n/2}$ at negligible cost. Every other survivor satisfies, for all $0\le i\le n+L$,
$$
             Q_i\ge\rho i-O(n2^{-n/2}).
$$
This follows by multiplying the odd corrections, since every intermediate height is at least $x$. In particular $q_0=Q_r\ge\rho r-o(1)$.

Fix the initial parity word of length $r$. For the remaining two blocks of $L$ parities through step $n$ use exactly the groups of XOR §1. Put $q=q_0+q_1+q_2$. In the representation of $y=T^n(x)$ modulo $3^q$, add the constant contribution $2^{-n}3^{q_1+q_2}C(w_0)$ from the initial word. Each other contribution remains $[2^{-(L+f)}3^a C(w)]_{3^q}$. The possible wrap integers remain bounded in number since $x<2^n$. In the proof of XOR (3), $\lambda(q-a)\ge L-o(1)$ for both blocks by the prefix count at $r+L$. The heights stay bounded by $2^{O_c(L)}$, so the same spacing proof works with a fixed smaller exponent in the Subspace Theorem. There is no loss depending exponentially on $L$.

The parity count on the next $L$ steps now gives
$$
             \sum Z_j\ge (6\rho-1)L-2(q_1+q_2)
                                   -2(q_0-\rho r)-o(1).
$$
Consequently, using the same tilting parameter $t_*$ as in the chosen scalar bound of XOR, the count for the fixed prefix is at most
$$
       2^{2\zeta L+(2t_*/\ln2)(q_0-\rho r)+o(n)} .
$$
For given $q_0$ the number of prefixes is at most $2^{r h_2(q_0/r)}$ if $r>0$. Concavity and $2t_*/\ln2<\log_2(\rho/(1-\rho))$ show that
$$
          r h_2(q_0/r)+(2t_*/\ln2)(q_0-\rho r)\le rH+o(1)
$$
on the allowed range. At $r=0$ the prefix is empty. Summing over the possible counts proves the bound $2^{rH+2\zeta L+o(n)}$.

For complementary lower estimates at proportional extensions, [Biased initial segment](../logspace_audit/BEYOND.md) studies growth without the merger test. The full exponential rate for a fixed positive extension remains open here.


## 3. Matching linear cost at small proportional extensions

By [Linear](LINEAR.md), for $t=n+\lfloor cn\rfloor$ and all sufficiently small fixed $c>0$, the earlier-arrival set $B$ in §1 has size at least $2^{(H-Cc-o(1))n}$ for an absolute $C$. Shrink the permitted range of $c$ so $H-Cc>\zeta$. Neither the polynomial loss of (1) nor the removal of $O(n2^{\zeta n})$ terminals changes this lower rate. Combining with §2 gives
$$
 H-Cc\ \le\ \liminf_n n^{-1}\log_2 G(n,t,\infty)
 \ \le\ \limsup_n n^{-1}\log_2 G(n,t,0)\ \le\ H-2(H-\zeta)c .
$$
Thus the cost in the growth exponent has linear order in $c$ near zero, even with an unlimited incoming clock. The statement concerns lower and upper limits and does not assume that the exact rate exists.
