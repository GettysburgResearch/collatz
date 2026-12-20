# Linear high-to-low communication, including dates beyond the input length

**PROPOSED.** Let $X$ be uniform on positive $n$-bit integers and $N$ be the date to predict. Write $n=p+d$, $N=p+j$. Assume for fixed $\eta>0$
$$
           d\ge\eta n,\qquad d\le j\le (\gamma/2-\eta)p,
                         \qquad\gamma=\log_2 3.                    \tag{1}
$$
Alice has the highest $d$ bits of $X$, and sends a **one-way** message to Bob, who has the lowest $p$ bits. Predicting the parity of $T^N X$ with fixed positive average advantage costs $\Omega(n)$ bits or qubits, including arbitrary finite prior entanglement.

At $N=n$ this applies with $d=\lfloor n/3\rfloor$, matching [the other orientation](ONEWAY.md). In particular **either direction** of a single sequential streaming pass requires linear memory there. For $N=\lfloor (1+\beta)n\rfloor$ with any fixed $0<\beta<\gamma/2=0.792481\ldots$, one can choose $d$ a sufficiently small fixed fraction of $n$ to satisfy (1). This gives a linear space lower bound for one high-to-low pass even at those later dates. The constants can depend on the advantage and the margins. For the least-ancestor population see [Horizon §6](HORIZON.md), which uses additional inputs.

The inputs are [Renew (1)](RENEW.md), [Terminal (3)](TERMINAL.md), the information argument of [Oneway §2](ONEWAY.md) and, for later dates, the rational $p$-adic Subspace Theorem. The proof of the communication statement at $N=n$ can skip §2 entirely.

## 1. Reduction to a random translation challenge

Write $X=v+2^p Z$, with $v$ uniform on $[0,2^p)$ and $Z$ independently uniform on $[2^{d-1},2^d)$. Put $q=Q_p(v)$, $b=T^p v\bmod M$, $M=2^{j+1}$. The target is
$$
                       f_j(b+3^q Z),\qquad f_j(y)=(-1)^{T^j y}.
$$
By (1) and [Renew](RENEW.md), the law of $(q,b)$ is within $O_A(n^{-A})$ for every fixed $A$ of a binomial count and an independent uniform residue modulo $M$. Bob can simulate his actual low word given $(q,b)$ by local sampling from its conditional law, assigning arbitrary behavior on missing pairs. This preserves the original average success before changing the distribution. Thus one may work with the independent model at negligible loss. This reduction also permits revealing $q$ to both parties.

Except for exponentially small binomial mass, $3^q\ge2^{j+c n}$ for some $c=c(\eta)>0$. Fix such a typical count; we will have uniform estimates for all these counts. Bob's challenge is now uniform $b\bmod M$. Alice has the much shorter word $Z$, and the target is a translate depending on her word.

## 2. Sparsity along a shorter progression of shifts

Define $C_j(s)=\mathbb E_{y\bmod M} f_j(y) f_j(y+s)$. For every fixed $\epsilon>0$ there is $a>0$ depending on $\epsilon,\eta,c$ such that for sufficiently large $n$,
$$
       \#\{t\in\mathbb Z: |t|\le2^d,\ |C_j(3^q t)|\ge\epsilon\}
                                     \le 2^d \exp(-an).            \tag{2}
$$
When $d=j$ this follows immediately from [Oneway (1)](ONEWAY.md) since $3^q$ is a permutation and the interval includes at most two copies of each residue. The work for $j>d$ is that the tested shifts can be exponentially sparse in the full residue system.

Suppose (2) fails, along a subsequence with a set $E$ of at least $2^d\exp(-o(n))$ such integers. Take $t$ uniform on $E$ and $y$ independent uniform modulo $M$. Use the pair $y,\ y'=y+3^q t$ with the ordinary integer representative in the second arm. Put $m=\lfloor j^{1/3}\rfloor$ and $k=j-m$. We show that the mismatch count in the first $k$ departures divided by $j$ tends to $1/2$ in probability.

Partition the first $k$ dates into a bounded number of consecutive blocks $[u,u+L)$ with lengths between $\eta n/100$ and $\eta n/10$ for large $n$, by using nearly equal lengths. Fix one such block. For any $y$, its parity word on this block is fixed. The second state $T^u y'\bmod 2^L$ determines the second block word bijectively. Hence the event of deviation from $L/2$ mismatches by more than $\delta L$ forces this residue into a set of size at most $2^{L+1}\exp(-2\delta^2 L)$, for every fixed $\delta>0$.

