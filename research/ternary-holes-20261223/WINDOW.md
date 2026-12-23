# A barrier to proving convergence by looking at a fixed forward window

**PROPOSED.** Use [the two-coordinate test](Collatz-ternary-holes.md) with the positive shortcut map. Write $P_J^{[T]}(m)$ and $d_J^{[T]}(m)$ when marks are restricted to dates $0,\ldots,T$ and the inverse paths still have **unlimited length**. Logs in this note are binary.

Let $L=\log_2 3$. Let $g_*>1$ be the unique solution of
$$
 H_g=g\log_2 g-(g-1)\log_2(g-1)=L .
$$
Put $\tau_*=g_*-L=0.05683162\ldots$. The equation is the inverse gap entropy threshold. Its reciprocal slope $1/g_*=0.6090897\ldots$ appears, for example, in [Weaver 135, §1](https://rstation.ai/problems/collatz/papers/135). We only use the scalar equation.

**Theorem.** For any $0<\tau<\tau_*$ there is a constant $C_\tau$ with the following property. Choose **any** integers $T,N\ge1$, independently. There are arbitrarily large positive odd $m$ reaching 1, with at least $T$ initial odd departures, such that simultaneously for $1\le J\le N$,
$$
 P_J^{[T]}(m)\le C_\tau 2^{-2\tau J},\qquad
 d_J^{[T]}(m)\ge \frac{\tau}{L-1}J-C_\tau .                         \tag{1}
$$
No true merger with a smaller start occurs via a mark at date $t\le T$ at excess at most $N$. The constant is independent of $T,N,m$. The limiting rates in (1) are $0.1136632\ldots$ and $0.0971542\ldots$, respectively.

In particular, **no prescribed finite forward horizon $T(J)$, however fast-growing, gives a polynomial lower bound with uniform constants over all odd starts**. The inverse paths can inspect every available trit. The quantifier on $m$ matters. The construction changes $m$ with the requested window and does not contradict a bound that holds eventually at each fixed $m$.

## 1. Correcting the odd run

We use the negative correction from [PR #259, Signed §§1–2](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/ancestors/SIGNED.md). We do not need the probability enclosure there. Write $A(x)=2x$ and $B(x)=(2x-1)/3$ for the two inverses. Start from $y_t=(3/2)^t(m+1)-1$, where $m\equiv-1\bmod 2^T$ and $0\le t\le T$.

In the coordinate $x+1$, the two operations are $w\mapsto2w-1$ and $w\mapsto2w/3$. Before exhausting $t$ inverse divisions, the real state cannot fall below $m$. Indeed doubling does not decrease a positive real state and the $t$ divisions alone return to $m$. At exactly $t$ divisions, stopping immediately at the last one, the state has form
$$
                  z_{b,d}=2^b(m+1)-d-1 ,
$$
with $b$ the number of doublings. For $t=0$ take just $(b,d)=(0,0)$. The correction starts at zero and evolves by $d\mapsto 2d+1$ on $A$ and $d\mapsto 2d/3$ on $B$, with $3\mid d$ required before that division. These steps are true integers because the perturbation is still divisible by three before each such division. For $b=0$ the only correction is 0. For $b>0$ it is positive, even, and at most $2(2^b-1)/3$. In particular $b\ge2$ in that case. We may take **all** such corrections, independently of $t$, at most $2^b/3$ at each positive $b$. The state is at least $m$.

The displaced trit value here is $z_{b,d}+2^b3^J U$. Subsequent true inverse paths through $i\le J$ more divisions can be indexed by their $i$ gaps $g_1,\ldots,g_i\ge1$, a gap $g$ meaning $g-1$ doublings and one $B$. Let $S_i=\sum_{j\le i}g_j$ and
$$
                    R_i=\frac{3^i}{2^{b+S_i}} .
$$
Each fixed gap word is legal at $z_{b,d}$ on exactly one class of $m$ modulo $3^i$, since the coefficient of $m$ is a power of two. For the selection argument take $m$ to be a formal uniform trit string. Real comparisons will be made only after choosing an ordinary realization.

## 2. A positive fraction of simultaneously good residues

We first exclude every path with $R_i\ge9/10$ for $i\ge1$. Restrict to $m=0\bmod3$, an event of probability $1/3$. This prevents all extra divisions at $b=0$. For each remaining $b,d$, stop at the first crossing of $9/10$. The gap sequences in this stopping set are prefix-free. The probability of legality for each in the unrestricted trit experiment is
$$
              3^{-i}=4^{-b}R_i^{-2}\prod_{j=1}^i(3/4^{g_j}).
$$
The last factors are probabilities on positive gaps. The union cost for all $b\ge2$ is at most
$$
       (10/9)^2\sum_{b\ge2}(2^b/3)4^{-b}= (10/9)^2/6 <1/3 .
$$
Write $\eta=1/3-(10/9)^2/6>0$.

Now set $Z_i=\sum R_i^2$, over all the allowed $b,d$ and all legal gap words of length $i$. Use the unconditioned trit law. For $1<s<2$, subadditivity gives
$$
 \mathbb E Z_i^{s/2}
 \le \left(1+\sum_{b\ge2}(2^b/3)\,2^{-sb}\right)
                  \left(\frac{3^{s-1}}{2^s-1}\right)^i.           \tag{2}
$$
Choose $s=\log_2(g_* /(g_*-1))\in(1,2)$. Direct substitution of $H_{g_*}=L$ gives the last base exactly $2^{-s\tau_*}$. Therefore the sum over $i\ge1$ of the probabilities that $Z_i>D 2^{-2\tau i}$ is at most
$$
        C_s D^{-s/2}\sum_{i\ge1}2^{-s(\tau_*-\tau)i}.
$$
Take $D=D_\tau$ large enough to make this less than $\eta/2$. Thus at least a fraction $\eta/2$ of trit strings satisfy **both**
$$
       R_i<9/10\ \text{on every legal path},\qquad
       Z_i\le D\,2^{-2\tau i}
$$
for all $i\ge1$. Restrict to $i\le N$ and keep any one such residue modulo $3^N$. Infinite sums in this choice depend only on those $N$ trits. No independence between competing paths was used.

## 3. Back to the real coordinate

For any sufficiently large positive representative of the chosen residue satisfying the odd-run condition, let $x_i$ be the true state after the $i$ extra gaps. Then
$$
 R_i x_i =m+1-2^{-b}(d+1)-\tfrac13\sum_{j=1}^i R_j .
$$
Indeed multiplying each inverse-gap recursion by $R_i$ telescopes. The initial correction is at most 1. Every prefix has $R_j\le\sqrt D\,2^{-\tau j}$, so the entire loss is bounded by a constant depending only on $\tau$. Taking $m$ large enough gives $R_i x_i\ge0.95m$. Since $R_i<0.9$, every extra gap ends strictly above $m$ up to $N$. Intermediate doublings can only increase the state. This excludes an ordinary hit through that excess.

At the cut $i=J$, the ternary coordinate is $x_J+2^{b+S_J} U$, uniform for that triple of data $(b,d,(g_1,\ldots,g_J))$. This formula is independent of the original mark. Bound any continuation by ignoring discards. The elementary potential in [the first note, §4](Collatz-ternary-holes.md) gives a probability at most $(m+2)^2/(x_J+2)^2\ll R_J^2$. Thus $P_J^{[T]}(m)\ll Z_J$ without a factor $T$. Also $x_J\ge 0.95m\,2^{\tau J}/\sqrt D$. Each further inverse division multiplies the real coordinate plus one by $2/3$, proving the second estimate in (1).

## 4. An ordinary realization that reaches 1

Choose an arbitrarily large exponent $k$ solving
$$
              2^k\equiv -1+3^T(m+1)2^{-T}\pmod {3^{T+N}},
$$
using only the selected residue on the right. It is a unit and 2 generates the unit group. For example $v_3(4^{3^j}-1)=j+1$ by induction by cubing, which gives the full order. Set
$$
           m_{\rm actual}=2^T(2^k+1)/3^T-1 .
$$
This is a positive integer agreeing with the chosen trits and congruent to $-1\bmod 2^T$. Its state at date $T$ is exactly $2^k$, after which it halves to 1. This finishes the proof.

If convergence after the window is not required in the construction, the ordinary Chinese remainder theorem suffices. For instance for $N=T$ take a representative in $[6^T,2\cdot6^T)$ for large $T$. Then the obstruction already persists for a forward horizon and range of scales proportional to the bit length. This last size bound is separate from the guaranteed terminating construction.