Except on an event of probability $O(n^{-5})$ the correction in $T^u y'$ is at most $n^{10}$ by the square-root argument in [Renew §1](RENEW.md). This probability is for the joint law, since at each fixed $t$ the second marginal has fair departures. Fix $y$ and a candidate $a'=Q_u(y')$, one of at most $n+1$ choices in the present parameter range if $u\le n$, and always $O(n)$ choices. For any specified residue the required condition on $t$ is then
$$
                 \sigma t\bmod 1\ \text{in a fixed arc of length }
                    n^{10}2^{-L},\qquad
                 \sigma=3^{q+a'}/2^{u+L}.                         \tag{3}
$$
Indeed $T^u y'=3^{a'}(y+3^q t)/2^u$ plus the nonnegative correction. We do not condition the distribution of $t$ on any of these tests. We count all integer candidates before imposing them.

**Spacing for (3).** For $1\le l\le2^L/n^{12}$,
$$
                          \|l\sigma\|\ge 2^{-d+\eta n/4}            \tag{4}
$$
for all large $n$. Here $\|\cdot\|$ denotes distance to the nearest integer. Otherwise let $U=l3^{q+a'}$ and $V$ the nearest integer multiple of $2^{u+L}$. Then
$$
             |U-V|<2^{u+L-d+\eta n/4},\qquad
             U\ge2^{j+c n}.
$$
Since $u+L\le j$ and $d\ge\eta n$, the ratio $V/U$ tends to one. Equality is impossible since $l<2^{u+L}$. With the forms $U,U-V$ at infinity and the two coordinate forms at each of two and three, the product of local absolute values is at most
$$
                        l|U-V|2^{-u-L}\le2^{L-d+\eta n/4}.
$$
This is exponentially small at height $2^{O(n)}$. By the [Subspace Theorem, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) the pairs lie on finitely many rational lines. This contradicts the ratios tending to one without equality. This threshold is ineffective.

**Arc count.** Let $J=\lfloor2^L/n^{12}\rfloor$. On the full integer interval $|t|\le2^d$, the normalized exponential sums at frequencies $l\sigma$, $1\le l<J$, are bounded in modulus by $O(2^{-d}/\|l\sigma\|)$. The frequencies are separated from each other and from zero by (4), so summing in distance order gives $O(2^{-\eta n/4}\log J)=o(1)$. The Fejér kernel of order $J$ centered on the arc in (3) therefore has mean at most $1+o(1)$ on this full interval. It is at least a constant times $J$ throughout the arc. Consequently (3) allows at most $O(2^d n^{12}2^{-L})$ integers there.

Summing over the $O(n)$ count choices and all residues allowed by the deviation, then dividing by $|E|$, gives
$$
               O\left(n^{13}e^{-2\delta^2 L+o(n)}\right)=o(1).
$$
This bound is uniform in $y$ after the bad correction event has been accounted for separately. The bounded number of blocks establishes the required mismatch statement. No independence between the block words is used.

Now run the hold and jump coupling of [Oneway §1](ONEWAY.md). Conditional on the chosen $t$ the fresh bits are shared, and the gap martingale is a simple walk at the mismatch clock. Thus
$$
              (Q_k(y')-Q_k(y))/\sqrt j\ \Rightarrow\ N(0,1/2).
$$
Absolute count gap at most $2m$ has vanishing probability. Conditional on the prefix, the final $m+1$ bits of $y$ are fresh and shared. By [Terminal (3)](TERMINAL.md) the expected absolute conditional product **mean** is $o(1)$, contradicting $\mathbb E_{t\in E}|C_j(3^q t)|\ge\epsilon$. This proves (2).

## 3. The information inequality

For any distribution of $Z$ on the correct high interval with maximum atom at most $2^{-d}e^{an/2}$, take independent copies $Z,Z'$. The independent uniform challenge $b$ gives
$$
   \mathbb E_b\left|\mathbb E_Z f_j(b+3^q Z)\right|^2
             =\mathbb E_{Z,Z'} C_j(3^q(Z'-Z))
             \le \epsilon+e^{-an/2}.                              \tag{5}
$$
Indeed condition on $Z$ and use (2) for $Z'$. Decrease $a$ if necessary to have $a<\eta\ln 2$.

In [Oneway §2](ONEWAY.md) use $\lfloor an/(8\ln2)\rfloor$ independent challenges and (5) in place of its (3), with $\kappa=1$. Here Alice's initial maximum atom is $2^{1-d}$. Conditioning on previous labels in cells of mass at least $e^{-an/4}$ preserves the maximum-atom hypothesis of (5). All other cells have exponentially small combined probability. The entropy per label given previous labels and challenges is at least $1-\sqrt\epsilon-o(1)$. Measuring the received state for a single challenge with success at least $1/2+\nu$ lowers the corresponding conditional entropy to at most $h_2(1/2-\nu)$. Choosing $\epsilon$ sufficiently small and summing the mutual information inequalities gives the linear lower bound for bounded message dimension. Classical expected cost follows by truncation. Any fixed overall advantage in §1 would yield at least half that advantage on a typical count class, so the uniformity in the class completes the proof.
